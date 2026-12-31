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
models <- list(feols(riot ~ prior | dist + period, d),
               feols(prior ~ festival | dist + period, d),
               feols(riot ~ 1 | dist + period | prior ~ festival, d),
               feols(riot ~ festival | dist + period, d))
b <- sapply(models, function(m) unname(coef(m)[1]))
published <- read.csv("reproduction/table3.csv")
print(cbind(published, b))
stopifnot(all(round(b, 3) == published$coefficient),
          abs(b[4]/b[2] - b[3]) < 1e-10)
# Anderson–Rubin test for a specified value, using the same controls.
test <- function(beta, lag) {
  d$adjusted <- d$riot - beta * d$prior
  m <- feols(adjusted ~ festival | dist + period, d)
  err <- sqrt(vcov_DK(m, ~year, lag = lag)[1,1])
  delta <- unname(coef(m)[1])
  stopifnot(abs(delta - (b[4] - beta*b[2])) < 1e-10)
  data.frame(beta, lag, delta, err, p_normal = 2*pnorm(-abs(delta/err)))
}
lags <- c(2, 5, 10, 20, 54, 55)
results <- do.call(rbind, lapply(lags, function(k) {
  rbind(test(0,k), test(.075,k))
}))
print(results)
write.csv(results,"findings/f001_recurrence_precision/results/benchmarks.csv",row.names=FALSE)
est <- do.call(rbind,lapply(lags, function(k) {
  data.frame(published, b, lag=k,
             dk_se=sapply(models,function(m) sqrt(vcov_DK(m, ~year, lag=k)[1,1])))
}))
print(tail(est,8))
write.csv(est,"findings/f001_recurrence_precision/results/panel.csv",row.names=FALSE)
# Check a bandwidth of 55 (54 nonzero lags) for the ivreg2 columns.
k <- c(55,54,54,55)
err <- sapply(1:4, function(i) {
  correction <- if (i %in% 2:3) ssc(K.adj=FALSE,G.adj=FALSE) else ssc()
  sqrt(vcov_DK(models[[i]], ~year, lag=k[i], ssc=correction)[1,1])
})
stopifnot(all(round(err,3) == published$se))
write.csv(data.frame(published,b,k,err),"findings/f001_recurrence_precision/results/comparison.csv",row.names=FALSE)
