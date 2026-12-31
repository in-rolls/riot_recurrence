d <- haven::read_dta("data/derived/sage_v1/Final ethnic riots data.dta")
stopifnot(all(table(d$dist,d$year)==1), nrow(d)==339*57)
z <- d$fridayfestival
total <- sum((z-mean(z))^2)
share <- function(group) {
  fitted <- ave(z,group)
  between <- sum((fitted-mean(z))^2)/total
  within <- sum((z-fitted)^2)/total
  stopifnot(abs(between+within-1)<1e-10,
            abs(summary(lm(z~factor(group)))$r.squared-between)<1e-10)
  data.frame(sd_ratio=sd(tapply(z,group,mean))/sd(z),between,within)
}
out <- rbind(district=share(d$dist), year=share(d$year))
stopifnot(round(out$sd_ratio[1],3)==.124)
print(out)
write.csv(out,"findings/f004_festival_variation/results/variance.csv")
