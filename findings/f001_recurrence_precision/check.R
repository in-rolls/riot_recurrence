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
# With one instrument the test accepts beta when the squared coefficient
# of festival in (riot - beta * prior) is at most 1.96^2 times its variance.
test <- function(beta,lag) {
  d$adjusted <- d$riot - beta*d$prior
  m <- feols(adjusted ~ festival | dist + period,d)
  v <- vcov_DK(m,~year,lag=lag,ssc=ssc(K.adj=FALSE,G.adj=FALSE))[1,1]
  c(b=unname(coef(m)[1]),v=v)
}
invert <- function(lag) {
  at <- function(b) test(b,lag)
  zero <- at(0)
  plus <- at(1)
  minus <- at(-1)
  rf <- zero[[1]]
  fs <- rf-plus[[1]]
  # The same design and kernel imply a quadratic variance in beta.
  variance <- c(zero[[2]],(plus[[2]]-minus[[2]])/2,
                (plus[[2]]+minus[[2]])/2-zero[[2]])
  q <- qnorm(.975)^2
  poly <- c(rf^2,-2*rf*fs,fs^2)-q*variance
  roots <- polyroot(poly)
  statistic <- function(b) {
    z <- at(b)
    stopifnot(abs(z[[1]]-(rf-b*fs))<1e-10,
              abs(z[[2]]-sum(variance*b^(0:2)))<1e-12)
    z[[1]]^2/z[[2]]
  }
  if (all(abs(Im(roots))<1e-8)) {
    edges <- sort(Re(roots))
    stopifnot(all(abs(vapply(edges,statistic,numeric(1))-q)<1e-6))
    shape <- if(poly[3]>0) "between" else "outside"
  } else {
    stopifnot(poly[3]<0)
    shape <- "all"
    edges <- c(NA,NA)
  }
  stopifnot(abs(fs-.01294915)<1e-8,abs(rf/fs+.093774595)<1e-8)
  data.frame(lag,fs,rf,iv=rf/fs,first_stage_squared_t=fs^2/variance[3],
             shape,left=edges[1],right=edges[2],
             p_zero=pchisq(statistic(0),1,lower.tail=FALSE),
             p_075=pchisq(statistic(.075),1,lower.tail=FALSE))
}
out <- do.call(rbind,lapply(c(2,5,10,20,30,40,50,54,55),invert))
print(out,digits=5)
write.csv(out,"findings/f001_recurrence_precision/results/confidence.csv",row.names=FALSE)
