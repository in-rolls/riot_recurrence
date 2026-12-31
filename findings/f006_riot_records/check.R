library(data.table)
m <- as.data.table(haven::read_dta("data/derived/sage_v1/Riots_DistxMMYY.dta"))
a <- as.data.table(haven::read_dta("data/derived/sage_v1/Final ethnic riots data.dta"))
u=m[,.(monthly_riot=max(riot),monthly_n=sum(nriot),monthly_festival=max(fridayfestival)),by=.(state,district,year)]
library(fixest)
key <- c("state","district","year")
stopifnot(!anyDuplicated(a,by=key),!anyDuplicated(u,by=key),
          nrow(a)==339*57,nrow(m)==nrow(a)*12,
          !anyDuplicated(m,by=c(key,"month_by_n")),all(m$month_by_n %in% 1:12))
# Only exact matches enter the substitution. Keep all other annual rows intact.
d <- merge(a,u,by=key,all.x=TRUE)
d[,matched:=!is.na(monthly_riot)]
stopifnot(nrow(d)==nrow(a),sum(d$matched)==326*57,
          all(d[matched==TRUE,fridayfestival==monthly_festival]),
          all(d[,uniqueN(matched),by=dist]$V1==1))
diffs <- d[matched==TRUE & (riot!=monthly_riot | nriot!=monthly_n),
           .(state,district,year,dist,riot,monthly_riot,nriot,monthly_n)]
print(diffs[, .N,by=.(riot,monthly_riot)])
fwrite(diffs,"findings/f006_riot_records/results/reconcile.csv")
print(d[matched==FALSE,unique(district)])
setorder(d,dist,year)
compare <- function(exact,monthly) {
  z <- if(exact) copy(d[matched==TRUE]) else copy(d)
  if(monthly) z[matched==TRUE,riot:=monthly_riot]
  z[,c("prior","festival"):=shift(.SD),by=dist,.SDcols=c("riot","fridayfestival")]
  z <- z[year>1950]
  z[,period:=cut(year,c(1950,1955,1961,1965,1971,1975,1980,1985,1991,1995,2001,2006))]
  fit <- function(f) unname(coef(feols(f,z))[1])
  result <- c(n=nrow(z),ols=fit(riot~prior|dist+period),fs=fit(prior~festival|dist+period),
              rf=fit(riot~festival|dist+period),iv=fit(riot~1|dist+period|prior~festival))
  stopifnot(abs(result["iv"]-result["rf"]/result["fs"])<1e-9)
  result
}
out <- rbind(annual=compare(FALSE,FALSE),hybrid=compare(FALSE,TRUE),
             matched_annual=compare(TRUE,FALSE),matched_monthly=compare(TRUE,TRUE))
stopifnot(round(out[1,"iv"],3)==-.094)
print(out,digits=6)
