---
layout: default
title: ソフト
title_en: Software
---

<style>
  /* subtle per-section card colours on the LEFT edge (like the laboratory page): R packages (teal), HTML apps (blue), Web apps (amber) */
  .gallery-grid.sw-pkg  .gallery-item { border-left: 4px solid #16a085; background: linear-gradient(135deg, #e8f7f3 0%, var(--color-white) 45%); }
  .gallery-grid.sw-pkg  .gallery-item h3 { color: #0f836b; }
  .gallery-grid.sw-html .gallery-item { border-left: 4px solid #2980b9; background: linear-gradient(135deg, #e8f2fb 0%, var(--color-white) 45%); }
  .gallery-grid.sw-html .gallery-item h3 { color: #21689b; }
  .gallery-grid.sw-web  .gallery-item { border-left: 4px solid #e08a34; background: linear-gradient(135deg, #fdf1e2 0%, var(--color-white) 45%); }
  .gallery-grid.sw-web  .gallery-item h3 { color: #bd6d22; }
  /* general-purpose statistical tools (CART, regression, Cox) — not tied to text/DFM data, so a distinct pastel purple */
  .gallery-grid.sw-stat .gallery-item { border-left: 4px solid #8e5fc9; background: linear-gradient(135deg, #f2ecfa 0%, var(--color-white) 45%); }
  .gallery-grid.sw-stat .gallery-item h3 { color: #6b3fa0; }
  .subsection-title { font-size: 1rem; font-weight: 700; color: var(--color-text); margin: 4px 0 14px; }
</style>

<div class="section">
  <h2 class="section-title"><span lang="ja">ソフトウェア</span><span lang="en">Software</span></h2>
  <p style="color: var(--color-text-light); line-height: 1.8; max-width: 800px;"><span lang="ja">GitHubで公開しているRパッケージ、ブラウザで動くHTMLアプリ、webR によりブラウザ上で動く R Shiny アプリを紹介します。いずれもインストール不要です。</span><span lang="en">R packages published on GitHub, plus browser-based HTML apps and R Shiny apps that run in the browser with webR — no installation required.</span></p>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">Rパッケージ</span><span lang="en">R packages</span></h2>
  <div class="gallery-grid sw-pkg">

    <div class="gallery-item">
      <div class="gallery-body">
        <h3>nmfkc</h3>
        <p><span lang="ja">カーネル共変量付き非負値行列因子分解（Non-Negative Matrix Factorization with Kernel Covariates）。CRAN登録済み。R-bloggers の月次特集「April 2026 Top 40 New CRAN Packages」に選出。</span><span lang="en">Non-Negative Matrix Factorization with Kernel Covariates. Available on CRAN. Featured in R-bloggers' "April 2026 Top 40 New CRAN Packages".</span></p>
        <div class="gallery-links">
          <a href="https://ksatohds.github.io/nmfkc/"><span lang="ja">ドキュメント</span><span lang="en">Docs</span></a>
          <a href="https://github.com/ksatohds/nmfkc">GitHub</a>
          <a href="https://cran.r-project.org/web/packages/nmfkc/index.html">CRAN</a>
          <a href="https://www.r-bloggers.com/2026/05/april-2026-top-40-new-cran-packages/">R-bloggers</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3>ljmds</h3>
        <p><span lang="ja">経時的な2値データのための局所Jaccard多次元尺度構成法（Local Jaccard MDS for Longitudinal Binary Data）。</span><span lang="en">Local Jaccard MDS for Longitudinal Binary Data.</span></p>
        <div class="gallery-links">
          <a href="https://ksatohds.github.io/ljmds/"><span lang="ja">ドキュメント</span><span lang="en">Docs</span></a>
          <a href="https://github.com/ksatohds/ljmds">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3>nolap</h3>
        <p><span lang="ja">散布図のデータ点が重ならないように配置する（Non-overlapping arrangement of scatter plot）。</span><span lang="en">Non-overlapping arrangement of scatter-plot points.</span></p>
        <div class="gallery-links">
          <a href="https://ksatohds.github.io/nolap/"><span lang="ja">ドキュメント</span><span lang="en">Docs</span></a>
          <a href="https://github.com/ksatohds/nolap">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3>pord</h3>
        <p><span lang="ja">同一のK段階尺度で測った対のカテゴリカルデータ（例：期待度と達成度）に対する正確条件付き検定（Exact Conditional Tests for Paired Ordinal Data on a Square Table）。両側の周辺度数で条件付けたFisherの正確検定の一般化で、動的計画法により正確な帰無分布を求めます。</span><span lang="en">Exact conditional tests for paired ordinal data recorded on the same K-point scale (e.g. expectation vs. achievement). A generalization of Fisher's exact test conditioning on both margins, with the exact null distribution obtained by dynamic programming.</span></p>
        <div class="gallery-links">
          <a href="https://github.com/ksatohds/pord">GitHub</a>
        </div>
      </div>
    </div>

  </div>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">HTMLアプリ</span><span lang="en">HTML apps</span></h2>
  <p style="color: var(--color-text-light); line-height: 1.8; max-width: 800px;"><span lang="ja">いずれもインストール不要。データはブラウザ内で処理され、外部に送信されません。各アプリは日本語・英語の表示切替に対応しています。</span><span lang="en">All run without installation. Your data is processed in the browser and never uploaded. Each app has its own Japanese/English toggle.</span></p>
  <p style="color: var(--color-text-light); line-height: 1.8; max-width: 800px; font-size: 0.92rem;"><span lang="ja">各アプリに収録しているデモデータの出典とライセンスは <a href="https://github.com/ksatohds/ksatohds.github.io/blob/main/THIRD-PARTY-DATA.md" target="_blank" rel="noopener">第三者データについて</a> にまとめています。</span><span lang="en">The provenance and licences of the demo data bundled with each app are listed in <a href="https://github.com/ksatohds/ksatohds.github.io/blob/main/THIRD-PARTY-DATA.md" target="_blank" rel="noopener">THIRD-PARTY-DATA.md</a>.</span></p>

  <h3 class="subsection-title"><span lang="ja">テキスト・DFM分析</span><span lang="en">Text &amp; DFM analysis</span></h3>

  <div style="background: var(--color-white); border: 1px solid var(--color-border); border-radius: 6px; padding: 16px 20px; margin: 8px 0 26px; max-width: 800px;">
    <p style="margin: 0 0 8px; font-weight: 600; color: var(--color-primary);"><span lang="ja">テキストから可視化まで、CSVでつながります</span><span lang="en">From text to visuals — connected by one CSV</span></p>
    <p style="margin: 0 0 10px; color: var(--color-text-light); line-height: 1.85;"><span lang="ja">まず「テキスト解析」で文書単語行列（DFM）を作り、CSVに出力します。その同じCSVを、下の3つのアプリにそのまま読み込めます。生のテキストから、ワードクラウド・共起ネットワーク・バイプロット・グループ別トピックまで、コードを書かずに一気通貫で分析できます。</span><span lang="en">First, the Text analysis app builds a document-feature matrix (DFM) from your text and exports it as CSV. That same CSV loads directly into the three apps below — taking you from raw text to word clouds, co-occurrence networks, biplots, and group-wise topics without writing any code.</span></p>
    <p style="margin: 0; color: var(--color-text-light); line-height: 1.85; font-family: var(--font-mono, monospace); font-size: 0.86rem;"><span lang="ja">テキスト解析（DFM作成）→ ①DFMの可視化 ②対応分析 ③NMF・トピックモデル</span><span lang="en">Text analysis (build DFM) → ① DFM visualization ② Correspondence analysis ③ NMF · Topic model</span></p>
  </div>

  <div class="gallery-grid sw-html">

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">テキスト解析（文書単語行列 DFM）</span><span lang="en">Text analysis (Document-Feature Matrix)</span></h3>
        <p><span lang="ja">日本語テキストを解析して文書単語行列（DFM）を作成します。連接語の検出や語の削除・置換に対応し、結果はCSVで出力できます。</span><span lang="en">Tokenize Japanese text and build a document-feature matrix (DFM). Detect collocations, remove or replace words, and export to CSV.</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/text_dfm.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">DFMの可視化（ワードクラウド・共起ネットワーク）</span><span lang="en">DFM visualization (word cloud &amp; co-occurrence network)</span></h3>
        <p><span lang="ja">「テキスト解析」で出力したDFMのCSVを読み込み、ワードクラウドと共起ネットワークを描画します。表示語数・しきい値・コミュニティ検出法を対話的に調整できます。</span><span lang="en">Loads the DFM CSV exported by the Text analysis app and draws a word cloud and a co-occurrence network. Adjust the number of words shown, thresholds, and community-detection methods interactively.</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/dfm_viz.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">対応分析（コレスポンデンス分析）</span><span lang="en">Correspondence analysis</span></h3>
        <p><span lang="ja">属性列付きのDFM（「テキスト解析」で作成）を読み込み、属性×語のクロス集計に対応分析を適用します。カテゴリと語を同一平面に布置するバイプロットを描きます。</span><span lang="en">Loads a DFM with attribute columns (from the Text analysis app), applies correspondence analysis to the attribute × word crosstab, and draws a biplot placing categories and words on the same plane.</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/dfm_ca.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">非負値行列因子分解（NMF・トピックモデル）</span><span lang="en">Non-negative Matrix Factorization (NMF · Topic model)</span></h3>
        <p><span lang="ja">非負値行列因子分解（NMF）を実行します。「トピックモデル」タブは属性列付きのDFM（「テキスト解析」で作成）を読み込みグループ別のトピック構成を、「行列分解」タブは一般の行列をヒートマップ・両側クラスタリングで示します。</span><span lang="en">Runs non-negative matrix factorization (NMF). The Topic model tab reads a DFM with attribute columns (from the Text analysis app) and shows topic composition by group; the Matrix factorization tab takes any matrix and shows heatmaps &amp; two-way clustering.</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/nmf_app.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

  </div>

  <h3 class="subsection-title" style="margin-top: 30px;"><span lang="ja">回帰・多変量解析</span><span lang="en">Regression &amp; multivariate analysis</span></h3>

  <div class="gallery-grid sw-stat">

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">主成分分析（バイプロット）</span><span lang="en">Principal component analysis (biplot)</span></h3>
        <p><span lang="ja">相関行列（標準化ON）または分散共分散行列を固有値分解して主成分を求めます。寄与率・スクリープロット・負荷量・主成分得点に加えて、個体の得点と変数の負荷量を同一平面に描くバイプロットを表示します。使う変数の選択、標準化の有無、符号の反転、表示する主成分軸の組み合わせを対話的に変更できます。Rの prcomp() の出力を再現します。</span><span lang="en">Eigen-decomposes the correlation matrix (standardize on) or the covariance matrix to obtain the principal components. Reports the importance of components, a scree plot, loadings and scores, and draws a biplot placing the scores of the individuals and the loadings of the variables on the same plane. Variable selection, standardizing, sign flipping and the choice of component axes are all interactive. Output reproduces R's prcomp().</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/pca_model.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">分類木（CART）</span><span lang="en">Classification tree (CART)</span></h3>
        <p><span lang="ja">分類木（CART）を構築し、決定ルール・混同行列・変数重要度を表示します。</span><span lang="en">Build a CART classification tree and view decision rules, a confusion matrix, and variable importance.</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/class_tree.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">重回帰分析</span><span lang="en">Multiple linear regression</span></h3>
        <p><span lang="ja">最小二乗法（OLS）で重回帰モデルを推定します。説明変数にカテゴリカルな列があれば自動検出し、ダミー変数化して用いることができます。Rのsummary(lm(...))に準じた出力形式です。</span><span lang="en">Fits a multiple linear regression model by ordinary least squares (OLS). Categorical (text) features are auto-detected and can be dummy-coded. Output is formatted like R's summary(lm(...)).</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/linear_model.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">ロジスティック回帰</span><span lang="en">Logistic regression</span></h3>
        <p><span lang="ja">IRWLS（フィッシャー・スコアリング）で最尤推定します。目的変数は2値でなくてもよく、カテゴリカルな列を選んで「1とする値」を指定すれば、それ以外の値は0として扱われます。オッズ比・ROC曲線・混同行列も表示します。Rのsummary(glm(..., family="binomial"))の出力を再現します。</span><span lang="en">Fits a logistic regression by maximum likelihood (IRWLS / Fisher scoring). The response need not be binary: pick any categorical column and choose which value counts as 1, and every other value becomes 0. Also reports odds ratios, an ROC curve and a confusion matrix. Output reproduces R's summary(glm(..., family="binomial")).</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/logistic_model.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">コックス比例ハザードモデル（生存時間解析）</span><span lang="en">Cox proportional hazards model (survival analysis)</span></h3>
        <p><span lang="ja">目的変数の代わりに追跡期間と打ち切り指標を指定して、コックス回帰を当てはめます。同時発生はEfron法（Rの既定）で扱い、ニュートン・ラフソン法で部分尤度を最大化します。ハザード比と95%信頼区間、一致度(Concordance)、尤度比・Wald・スコア(ログランク)検定を表示し、比例ハザード性の確認用にカプラン・マイヤー曲線・log-logプロット・Schoenfeld残差も描画します。Rのsummary(coxph(...))の出力を再現します。</span><span lang="en">Fits a Cox regression from a follow-up time and a censoring indicator instead of a single response. Ties use the Efron approximation (R's default) and the partial likelihood is maximised by Newton-Raphson. Reports hazard ratios with 95% confidence intervals, the concordance, and the likelihood-ratio, Wald and score (logrank) tests, plus Kaplan-Meier, log-log and Schoenfeld-residual plots for checking proportional hazards. Output reproduces R's summary(coxph(...)).</span></p>
        <div class="gallery-links">
          <a href="{{ '/html_app/coxph_model.html' | relative_url }}"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/ksatohds.github.io/tree/main/html_app">GitHub</a>
        </div>
      </div>
    </div>

  </div>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">R Shiny アプリ（webR）</span><span lang="en">R Shiny apps (webR)</span></h2>
  <p style="color: var(--color-text-light); line-height: 1.8; max-width: 800px;"><span lang="ja">R を WebAssembly 化した webR により、R Shiny アプリをブラウザだけで動かしています。サーバーは使わず、読み込んだデータは手元のパソコンから外に出ません。初回は R 本体を読み込むため、起動に時間がかかります。</span><span lang="en">R Shiny apps that run entirely in your browser with webR (R compiled to WebAssembly). No server is involved, and the data you load stay on your computer. The first launch takes a while because R itself is downloaded.</span></p>
  <div class="gallery-grid sw-web">

    <div class="gallery-item">
      <div class="gallery-body">
        <h3><span lang="ja">回帰木・分類木 CART</span><span lang="en">Regression &amp; Classification Tree (CART)</span></h3>
        <p><span lang="ja">R の rpart で回帰木・分類木（CART）を構築します。木の図（rpart.plot・partykit）、ROC曲線、変数重要度、複雑度パラメータの図を表示し、学習・テストデータへの分割にも対応します。図は PDF/PNG で保存できます。</span><span lang="en">Builds regression and classification trees (CART) with R's rpart. Shows tree diagrams (rpart.plot, partykit), the ROC curve, variable importance and the complexity-parameter plot, and supports a train/test split. Figures can be saved as PDF/PNG.</span></p>
        <div class="gallery-links">
          <a href="https://ksatohds.github.io/webR/CART/"><span lang="ja">アプリを開く</span><span lang="en">Open app</span></a>
          <a href="https://github.com/ksatohds/webR">GitHub</a>
        </div>
      </div>
    </div>

  </div>
</div>
