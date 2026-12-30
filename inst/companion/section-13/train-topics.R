# Run Rscript train-topics.R inside section-13 to rebuild the stored fit.
# The extraction and splits follow tools/prepare-articles.R. It builds
# ap-counts.csv.gz from Blei Lab's lda-c/example/ap.tgz.
# https://github.com/blei-lab/lda-c/tree/master/example
# The vocabulary is selected on the training set. The data are term counts.
set_seed <- function(seed)
  set.seed(seed,kind="Mersenne-Twister",normal.kind="Inversion",sample.kind="Rejection")
data <- read.csv("ap-counts.csv.gz",stringsAsFactors=FALSE)
terms <- sort(unique(data$term[!is.na(data$term)]),method="radix")
data$index <- match(data$term,terms)
train <- subset(data,split=="train")
test <- subset(data,split=="test")
train <- split(train,train$document)
test <- split(test,test$document)
D <- length(train); V <- length(terms); K <- 8L
alpha <- .2; eta <- .1; B <- 128L
stopifnot(D==1920L,V==1000L,length(test)==326L)
pooled <- tabulate(integer(),nbins=V)+eta
for (d in train) {
  i <- which(d$count>0)
  v <- d$index[i]
  pooled[v] <- pooled[v]+d$count[i]
}
cat("Train tokens",sum(pooled)-eta*V,"\n")
pooled <- pooled/sum(pooled)
stopifnot(all(pooled>0))
# Split the same test articles twice. Hold out occurrences or complete
# word types. The second split follows the design of Hoffman et al. (2013),
# Section 4, using a random half of the types in this course subset.
set_seed(13403)
by_type <- lapply(test,function(d) {
  stopifnot(nrow(d)>1L,all(d$count>0),!anyDuplicated(d$index))
  visible <- sample.int(nrow(d),nrow(d)%/%2L)
  d$seen <- d$count * (seq_len(nrow(d)) %in% visible)
  d$held <- d$count-d$seen
  stopifnot(!any(d$seen*d$held>0),sum(d$seen)>0,sum(d$held)>0)
  d
})
set_seed(13402)
test <- lapply(test,function(d){
  u <- rep(seq_len(nrow(d)),d$count)
  context <- sample.int(length(u),length(u)%/%2L)
  d$seen <- tabulate(u[context],nbins=nrow(d))
  d$held <- d$count-d$seen
  stopifnot(sum(d$seen)>0,sum(d$held)>0)
  d
})
cat("Visible and hidden",sum(sapply(test,function(d)sum(d$seen))),
    sum(sapply(test,function(d)sum(d$held))),"\n")
# Train on all retained terms; infer a new theta on visible terms only.
elog <- function(L) sweep(digamma(L),2,digamma(colSums(L)),"-")
infer <- function(ids,counts,E,tol=1e-5) {
  g <- rep(alpha+sum(counts)/K,K)
  idx <- seq_along(ids)
  if (!length(idx)) return(list(g=g,w=matrix(0,0,K),it=0L))
  base <- E[ids,,drop=FALSE]
  for(it in 1:2000){
    lp <- base+rep(digamma(g),each=length(idx))
    u <- exp(lp-lp[idx+length(idx)*(max.col(lp,"first")-1L)])
    w <- counts*(u/rowSums(u))
    gnew <- alpha+colSums(w)
    if (max(abs(gnew-g))/sum(gnew)<tol) break
    g <- gnew
  }
  stopifnot(it<2000,max(abs(rowSums(w)-counts))<1e-7)
  list(g=gnew,w=w,it=it)
}
fit <- function(seed){
  set_seed(seed)
  L <- matrix(rgamma(V*K,shape=10,rate=10),V,K)
  set_seed(seed+10L)
  batches <- 8L*D/B
  maxit <- 0
  for(t in seq_len(batches)){
    E <- elog(L)
    S <- matrix(0,V,K)
    for(d in train[sample.int(D,B)]){
      i <- which(d$count>0); ids <- d$index[i]
      f <- infer(ids,d$count[i],E)
      if(length(ids)) S[ids,] <- S[ids,,drop=FALSE]+f$w
      maxit <- max(maxit,f$it)
    }
    step <- (10+t)^(-.7)
    L <- (1-step)*L+step*(eta+(D/B)*S)
  }
  cat("Training seed",seed,"maximum local iterations",maxit,"\n")
  L
}

if (sys.nframe()==0L) {
  lambda <- fit(13411L)
  saveRDS(list(lambda=lambda,terms=terms), "ap-fit.rds", version=2)
}
