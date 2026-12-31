library(fixest)
d <- as.data.frame(haven::read_dta("data/derived/sage_v1/Final ethnic riots data.dta"))
d <- d[order(d$dist, d$year), ]
stopifnot(all(table(d$dist, d$year) == 1), length(unique(d$dist)) == 339,
          identical(sort(unique(d$year)), as.numeric(1950:2006)))
# Drop the first year only after assigning the previous observation.
d$prior <- c(NA, head(d$riot, -1))
d$festival <- c(NA, head(d$fridayfestival, -1))
d <- subset(d, year > 1950)
stopifnot(nrow(d) == 18984, !anyNA(d[c("prior","festival","riot")]))
# The do-file uses unequal periods, including 1956–61 and 1962–65.
d$period <- cut(d$year, c(1950,1955,1961,1965,1971,1975,1980,1985,1991,1995,2001,2006))
stopifnot(all(d$fridayfestival %in% 0:1),all(d$festival %in% 0:1))
print(table(previous=d$festival,current=d$fridayfestival))
# Removing a year drops outcome rows only. Rebuilding lags after a deletion
# would silently make the next observation span two years.
fit <- function(z,omit=NA_integer_,effects="period") {
  model <- function(form) feols(as.formula(paste(form,"| dist +",effects)),z)
  link <- model("fridayfestival ~ festival")
  first <- model("prior ~ festival")
  reduced <- model("riot ~ festival")
  first2 <- model("prior ~ festival + fridayfestival")
  reduced2 <- model("riot ~ festival + fridayfestival")
  b <- function(m) unname(coef(m)[1])
  stopifnot(abs(b(reduced)-b(reduced2)-b(link)*coef(reduced2)[2])<1e-10,
            abs(b(first)-b(first2)-b(link)*coef(first2)[2])<1e-10)
  se <- function(control) {
    if (!is.na(omit)) return(NA_real_)
    iv <- feols(as.formula(paste("riot ~",if(control) "fridayfestival" else "1",
                            "| dist +",effects,"| prior ~ festival")),z)
    stopifnot(abs(b(iv)-if(control) b(reduced2)/b(first2) else b(reduced)/b(first))<1e-9)
    sqrt(vcov_DK(iv,~year,lag=54,ssc=ssc(K.adj=FALSE,G.adj=FALSE))[1,1])
  }
  # Under zero recurrence the Anderson–Rubin test is the reduced-form test.
  p_zero <- function(m,lag) {
    if (!is.na(omit)) return(NA_real_)
    v <- vcov_DK(m,~year,lag=lag,ssc=ssc(K.adj=FALSE,G.adj=FALSE))
    2*pnorm(-abs(b(m)/sqrt(v[1,1])))
  }
  data.frame(effects,omit,n=nrow(z),calendar=b(link),fs=b(first),rf=b(reduced),
             iv=b(reduced)/b(first),se=se(FALSE),current=unname(coef(reduced2)[2]),
             fs_adjusted=b(first2),rf_adjusted=b(reduced2),
             iv_adjusted=b(reduced2)/b(first2),se_adjusted=se(TRUE),
             p_original54=p_zero(reduced,54),p_adjusted54=p_zero(reduced2,54),
             p_original5=p_zero(reduced,5),p_adjusted5=p_zero(reduced2,5))
}
out <- rbind(fit(d),fit(d,effects="year"),do.call(rbind,lapply(1951:2006,
                 function(y) fit(d[d$year!=y,],y))))
stopifnot(round(out$iv[1],3)==-.094)
write.csv(out,"findings/f002_festival_calendar/results/calendar.csv",row.names=FALSE)
print(head(out,2),digits=5)
with(subset(out,!is.na(omit)),{
  print(range(calendar))
  print(range(iv_adjusted-iv))
  print(table(iv<0,iv_adjusted>0))
  print(omit[iv>=0 | iv_adjusted<=0])
})
