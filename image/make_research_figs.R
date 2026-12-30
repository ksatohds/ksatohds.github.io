## 研究ページ（research.md）の図と数値を作る。実行（リポジトリの直下で）：Rscript image/make_research_figs.R
## 1) 図形を混ぜて作った4枚の画像（人工データ） → image/research/*.png と「混ぜた割合」
## 2) 6人×6商品の買い物データ（人工データ）     → 好みの割合と「おすすめ度」
suppressMessages(library(nmfkc))
cat("nmfkc", as.character(packageVersion("nmfkc")), "\n")
out <- "image/research"; dir.create(out, showWarnings = FALSE)

## 1) 縦棒・横棒・四角を画像ごとに違う濃さ W で重ね、一様ノイズを加える
set.seed(20261002); n <- 15
bar <- hor <- sq <- matrix(0, n, n)
bar[2:11, 7] <- 1; hor[13, 3:12] <- 1; sq[4:10, 4:10] <- 1; sq[5:9, 5:9] <- 0
W <- rbind(c(1.0, 0.2, 0.0), c(0.1, 0.9, 0.3), c(0.6, 0.0, 0.8), c(0.0, 0.5, 1.0))
photos <- lapply(1:4, function(i) W[i, 1] * bar + W[i, 2] * hor + W[i, 3] * sq + matrix(runif(n * n, 0, 0.08), n, n))
Y <- sapply(photos, as.vector)
fit <- nmfkc(Y, rank = 3, X.init = "nndsvd", epsilon = 1e-8, maxit = 20000, verbose = FALSE)
true <- cbind(縦棒 = as.vector(bar), 横棒 = as.vector(hor), 四角 = as.vector(sq))
k <- apply(cor(fit$X, true), 2, which.max)
stopifnot(length(unique(k)) == 3, diag(cor(fit$X[, k], true)) > 0.99)
stopifnot(abs(colSums(fit$X) - 1) < 1e-8, abs(sweep(fit$B, 2, colSums(fit$B), "/") - fit$B.prob) < 1e-8)   # 割合＝B の列和を1にした値
P <- fit$B.prob[k, ]; dimnames(P) <- list(colnames(true), paste0("画像", 1:4)); print(round(P, 2))
tile <- function(m, mx, f) {   # 1画素を10倍に拡大した白黒の PNG
  png(file.path(out, f), 150, 150); par(mar = rep(0, 4))
  plot(NA, xlim = 0:1, ylim = 0:1, xaxs = "i", yaxs = "i", axes = FALSE, ann = FALSE)
  rasterImage(as.raster(matrix(gray(1 - pmin(m / mx, 1)), n)), 0, 0, 1, 1, interpolate = FALSE); dev.off() }
for (i in 1:4) tile(photos[[i]], max(Y), sprintf("y%d.png", i))
for (i in 1:4) for (j in 1:3) if (P[j, i] >= 0.005)   # 画像 i の中の部品 j（実際の濃さ）。足すと元の画像になる
  tile(matrix(fit$X[, k[j]] * fit$B[k[j], i], n), max(Y), sprintf("c%d%d.png", i, j))
cat("当てはめと元の画像の差（最大）", round(max(abs(fit$X %*% fit$B - Y)), 3), "\n")

## 2) 買った＝1、まだ買っていない＝0。おすすめ度＝当てはめた値（買っていない商品だけを読む）
B <- matrix(c(1,1,1,0,0,0, 0,0,0,1,1,1, 1,1,0,0,0,0, 0,0,0,1,0,1, 1,0,1,0,1,0, 0,1,0,1,1,1), 6, byrow = TRUE,
  dimnames = list(c("明子","健太","花子","大輔","美咲","太郎"), c("ケーキ","チョコ","クッキー","サラダ","ヨーグルト","フルーツ")))
r <- nmfkc(t(B), rank = 2, prefix = "型", verbose = FALSE)
print(round(r$X, 2)); print(round(t(r$B.prob), 2))
rec <- round(t(r$XB), 1); rec[B == 1] <- NA; print(rec, na.print = "●")
