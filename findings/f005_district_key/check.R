library(data.table)
m <- as.data.table(haven::read_dta("data/derived/sage_v1/Riots_DistxMMYY.dta"))
a <- as.data.table(haven::read_dta("data/derived/sage_v1/Final ethnic riots data.dta"))
keys <- unique(m[,.(state,district)])
print(keys[, .N, by=district][N>1])
print(a[district=="aurangabad" & year==1950,.(state,district,dist)])
m[,half:=1L+(month_by_n>6)]
x <- m[district=="aurangabad",.(months=.N,riot=sum(riot),festival=sum(fridayfestival)),
       by=.(state,district,year,half)]
setorder(x,year,half,state)
ids <- unique(a[district=="aurangabad",.(state,district,dist)])
x <- merge(x,ids,by=c("state","district"),all.x=TRUE)
x[,pooled_months:=sum(months),by=.(year,half)]
x[,pooled_festival:=sum(festival),by=.(year,half)]
x[,pooled_riot:=sum(riot),by=.(year,half)]
setorder(x,year,half,state)
stopifnot(identical(grep("^dist",names(m),value=TRUE),"district"),
          uniqueN(keys$district)==338,nrow(keys)==339,nrow(x)==228,
          all(x$months==6),all(x$pooled_months==12),setequal(x$dist,c(54,173)))
print(x[year %in% c(1951,1953) & pooled_riot>0])
print(x[pooled_festival==4][1:2])
fwrite(x,"findings/f005_district_key/results/namesake.csv")
