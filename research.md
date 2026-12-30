---
layout: default
title: 研究
title_en: Research
description: データを少数のパターンとその割合で読む、非負値行列因子分解（NMF）の研究紹介
---

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.19.5/dist/katex.min.css" integrity="sha384-9GzVtz4FSYOG8n9HRH1gKdqz3HKoconrchcSsIFEFrxHs6l/Gv6TANvhSjjwRaTT" crossorigin="anonymous">
<style>
  .rs-table { border-collapse: collapse; font-size: 0.85rem; line-height: 1.5; margin: 14px 0 6px; }
  .rs-table th, .rs-table td { border: 1px solid var(--color-border); padding: 6px 10px; text-align: center; vertical-align: middle; }
  .rs-table th { background: #f4f7fa; color: var(--color-primary); font-weight: 600; }
  .rs-table tr.me td { background: var(--color-accent-light); font-weight: 600; }
  .rs-table.left td, .rs-table.left th { text-align: left; }
  .rs-table .rec { color: #c62828; font-weight: 700; }
  .rs-bar { display: flex; width: 90px; height: 12px; margin: 0 auto 2px; }
  .rs-bar i { display: block; background: #4682b4; }
  .rs-bar i:first-child { background: #ff6347; }
  .rs-key { display: inline-block; width: 10px; height: 10px; margin-right: 3px; }
  .rs-mixes { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(100%, 330px), 1fr)); gap: 22px 40px; margin: 18px 0; }
  .rs-eq { display: flex; align-items: flex-start; gap: 8px; }
  .rs-eq > b { line-height: 64px; color: var(--color-text-light); }
  .rs-eq figure { text-align: center; font-size: 0.8rem; line-height: 1.35; }
  .rs-mix img { display: block; width: 64px; height: 64px; border-radius: 0; border: 1px solid #aab4be; margin-bottom: 3px; }
  .rs-eq strong { font-size: 1.05rem; }
  .rs-eq .p1 { color: #157a5c; } .rs-eq .p2 { color: #b84e00; } .rs-eq .p3 { color: #5f5aa2; }
  .rs-share { display: flex; height: 10px; margin-top: 6px; }
  .rs-share .p1 { background: #157a5c; } .rs-share .p2 { background: #b84e00; } .rs-share .p3 { background: #5f5aa2; }
  .rs-note { font-size: 0.78rem; color: var(--color-text-light); }
  .rs-math { overflow-x: auto; overflow-y: hidden; }
  .rs-pair { display: flex; flex-wrap: wrap; justify-content: center; gap: 0 48px; }
  .rs-table.cmp td + td, .rs-table tr > th:first-child { white-space: nowrap; }
  .rs-row { display: flex; flex-wrap: wrap; align-items: center; gap: 8px 32px; }
  .rs-shape { flex: 0 1 400px; min-width: 0; font-family: var(--font-sans); }
  @media (max-width: 600px) {
    .research .card { padding: 18px 14px; }
    .rs-table { font-size: 0.8rem; }
    .rs-table th, .rs-table td { padding: 5px 4px; }
    .rs-mix img { width: 50px; height: 50px; }
    .rs-eq { gap: 5px; }
    .rs-table th.v span { writing-mode: vertical-rl; }
    .rs-bar { width: 64px; }
    .rs-pair .katex-display { margin: 0.4em 0; }
  }
</style>

<div class="research">

<div class="section">
  <h2 class="section-title"><span lang="ja">研究</span><span lang="en">Research</span></h2>
  <p lang="ja">たくさんのデータを、<strong>少数のパターンとその割合</strong>で読む。そのための道具「非負値行列因子分解（NMF）」を、統計モデルとして研究しています。</p>
  <p lang="en">Reading large data as <strong>a few patterns and their shares</strong>: I study non-negative matrix factorization (NMF), a tool for doing this, as a statistical model.</p>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">1. パターンと割合で読む</span><span lang="en">1. Patterns and Their Shares</span></h2>
  <div class="card card-research">
    <p lang="ja">下の「画像1」から「画像4」は、いくつかの図形を重ねて作りました。NMFは、この4枚を見ただけで、重なっていた<strong>3つの図形</strong>と<strong>混ざり具合</strong>を見つけます。</p>
    <p lang="en">Images 1 to 4 below were made by overlaying a few shapes. Just by looking at these four images, NMF finds the <strong>three shapes</strong> and <strong>how they were mixed</strong>.</p>
    <div class="rs-mixes">
      <div class="rs-mix"><div class="rs-eq"><figure><img src="{{ 'image/research/y1.png' | relative_url }}" alt=""><figcaption><span lang="ja">画像1</span><span lang="en">Image 1</span></figcaption></figure><b>＝</b><figure class="p1"><img src="{{ 'image/research/c11.png' | relative_url }}" alt=""><figcaption><span lang="ja">縦棒</span><span lang="en">Vertical</span><br><strong>83%</strong></figcaption></figure><b>＋</b><figure class="p2"><img src="{{ 'image/research/c12.png' | relative_url }}" alt=""><figcaption><span lang="ja">横棒</span><span lang="en">Horizontal</span><br><strong>17%</strong></figcaption></figure></div><div class="rs-share"><i class="p1" style="width:83%"></i><i class="p2" style="width:17%"></i></div></div>
      <div class="rs-mix"><div class="rs-eq"><figure><img src="{{ 'image/research/y2.png' | relative_url }}" alt=""><figcaption><span lang="ja">画像2</span><span lang="en">Image 2</span></figcaption></figure><b>＝</b><figure class="p1"><img src="{{ 'image/research/c21.png' | relative_url }}" alt=""><figcaption><span lang="ja">縦棒</span><span lang="en">Vertical</span><br><strong>8%</strong></figcaption></figure><b>＋</b><figure class="p2"><img src="{{ 'image/research/c22.png' | relative_url }}" alt=""><figcaption><span lang="ja">横棒</span><span lang="en">Horizontal</span><br><strong>60%</strong></figcaption></figure><b>＋</b><figure class="p3"><img src="{{ 'image/research/c23.png' | relative_url }}" alt=""><figcaption><span lang="ja">四角</span><span lang="en">Square</span><br><strong>32%</strong></figcaption></figure></div><div class="rs-share"><i class="p1" style="width:8%"></i><i class="p2" style="width:60%"></i><i class="p3" style="width:32%"></i></div></div>
      <div class="rs-mix"><div class="rs-eq"><figure><img src="{{ 'image/research/y3.png' | relative_url }}" alt=""><figcaption><span lang="ja">画像3</span><span lang="en">Image 3</span></figcaption></figure><b>＝</b><figure class="p1"><img src="{{ 'image/research/c31.png' | relative_url }}" alt=""><figcaption><span lang="ja">縦棒</span><span lang="en">Vertical</span><br><strong>30%</strong></figcaption></figure><b>＋</b><figure class="p3"><img src="{{ 'image/research/c33.png' | relative_url }}" alt=""><figcaption><span lang="ja">四角</span><span lang="en">Square</span><br><strong>70%</strong></figcaption></figure></div><div class="rs-share"><i class="p1" style="width:30%"></i><i class="p3" style="width:70%"></i></div></div>
      <div class="rs-mix"><div class="rs-eq"><figure><img src="{{ 'image/research/y4.png' | relative_url }}" alt=""><figcaption><span lang="ja">画像4</span><span lang="en">Image 4</span></figcaption></figure><b>＝</b><figure class="p2"><img src="{{ 'image/research/c42.png' | relative_url }}" alt=""><figcaption><span lang="ja">横棒</span><span lang="en">Horizontal</span><br><strong>23%</strong></figcaption></figure><b>＋</b><figure class="p3"><img src="{{ 'image/research/c43.png' | relative_url }}" alt=""><figcaption><span lang="ja">四角</span><span lang="en">Square</span><br><strong>77%</strong></figcaption></figure></div><div class="rs-share"><i class="p2" style="width:23%"></i><i class="p3" style="width:77%"></i></div></div>
    </div>
    <p lang="ja">カフェオレを「コーヒー6割、ミルク4割」と言うように、画像1は「縦棒83%、横棒17%」と言えます。複雑に見えるデータも、<strong>少数のパターンとその割合</strong>にすると、ぐっと分かりやすくなります。</p>
    <p lang="en">We may call a café au lait “60% coffee, 40% milk”. In the same way, Image 1 is “83% vertical bars, 17% horizontal bars”. Even complex-looking data become much easier to understand as <strong>a few patterns and their shares</strong>.</p>
    <p class="rs-note" lang="ja">人工データ。NMFには「図形は3種類」とだけ伝えました。割合は線の量で測っています。</p>
    <p class="rs-note" lang="en">Artificial data. NMF was told only that there are three shapes. Shares are measured by the amount of line.</p>
  </div>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">2. 「おすすめ商品」のしくみ</span><span lang="en">2. How “Recommended for You” Works</span></h2>
  <div class="card card-history">
    <p lang="ja">同じことを買い物の記録（●＝買った）でしてみます。NMFが見つけた2つのパターンは、<strong>スイーツ好き</strong>（ケーキ・チョコ・クッキー）と<strong>ヘルシー好き</strong>（サラダ・ヨーグルト・フルーツ）でした。</p>
    <p lang="en">Let us do the same with shopping records (● = bought). The two patterns NMF found were <strong>sweets lovers</strong> (cake, chocolate, cookies) and <strong>healthy eaters</strong> (salad, yogurt, fruit).</p>
    <table class="rs-table">
      <tr><th></th><th class="v"><span><span lang="ja">ケーキ</span><span lang="en">Cake</span></span></th><th class="v"><span><span lang="ja">チョコ</span><span lang="en">Chocolate</span></span></th><th class="v"><span><span lang="ja">クッキー</span><span lang="en">Cookies</span></span></th><th class="v"><span><span lang="ja">サラダ</span><span lang="en">Salad</span></span></th><th class="v"><span><span lang="ja">ヨーグルト</span><span lang="en">Yogurt</span></span></th><th class="v"><span><span lang="ja">フルーツ</span><span lang="en">Fruit</span></span></th><th><span lang="ja">好みの割合</span><span lang="en">Share of tastes</span><br><span class="rs-note"><span class="rs-key" style="background:#ff6347"></span><span lang="ja">スイーツ</span><span lang="en">Sweets</span> <span class="rs-key" style="background:#4682b4"></span><span lang="ja">ヘルシー</span><span lang="en">Healthy</span></span></th></tr>
      <tr><th><span lang="ja">明子</span><span lang="en">Akiko</span></th><td>●</td><td>●</td><td>●</td><td>0.0</td><td>0.3</td><td>0.0</td><td><div class="rs-bar"><i style="width:100%"></i><i style="width:0"></i></div>1.00 : 0.00</td></tr>
      <tr><th><span lang="ja">健太</span><span lang="en">Kenta</span></th><td>0.0</td><td>0.3</td><td>0.0</td><td>●</td><td>●</td><td>●</td><td><div class="rs-bar"><i style="width:0"></i><i style="width:100%"></i></div>0.00 : 1.00</td></tr>
      <tr><th><span lang="ja">花子</span><span lang="en">Hanako</span></th><td>●</td><td>●</td><td class="rec">0.6</td><td>0.0</td><td>0.2</td><td>0.0</td><td><div class="rs-bar"><i style="width:100%"></i><i style="width:0"></i></div>1.00 : 0.00</td></tr>
      <tr><th><span lang="ja">大輔</span><span lang="en">Daisuke</span></th><td>0.0</td><td>0.2</td><td>0.0</td><td>●</td><td class="rec">0.6</td><td>●</td><td><div class="rs-bar"><i style="width:0"></i><i style="width:100%"></i></div>0.00 : 1.00</td></tr>
      <tr><th><span lang="ja">美咲</span><span lang="en">Misaki</span></th><td>●</td><td class="rec">0.7</td><td>●</td><td>0.1</td><td>●</td><td>0.1</td><td><div class="rs-bar"><i style="width:86%"></i><i style="width:14%"></i></div>0.86 : 0.14</td></tr>
      <tr><th><span lang="ja">太郎</span><span lang="en">Taro</span></th><td>0.3</td><td>●</td><td>0.2</td><td>●</td><td>●</td><td>●</td><td><div class="rs-bar"><i style="width:18%"></i><i style="width:82%"></i></div>0.18 : 0.82</td></tr>
    </table>
    <p lang="ja">パターンを好みの分だけ足し合わせると、まだ買っていない商品にも数字が出ます。これが<strong>おすすめ度</strong>です。花子さんにはクッキー、大輔さんにはヨーグルト、美咲さんにはチョコがおすすめです。</p>
    <p lang="en">Adding up the patterns by each person’s tastes gives a number even for items not yet bought. This is the <strong>recommendation score</strong>: cookies for Hanako, yogurt for Daisuke and chocolate for Misaki.</p>
    <p class="rs-note" lang="ja">人工データ。自分のデータで試すには <a href="{{ '/html_app/nmf_app.html' | relative_url }}">NMFアプリ</a>（ブラウザで動きます）。</p>
    <p class="rs-note" lang="en">Artificial data. Try your own data in the <a href="{{ '/html_app/nmf_app.html' | relative_url }}">NMF app</a> (runs in your browser).</p>
  </div>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">3. 研究テーマ：共変量付きNMF \(Y \approx X\Theta A\)</span><span lang="en">3. Research Theme: NMF with Covariates \(Y \approx X\Theta A\)</span></h2>
  <div class="card card-data">
    <p lang="ja">年齢や性別などの情報（<strong>共変量</strong>）で、人ごとの割合の違いを説明できないでしょうか。通常のNMF \(Y \approx XB\) の係数 \(B\) を、既知の共変量 \(A\) で \(B=\Theta A\) と表します。</p>
    <p lang="en">Can information such as age and sex (<strong>covariates</strong>) explain why shares differ from person to person? Ordinary NMF is \(Y \approx XB\). We write its coefficients as \(B=\Theta A\), where \(A\) holds the known covariates.</p>
    <p lang="ja">形は統計学の<strong>成長曲線モデル（GCM）</strong>や機械学習の<strong>tri-NMF</strong>と同じですが、何が既知かが違います。</p>
    <p lang="en">The form is the same as the <strong>growth curve model (GCM)</strong> in statistics and <strong>tri-NMF</strong> in machine learning, but what is known differs.</p>
    <div class="rs-row">
    <svg class="rs-shape" viewBox="0 0 400 132" role="img" aria-label="Y (P×N) ≈ X (P×Q) Θ (Q×R) A (R×N)">
      <g stroke="#555" stroke-width="1">
        <rect x="2" y="4" width="110" height="88" fill="#ffffff"/><rect x="146" y="4" width="40" height="88" fill="#fdd0a2"/>
        <rect x="204" y="4" width="54" height="40" fill="#c6dbef"/><rect x="276" y="4" width="110" height="54" fill="#e2e6ea"/>
      </g>
      <g text-anchor="middle" fill="#2c3e50" font-size="17" font-weight="700"><text x="57" y="46">Y</text><text x="166" y="46">X</text><text x="231" y="23">Θ</text><text x="331" y="29">A</text><text x="129" y="55" font-size="20">≈</text></g>
      <g text-anchor="middle" fill="#2c3e50" font-size="11"><text x="57" y="63">P×N</text><text x="166" y="63">P×Q</text><text x="231" y="38">Q×R</text><text x="331" y="46">R×N</text></g>
      <g text-anchor="middle" fill="#4a5a68" font-size="12"><text x="57" y="110" lang="ja">データ</text><text x="57" y="110" lang="en">data</text><text x="166" y="110" lang="ja">パターン</text><text x="166" y="110" lang="en">patterns</text><text x="231" y="62" lang="ja">共変量の</text><text x="231" y="62" lang="en">covariate</text><text x="231" y="77" lang="ja">効果</text><text x="231" y="77" lang="en">effects</text><text x="331" y="76" lang="ja">共変量（既知）</text><text x="331" y="76" lang="en">covariates (known)</text></g>
    </svg>
    <table class="rs-table cmp">
      <tr><th><span lang="ja">モデル</span><span lang="en">Model</span></th><th>\(X\)</th><th>\(\Theta\)</th><th>\(A\)</th><th><span lang="ja">非負の制約</span><span lang="en">\(\ge 0\)</span></th></tr>
      <tr><td>GCM <a href="https://doi.org/10.1093/biomet/51.3-4.313">[1]</a></td><td><span lang="ja">既知</span><span lang="en">known</span></td><td><span lang="ja">推定</span><span lang="en">estimated</span></td><td><span lang="ja">既知</span><span lang="en">known</span></td><td><span lang="ja">なし</span><span lang="en">no</span></td></tr>
      <tr class="me"><td><span lang="ja">共変量付きNMF</span><span lang="en">NMF with covariates</span> <a href="https://doi.org/10.5023/jappstat.52.59">[2]</a></td><td><span lang="ja">推定</span><span lang="en">estimated</span></td><td><span lang="ja">推定</span><span lang="en">estimated</span></td><td><span lang="ja">既知</span><span lang="en">known</span></td><td><span lang="ja">あり</span><span lang="en">yes</span></td></tr>
      <tr><td>tri-NMF <a href="https://doi.org/10.1145/1150402.1150420">[3]</a></td><td><span lang="ja">推定</span><span lang="en">estimated</span></td><td><span lang="ja">推定</span><span lang="en">estimated</span></td><td><span lang="ja">推定</span><span lang="en">estimated</span></td><td><span lang="ja">あり</span><span lang="en">yes</span></td></tr>
    </table>
    </div>
    <p lang="ja">パターン \(X\) をデータから学びつつ、\(A\) は既知なので、共変量の効果 \(\Theta\) を読めて、新しい人 \(\boldsymbol{a}\) も \(\hat{\boldsymbol{y}}=X\Theta\boldsymbol{a}\) で予測できます。</p>
    <p lang="en">The patterns \(X\) are learned from the data while \(A\) is known, so we can read the covariate effects \(\Theta\) and predict a new person \(\boldsymbol{a}\) by \(\hat{\boldsymbol{y}}=X\Theta\boldsymbol{a}\).</p>
  </div>

  <div class="card card-data">
    <p lang="ja"><strong>目的関数</strong>　データとの差の二乗和を、\(X\ge 0,\ \Theta\ge 0\) のもとで最小にします。</p>
    <p lang="en"><strong>Objective function.</strong> Minimize the sum of squared errors subject to \(X\ge 0,\ \Theta\ge 0\).</p>
    <div class="rs-math">\[ J(X,\Theta)=\|Y-X\Theta A\|_F^2 \]</div>
    <p lang="ja"><strong>微分</strong>　\(\Theta\) で微分すると、非負の項どうしの差になります。</p>
    <p lang="en"><strong>Derivative.</strong> Differentiating by \(\Theta\) gives a difference of two non-negative terms.</p>
    <div class="rs-math">\[ \frac{\partial J}{\partial \Theta}=2\left(X^\top X\Theta AA^\top-X^\top YA^\top\right) \]</div>
    <p lang="ja"><strong>更新式</strong>　勾配降下 \(\Theta-\eta\odot\partial J/\partial\Theta\) の歩幅を \(\eta=\Theta\oslash(2X^\top X\Theta AA^\top)\) に選ぶと、引き算が消えて<strong>比をかけるだけ</strong>になります。\(X\) も同様です（\(B=\Theta A\)）。</p>
    <p lang="en"><strong>Update rule.</strong> In gradient descent \(\Theta-\eta\odot\partial J/\partial\Theta\), the step size \(\eta=\Theta\oslash(2X^\top X\Theta AA^\top)\) cancels the subtraction, leaving only <strong>multiplication by a ratio</strong>. The same holds for \(X\) (with \(B=\Theta A\)).</p>
    <div class="rs-math rs-pair"><div>\[ \Theta\leftarrow\Theta\odot\frac{X^\top YA^\top}{X^\top X\Theta AA^\top} \]</div><div>\[ X\leftarrow X\odot\frac{YB^\top}{XBB^\top} \]</div></div>
    <p lang="ja">非負の比をかけるので非負のまま保たれ、\(J\) は増えません <a href="https://papers.nips.cc/paper_files/paper/2000/hash/f9d1152547c0bde01830b7e8bd60024c-Abstract.html">[4]</a>。\(X\) の列の和を1にそろえ、\(B\) も列ごとに和を1にすると、1節の「割合」になります。</p>
    <p lang="en">Multiplying by non-negative ratios keeps everything non-negative, and \(J\) never increases <a href="https://papers.nips.cc/paper_files/paper/2000/hash/f9d1152547c0bde01830b7e8bd60024c-Abstract.html">[4]</a>. Scaling each column of \(X\), and then each column of \(B\), to sum to one gives the “shares” of Section 1.</p>
    <p class="rs-note" lang="ja">\(\odot\)、\(\oslash\) と分数は要素ごとの計算。</p>
    <p class="rs-note" lang="en">\(\odot\), \(\oslash\) and the fractions are element-wise.</p>
  </div>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">4. \(A\) の選び方で広がる応用</span><span lang="en">4. Applications: What to Put in \(A\)</span></h2>
  <div class="card card-collab">
    <table class="rs-table left">
      <tr><th><span lang="ja">\(A\) に置くもの</span><span lang="en">What \(A\) holds</span></th><th><span lang="ja">モデル</span><span lang="en">Model</span></th><th><span lang="ja">できること</span><span lang="en">What it does</span></th></tr>
      <tr><td><span lang="ja">性別などの属性</span><span lang="en">Attributes such as sex</span></td><td><a href="https://doi.org/10.1080/01966324.2026.2740470"><span lang="ja">成長曲線型</span><span lang="en">Growth curve</span></a></td><td><span lang="ja">成長や変化の型に、属性がどう効くかを調べる</span><span lang="en">See how attributes affect patterns of growth or change</span></td></tr>
      <tr><td><span lang="ja">位置・時間（カーネル）</span><span lang="en">Location or time (kernel)</span></td><td><a href="https://doi.org/10.5023/jappstat.52.59"><span lang="ja">カーネル型</span><span lang="en">Kernel</span></a></td><td><span lang="ja">データのない場所や時点を、なめらかに予測する</span><span lang="en">Predict smoothly at places or times without data</span></td></tr>
      <tr><td><span lang="ja">過去の観測</span><span lang="en">Past observations</span></td><td><a href="https://doi.org/10.1007/s42081-025-00314-0">NMF-VAR</a></td><td><span lang="ja">経済などの時系列の動きを、少数の型で読む</span><span lang="en">Read economic and other time series as a few patterns</span></td></tr>
      <tr><td><span lang="ja">画像などの特徴量</span><span lang="en">Features of images, etc.</span></td><td><a href="https://doi.org/10.1007/s42081-026-00349-x">NMF-LAB</a></td><td><span lang="ja">ラベルを予測する（教師あり分類）</span><span lang="en">Predict labels (supervised classification)</span></td></tr>
      <tr><td><span lang="ja">属性（個体差も追加）</span><span lang="en">Attributes (plus individual effects)</span></td><td><a href="https://arxiv.org/abs/2603.01468">NMF-RE</a></td><td><span lang="ja">個体差を考慮して効果を調べる（混合効果モデル）</span><span lang="en">Test effects while allowing for individual differences (mixed-effects model)</span></td></tr>
      <tr><td><span lang="ja">原因と結果の変数</span><span lang="en">Cause and outcome variables</span></td><td><a href="https://arxiv.org/abs/2512.18250">NMF-FFB</a></td><td><span lang="ja">結果が潜在因子に戻る循環を調べる（構造方程式モデル）</span><span lang="en">Study feedback from outcomes to latent factors (structural equation model)</span></td></tr>
      <tr><td><span lang="ja">多数の共変量</span><span lang="en">Many covariates</span></td><td><a href="https://arxiv.org/abs/2607.27474">NMF-RRR</a></td><td><span lang="ja">共変量と結果の両方を束ね、束ねどうしの対応を読む</span><span lang="en">Group both covariates and outcomes, and read how the groups correspond</span></td></tr>
      <tr><td><span lang="ja">国などの属性（両側）</span><span lang="en">Attributes of countries, etc. (both sides)</span></td><td><span lang="ja">ネットワーク（研究中）</span><span lang="en">Networks (in progress)</span></td><td><span lang="ja">貿易などのつながりを、グループの間の関係で読む</span><span lang="en">Read links such as trade as relations between groups</span></td></tr>
    </table>
    <p lang="ja">テキストの話題の抽出、画像の分類・照合、ファイナンスを含む社会システムの分析に広げています。</p>
    <p lang="en">We also apply it to topic extraction from text, image classification and matching, and the analysis of social systems including finance.</p>
    <p lang="ja">手法はRパッケージ <a href="https://ksatohds.github.io/nmfkc/">nmfkc</a> で公開しています。<a href="{{ '/papers.html' | relative_url }}">論文</a>と<a href="https://x.gd/rY727">講義資料</a>もご覧ください。</p>
    <p lang="en">The methods are available in the R package <a href="https://ksatohds.github.io/nmfkc/">nmfkc</a>. See also the <a href="{{ '/papers.html' | relative_url }}">publications</a> and <a href="https://x.gd/rY727">lecture notes</a> (in Japanese).</p>
  </div>
  <p class="rs-note">[1] <a href="https://doi.org/10.1093/biomet/51.3-4.313">Potthoff &amp; Roy (1964), Biometrika</a>　[2] <a href="https://doi.org/10.5023/jappstat.52.59">佐藤 (2023), 応用統計学</a>　[3] <a href="https://doi.org/10.1145/1150402.1150420">Ding et al. (2006), KDD</a>　[4] <a href="https://papers.nips.cc/paper_files/paper/2000/hash/f9d1152547c0bde01830b7e8bd60024c-Abstract.html">Lee &amp; Seung (2000), NIPS</a></p>
</div>

<div class="section">
  <h2 class="section-title"><span lang="ja">5. 研究歴と共同研究</span><span lang="en">5. Background and Collaborations</span></h2>
  <div class="card card-history">
    <p lang="ja"><span class="lab-tag history">研究経歴</span><a href="https://www.hiroshima-u.ac.jp/sci/research/listsuugakuka">数学科</a>で統計を学んで<a href="https://www.hiroshima-u.ac.jp/rbm">医学研究所</a>で20年ほど様々なデータを扱う一方で、数理統計的な研究としてモデル選択規準や成長曲線モデルなどの手法の開発をしてきました。</p>
    <p lang="en"><span class="lab-tag history">Background</span>After studying statistics in a department of mathematics, I worked with many kinds of data at a <a href="https://www.hiroshima-u.ac.jp/en/rbm">medical research institute</a> for about 20 years, while developing methods such as model selection criteria and growth curve models.</p>
  </div>
  <div class="card card-collab">
    <p lang="ja"><span class="lab-tag collab">企業連携</span>社会人向けセミナーをはじめ、商品の購買確率や同時購買傾向、不良品の要因探索、自治体の人口動態予測、離職までの期間の要因分析（生存時間解析）、就職の志望理由解析、事故予兆検知、バッテリーの劣化予測、などを担当しました。</p>
    <p lang="en"><span class="lab-tag collab">Industry</span>Seminars for working professionals, and projects on purchase probability and co-purchasing, causes of defects, population forecasts for local governments, time to job separation (survival analysis), reasons for applying to jobs, early signs of accidents, and battery degradation.</p>
  </div>
  <div class="card card-data">
    <p lang="ja"><span class="lab-tag data">共同研究</span>分野横断的に、<a href="https://www.ryudai-igakubu-hokengakka.com/laboratory/nu6/">琉球大学保健学科</a>と臨床データの統計解析やアンケートのテキスト解析、<a href="https://www.hiroshima-u.ac.jp/bungaku/research/staff/ohno_hideshi">広島大学文学部</a>と英文テキスト比較、<a href="https://www.hi.u-tokyo.ac.jp/">東京大学史料編纂所</a>と花押画像の分類、<a href="https://glass1.net/">教育学部</a>とガラスの組成から物性の予測、<a href="https://takaakiaokiwork.github.io/">データサイエンス学部</a>とODデータなども扱っています。<a href="https://www.nhk.jp/p/rekishi-tantei/ts/VR22V15XWL/">NHKの歴史番組</a>に何度かテキスト解析の取材協力をしています。</p>
    <p lang="en"><span class="lab-tag data">Academia</span>Clinical data and survey texts with the <a href="https://www.ryudai-igakubu-hokengakka.com/laboratory/nu6/">University of the Ryukyus</a>, comparison of English texts with <a href="https://www.hiroshima-u.ac.jp/bungaku/research/staff/ohno_hideshi">Hiroshima University</a>, classification of historical signatures (<em>kaō</em>) with the <a href="https://www.hi.u-tokyo.ac.jp/">Historiographical Institute, the University of Tokyo</a>, and, within Shiga University, <a href="https://glass1.net/">properties of glass</a> and <a href="https://takaakiaokiwork.github.io/">origin-destination data</a>. I have also helped <a href="https://www.nhk.jp/p/rekishi-tantei/ts/VR22V15XWL/">NHK history programs</a> with text analysis.</p>
  </div>
</div>

<div class="section" lang="en">
  <h2 class="section-title">Our Ongoing Research</h2>

  <div class="card">
    <ul>
      <li><strong class="author-highlight">K. Satoh</strong>: Applying non-negative matrix factorization with covariates to multivariate time series data as a vector autoregression model, Japanese Journal of Statistics and Data Science, 9, 79-97, 2026. <a class="pub-link" href="https://doi.org/10.1007/s42081-025-00314-0">DOI</a></li>
      <li><strong class="author-highlight">K. Satoh</strong>: Applying non-negative matrix factorization with covariates to label matrix for classification, Japanese Journal of Statistics and Data Science, 2026. <a class="pub-link" href="https://doi.org/10.1007/s42081-026-00349-x">DOI</a> <a class="pub-link" href="https://arxiv.org/abs/2510.10375">arXiv</a></li>
      <li><strong class="author-highlight">K. Satoh</strong>: Applying non-negative matrix factorization with covariates to the longitudinal data as growth curve model, American Journal of Mathematical and Management Sciences, 45(3), 243-263, 2026. <a class="pub-link" href="https://doi.org/10.1080/01966324.2026.2740470">DOI</a> <a class="pub-link" href="https://arxiv.org/abs/2403.05359">arXiv</a></li>
      <li>R package for NMF: nmfkc, officially registered on <a href="https://cran.r-project.org/web/packages/nmfkc/index.html">CRAN</a> (Apr 2026); see also <a href="https://ksatohds.github.io/nmfkc/">https://ksatohds.github.io/nmfkc/</a></li>
    </ul>
  </div>
</div>

</div>

<script defer src="https://cdn.jsdelivr.net/npm/katex@0.19.5/dist/katex.min.js" integrity="sha384-91t/sclDBXkr84jE9wHNQgiqbR3kElWT7NtR2dIuSRlCu5MgJZz8zVXIbxZuF0XJ" crossorigin="anonymous"></script>
<script defer src="https://cdn.jsdelivr.net/npm/katex@0.19.5/dist/contrib/auto-render.min.js" integrity="sha384-EuueiR9dKnqzLXvC6pAUEt3tJ1tkTlO97f7N3Ce89pwD4ImNXZ4caczsLvoGyxPi" crossorigin="anonymous" onload="renderMathInElement(document.querySelector('.research'), { delimiters: [{ left: '\\[', right: '\\]', display: true }, { left: '\\(', right: '\\)', display: false }] });"></script>
