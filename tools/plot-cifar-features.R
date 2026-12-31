# Rebuild the illustration from the four paired derived feature records.
d <- read.csv("inst/extdata/cifar_features.csv")
d <- subset(d, split=="test" & image_id %in% c(90,114))
stopifnot(nrow(d)==4L, all(table(d$image_id,d$severity)==1L))
png("inst/figures/cifar_examples.png",width=1320,height=525,res=170,type="cairo")
par(mfrow=c(1,2),mar=c(2.5,2.55,2.2,.55),las=1,bty="n",cex=.88)
for (id in c(90,114)) {
  z <- d[d$image_id==id,]
  h <- as.matrix(z[order(z$severity),c("h1","h2","h3")])
  y <- 3:1
  plot(NA, xlim=c(-1.04,1.04),ylim=c(.25,3.35),axes=FALSE,xlab="",ylab="")
  abline(v=c(-1,-.5,.5,1),col="#E5EBF0")
  abline(v=0,col="#8697A4",lty=2)
  axis(1,at=seq(-1,1,.5),col=NA,col.axis="#253B51",line=-.45)
  axis(2,at=y,labels=expression(h[1],h[2],h[3]),col=NA,line=-.45)
  segments(h[1,],y,h[2,],y,col="#7891A4",lwd=2)
  points(h[1,],y,pch=1,col="#175979",cex=1.35,lwd=2)
  points(h[2,],y,pch=17,col="#BB4829",cex=1.1)
  title(if (id==90) "A.  Airplane 90" else "B.  Automobile 114",
        adj=0,cex.main=1.05,line=.3,col.main="#18344A")
  legend("bottom",c("Clean","Severity 5"),pch=c(1,17),col=c("#175979","#BB4829"),
         horiz=TRUE,bty="n",pt.lwd=1.6,cex=.86)
}
invisible(dev.off())
