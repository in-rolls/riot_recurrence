library(data.table)
library(fixest)
m <- as.data.table(haven::read_dta("data/derived/sage_v1/Riots_DistxMMYY.dta"))
stopifnot(!"dist" %in% names(m),nrow(m)==339*57*12,
          uniqueN(m,by=c("state","district","year","month_by_n"))==nrow(m),
          all(m$riot %in% 0:1),all(m$fridayfestival %in% 0:1))
m[,half:=2*year+(month_by_n>6)]
print(unique(m[,.(state,district)])[,.(states=paste(state,collapse=", "),n=.N),
                                    by=district][n>1])
fit <- function(key,binary) {
  m[,id:=if(key=="district") district else paste(state,district)]
  d <- m[,.(r=sum(riot),z=sum(fridayfestival),year=max(year)),by=.(id,half)]
  setorder(d,id,half)
  stopifnot(all(table(d$id,d$half)==1))
  if(binary) d[,c("r","z"):=.(as.numeric(r>0),as.numeric(z>0))]
  d[,c("prior","festival"):=shift(.SD),by=id,.SDcols=c("r","z")]
  d <- d[!is.na(prior)]
  d[,period:=cut(year,c(1949,1955,1961,1965,1971,1975,1980,1985,1991,1995,2001,2006))]
  mods <- list(feols(r~prior|id+period,d),feols(prior~festival|id+period,d),
               feols(r~1|id+period|prior~festival,d),feols(r~festival|id+period,d))
  b <- sapply(mods,function(x) unname(coef(x)[1]))
  stopifnot(abs(b[4]/b[2]-b[3])<1e-9)
  err <- sapply(seq_along(mods),function(i){
    iv <- i %in% 2:3
    sqrt(vcov_DK(mods[[i]],~half,lag=if(iv) 111 else 112,
                 ssc=ssc(K.adj=!iv,G.adj=!iv))[1,1])
  })
  data.frame(key,binary,n=nrow(d),districts=uniqueN(d$id),r_gt1=sum(d$r>1),
             zlag_gt1=sum(d$festival>1),r_max=max(d$r),zlag_max=max(d$festival),
             model=c("ols","first","iv","reduced"),estimate=b,se=err)
}
out <- rbind(fit("district",FALSE),fit("district",TRUE),
             fit("state_district",FALSE),fit("state_district",TRUE))
stopifnot(all(round(out$estimate[1:4],3)==c(.347,.005,-.210,-.001)),
          all(round(out$se[1:4],3)==c(.068,.002,.497,.003)),
          all(out$n[1:8]==38194),all(out$n[9:16]==38307),
          all(out$r_max[out$binary]==1),all(out$zlag_max[out$binary]==1))
print(out,digits=5)
write.csv(out,"findings/f003_month_counts/results/halfyear.csv",row.names=FALSE)
