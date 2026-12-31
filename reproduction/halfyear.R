library(data.table)
library(fixest)
m <- as.data.table(haven::read_dta("data/derived/sage_v1/Riots_DistxMMYY.dta"))
stopifnot(nrow(m)==339*57*12, !anyNA(m$riot), !anyNA(m$fridayfestival))
# Lines 531–537 pool identical district names and sum monthly indicators.
m[,half:=2*year+(month_by_n>6)]
d <- m[,.(r=sum(riot),z=sum(fridayfestival),year=max(year)),by=.(id=district,half)]
setorder(d,id,half)
stopifnot(all(table(d$id,d$half)==1))
d[,c("prior","festival"):=shift(.SD),by=id,.SDcols=c("r","z")]
d <- d[!is.na(prior)]
stopifnot(nrow(d)==38194,uniqueN(d$id)==338)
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
out <- data.frame(model=c("ols","first","iv","reduced"),
                  published=c(.347,.005,-.210,-.001),
                  published_se=c(.068,.002,.497,.003),b,err)
print(out)
stopifnot(all(round(b,3)==out$published),all(round(err,3)==out$published_se))
write.csv(out,"reproduction/results/halfyear.csv",row.names=FALSE)
