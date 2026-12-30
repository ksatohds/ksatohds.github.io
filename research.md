---
layout: default
title: 研究
description: データを少数のパターンとその割合で読む、非負値行列因子分解（NMF）の研究紹介
---

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/katex@0.19.5/dist/katex.min.css" integrity="sha384-9GzVtz4FSYOG8n9HRH1gKdqz3HKoconrchcSsIFEFrxHs6l/Gv6TANvhSjjwRaTT" crossorigin="anonymous">
<style>
  .rs-table { border-collapse: collapse; font-size: 0.85rem; line-height: 1.5; margin: 14px 0 6px; }
  .rs-table th, .rs-table td { border: 1px solid var(--color-border); padding: 6px 10px; text-align: center; vertical-align: middle; }
  .rs-table th { background: #f4f7fa; color: var(--color-primary); font-weight: 600; }
  .rs-table tr.me td { background: var(--color-accent-light); font-weight: 600; }
  .rs-table.left td, .rs-table.left th { text-align: left; }
  .rs-table img { display: block; width: 58px; height: 58px; border-radius: 0; border: 1px solid #aab4be; margin: 0 auto; }
  .rs-table .rec { color: #c62828; font-weight: 700; }
  .rs-bar { display: flex; width: 90px; height: 12px; margin: 0 auto 2px; }
  .rs-bar i { display: block; background: #4682b4; }
  .rs-bar i:first-child { background: #ff6347; }
  .rs-key { display: inline-block; width: 10px; height: 10px; margin-right: 3px; }
  .rs-note { font-size: 0.78rem; color: var(--color-text-light); }
  .rs-math { overflow-x: auto; overflow-y: hidden; }
  .rs-pair { display: flex; flex-wrap: wrap; justify-content: center; gap: 0 48px; }
  .rs-table.cmp td + td, .rs-table tr > th:first-child { white-space: nowrap; }
  .rs-row { display: flex; flex-wrap: wrap; align-items: center; gap: 8px 32px; }
  .rs-text { flex: 1 1 300px; }
  .rs-text p + p { margin-top: 8px; }
  .rs-shape { flex: 0 1 400px; min-width: 0; font-family: var(--font-sans); }
  @media (max-width: 600px) {
    .research .card { padding: 18px 14px; }
    .rs-table { font-size: 0.8rem; }
    .rs-table th, .rs-table td { padding: 5px 4px; }
    .rs-table img { width: 44px; height: 44px; }
    .rs-table th.v span { writing-mode: vertical-rl; }
    .rs-bar { width: 64px; }
    .rs-pair .katex-display { margin: 0.4em 0; }
  }
</style>

<div class="research">

<div class="section">
  <h2 class="section-title">研究</h2>
  <p>たくさんのデータを、<strong>少数のパターンとその割合</strong>で読む。そのための道具「非負値行列因子分解（NMF）」を、統計モデルとして研究しています。</p>
</div>

<div class="section">
  <h2 class="section-title">1. パターンと割合で読む</h2>
  <div class="card card-research">
    <div class="rs-row">
    <table class="rs-table">
      <tr><th>部品</th><th><img src="{{ 'image/research/y1.png' | relative_url }}" alt="画像1">画像1</th><th><img src="{{ 'image/research/y2.png' | relative_url }}" alt="画像2">画像2</th><th><img src="{{ 'image/research/y3.png' | relative_url }}" alt="画像3">画像3</th><th><img src="{{ 'image/research/y4.png' | relative_url }}" alt="画像4">画像4</th></tr>
      <tr><th><img src="{{ 'image/research/x1.png' | relative_url }}" alt="縦棒">縦棒</th><td style="background: rgba(41,128,185,0.46)">0.83</td><td style="background: rgba(41,128,185,0.04)">0.08</td><td style="background: rgba(41,128,185,0.17)">0.30</td><td>0.00</td></tr>
      <tr><th><img src="{{ 'image/research/x2.png' | relative_url }}" alt="横棒">横棒</th><td style="background: rgba(41,128,185,0.09)">0.17</td><td style="background: rgba(41,128,185,0.33)">0.60</td><td>0.00</td><td style="background: rgba(41,128,185,0.13)">0.23</td></tr>
      <tr><th><img src="{{ 'image/research/x3.png' | relative_url }}" alt="四角">四角</th><td>0.00</td><td style="background: rgba(41,128,185,0.18)">0.32</td><td style="background: rgba(41,128,185,0.38)">0.70</td><td style="background: rgba(41,128,185,0.42)">0.77</td></tr>
      <tr><th>列の和</th><td>1.00</td><td>1.00</td><td>1.00</td><td>1.00</td></tr>
    </table>
    <div class="rs-text">
      <p>上段の4枚は、いくつかの図形を違う濃さで重ねた画像です。</p>
      <p>NMFに「部品は3種類」とだけ伝えると、混ぜる前の図形（左の列）と、<strong>混ぜた割合</strong>（表の数字）を見つけます。</p>
      <p>式では、データ \(Y\) を部品 \(X\) と係数行列 \(B\) の積で \(Y \approx XB\) と表します。表の数字は、\(B\) を画像（列）ごとに和が1になるようにそろえた割合です。</p>
      <p>画像1は「縦棒 0.83、横棒 0.17、四角 0.00」。225個の点の画像が、3つの数字で読めました。</p>
      <p class="rs-note">人工データ。割合は線の量（濃さ×点の数）で測っています。</p>
    </div>
    </div>
  </div>
</div>

<div class="section">
  <h2 class="section-title">2. 「おすすめ商品」のしくみ</h2>
  <div class="card card-history">
    <p>同じことを買い物の記録（●＝買った）でしてみます。NMFが見つけた2つのパターンは、<strong>スイーツ好き</strong>（ケーキ・チョコ・クッキー）と<strong>ヘルシー好き</strong>（サラダ・ヨーグルト・フルーツ）でした。</p>
    <table class="rs-table">
      <tr><th></th><th class="v"><span>ケーキ</span></th><th class="v"><span>チョコ</span></th><th class="v"><span>クッキー</span></th><th class="v"><span>サラダ</span></th><th class="v"><span>ヨーグルト</span></th><th class="v"><span>フルーツ</span></th><th>好みの割合<br><span class="rs-note"><span class="rs-key" style="background:#ff6347"></span>スイーツ <span class="rs-key" style="background:#4682b4"></span>ヘルシー</span></th></tr>
      <tr><th>明子</th><td>●</td><td>●</td><td>●</td><td>0.0</td><td>0.3</td><td>0.0</td><td><div class="rs-bar"><i style="width:100%"></i><i style="width:0"></i></div>1.00 : 0.00</td></tr>
      <tr><th>健太</th><td>0.0</td><td>0.3</td><td>0.0</td><td>●</td><td>●</td><td>●</td><td><div class="rs-bar"><i style="width:0"></i><i style="width:100%"></i></div>0.00 : 1.00</td></tr>
      <tr><th>花子</th><td>●</td><td>●</td><td class="rec">0.6</td><td>0.0</td><td>0.2</td><td>0.0</td><td><div class="rs-bar"><i style="width:100%"></i><i style="width:0"></i></div>1.00 : 0.00</td></tr>
      <tr><th>大輔</th><td>0.0</td><td>0.2</td><td>0.0</td><td>●</td><td class="rec">0.6</td><td>●</td><td><div class="rs-bar"><i style="width:0"></i><i style="width:100%"></i></div>0.00 : 1.00</td></tr>
      <tr><th>美咲</th><td>●</td><td class="rec">0.7</td><td>●</td><td>0.1</td><td>●</td><td>0.1</td><td><div class="rs-bar"><i style="width:86%"></i><i style="width:14%"></i></div>0.86 : 0.14</td></tr>
      <tr><th>太郎</th><td>0.3</td><td>●</td><td>0.2</td><td>●</td><td>●</td><td>●</td><td><div class="rs-bar"><i style="width:18%"></i><i style="width:82%"></i></div>0.18 : 0.82</td></tr>
    </table>
    <p>パターンを好みの分だけ足し合わせると、まだ買っていない商品にも数字が出ます。これが<strong>おすすめ度</strong>です。花子さんにはクッキー、大輔さんにはヨーグルト、美咲さんにはチョコがおすすめです。</p>
    <p class="rs-note">人工データ。自分のデータで試すには <a href="{{ '/html_app/nmf_app.html' | relative_url }}">NMFアプリ</a>（ブラウザで動きます）。</p>
  </div>
</div>

<div class="section">
  <h2 class="section-title">3. 研究テーマ：共変量付きNMF \(Y \approx X\Theta A\)</h2>
  <div class="card card-data">
    <p>年齢や性別などの情報（<strong>共変量</strong>）で、人ごとの割合の違いを説明できないでしょうか。通常のNMF \(Y \approx XB\) の係数 \(B\) を、既知の共変量 \(A\) で \(B=\Theta A\) と表します。</p>
    <p>形は統計学の<strong>成長曲線モデル（GCM）</strong>や機械学習の<strong>tri-NMF</strong>と同じですが、何が既知かが違います。</p>
    <div class="rs-row">
    <svg class="rs-shape" viewBox="0 0 400 132" role="img" aria-label="Y（P×N）を X（P×Q）、Θ（Q×R）、A（R×N）の積で近似する図">
      <g stroke="#555" stroke-width="1">
        <rect x="2" y="4" width="110" height="88" fill="#ffffff"/><rect x="146" y="4" width="40" height="88" fill="#fdd0a2"/>
        <rect x="204" y="4" width="54" height="40" fill="#c6dbef"/><rect x="276" y="4" width="110" height="54" fill="#e2e6ea"/>
      </g>
      <g text-anchor="middle" fill="#2c3e50" font-size="17" font-weight="700"><text x="57" y="46">Y</text><text x="166" y="46">X</text><text x="231" y="23">Θ</text><text x="331" y="29">A</text><text x="129" y="55" font-size="20">≈</text></g>
      <g text-anchor="middle" fill="#2c3e50" font-size="11"><text x="57" y="63">P×N</text><text x="166" y="63">P×Q</text><text x="231" y="38">Q×R</text><text x="331" y="46">R×N</text></g>
      <g text-anchor="middle" fill="#4a5a68" font-size="12"><text x="57" y="110">データ</text><text x="166" y="110">パターン</text><text x="231" y="62">共変量の</text><text x="231" y="77">効果</text><text x="331" y="76">共変量（既知）</text></g>
    </svg>
    <table class="rs-table cmp">
      <tr><th>モデル</th><th>\(X\)</th><th>\(\Theta\)</th><th>\(A\)</th><th>非負の制約</th></tr>
      <tr><td>GCM <a href="https://doi.org/10.1093/biomet/51.3-4.313">[1]</a></td><td>既知</td><td>推定</td><td>既知</td><td>なし</td></tr>
      <tr class="me"><td>共変量付きNMF <a href="https://doi.org/10.5023/jappstat.52.59">[2]</a></td><td>推定</td><td>推定</td><td>既知</td><td>あり</td></tr>
      <tr><td>tri-NMF <a href="https://doi.org/10.1145/1150402.1150420">[3]</a></td><td>推定</td><td>推定</td><td>推定</td><td>あり</td></tr>
    </table>
    </div>
    <p>パターン \(X\) をデータから学びつつ、\(A\) は既知なので、共変量の効果 \(\Theta\) を読めて、新しい人 \(\boldsymbol{a}\) も \(\hat{\boldsymbol{y}}=X\Theta\boldsymbol{a}\) で予測できます。</p>
  </div>

  <div class="card card-data">
    <p><strong>目的関数</strong>　データとの差の二乗和を、\(X\ge 0,\ \Theta\ge 0\) のもとで最小にします。</p>
    <div class="rs-math">\[ J(X,\Theta)=\|Y-X\Theta A\|_F^2 \]</div>
    <p><strong>微分</strong>　\(\Theta\) で微分すると、非負の項どうしの差になります。</p>
    <div class="rs-math">\[ \frac{\partial J}{\partial \Theta}=2\left(X^\top X\Theta AA^\top-X^\top YA^\top\right) \]</div>
    <p><strong>更新式</strong>　勾配降下 \(\Theta-\eta\odot\partial J/\partial\Theta\) の歩幅を \(\eta=\Theta\oslash(2X^\top X\Theta AA^\top)\) に選ぶと、引き算が消えて<strong>比をかけるだけ</strong>になります。\(X\) も同様です（\(B=\Theta A\)）。</p>
    <div class="rs-math rs-pair"><div>\[ \Theta\leftarrow\Theta\odot\frac{X^\top YA^\top}{X^\top X\Theta AA^\top} \]</div><div>\[ X\leftarrow X\odot\frac{YB^\top}{XBB^\top} \]</div></div>
    <p>非負の比をかけるので非負のまま保たれ、\(J\) は増えません <a href="https://papers.nips.cc/paper_files/paper/2000/hash/f9d1152547c0bde01830b7e8bd60024c-Abstract.html">[4]</a>。\(X\) の列の和を1にそろえると、\(B\) の列の比が「割合」になります。</p>
    <p class="rs-note">\(\odot\)、\(\oslash\) と分数は要素ごとの計算。</p>
  </div>
</div>

<div class="section">
  <h2 class="section-title">4. \(A\) の選び方で広がる応用</h2>
  <div class="card card-collab">
    <table class="rs-table left">
      <tr><th>\(A\) に置くもの</th><th>モデル</th><th>できること</th></tr>
      <tr><td>性別などの属性</td><td><a href="https://doi.org/10.1080/01966324.2026.2740470">成長曲線型</a></td><td>成長や変化の型に、属性がどう効くかを調べる</td></tr>
      <tr><td>位置・時間（カーネル）</td><td><a href="https://doi.org/10.5023/jappstat.52.59">カーネル型</a></td><td>データのない場所や時点を、なめらかに予測する</td></tr>
      <tr><td>過去の観測</td><td><a href="https://doi.org/10.1007/s42081-025-00314-0">NMF-VAR</a></td><td>経済などの時系列の動きを、少数の型で読む</td></tr>
      <tr><td>画像などの特徴量</td><td><a href="https://doi.org/10.1007/s42081-026-00349-x">NMF-LAB</a></td><td>ラベルを予測する（教師あり分類）</td></tr>
      <tr><td>属性（個体差も追加）</td><td><a href="https://arxiv.org/abs/2603.01468">NMF-RE</a></td><td>個体差を考慮して効果を調べる（混合効果モデル）</td></tr>
      <tr><td>原因と結果の変数</td><td><a href="https://arxiv.org/abs/2512.18250">NMF-FFB</a></td><td>結果が潜在因子に戻る循環を調べる（構造方程式モデル）</td></tr>
      <tr><td>多数の共変量</td><td><a href="https://arxiv.org/abs/2607.27474">NMF-RRR</a></td><td>共変量と結果の両方を束ね、束ねどうしの対応を読む</td></tr>
      <tr><td>国などの属性（両側）</td><td>ネットワーク（研究中）</td><td>貿易などのつながりを、グループの間の関係で読む</td></tr>
    </table>
    <p>テキストの話題の抽出、画像の分類・照合、ファイナンスを含む社会システムの分析に広げています。</p>
    <p>手法はRパッケージ <a href="https://ksatohds.github.io/nmfkc/">nmfkc</a> で公開しています。<a href="{{ '/papers.html' | relative_url }}">論文</a>と<a href="https://x.gd/rY727">講義資料</a>もご覧ください。</p>
  </div>
  <p class="rs-note">[1] <a href="https://doi.org/10.1093/biomet/51.3-4.313">Potthoff &amp; Roy (1964), Biometrika</a>　[2] <a href="https://doi.org/10.5023/jappstat.52.59">佐藤 (2023), 応用統計学</a>　[3] <a href="https://doi.org/10.1145/1150402.1150420">Ding et al. (2006), KDD</a>　[4] <a href="https://papers.nips.cc/paper_files/paper/2000/hash/f9d1152547c0bde01830b7e8bd60024c-Abstract.html">Lee &amp; Seung (2000), NIPS</a></p>
</div>

</div>

<script defer src="https://cdn.jsdelivr.net/npm/katex@0.19.5/dist/katex.min.js" integrity="sha384-91t/sclDBXkr84jE9wHNQgiqbR3kElWT7NtR2dIuSRlCu5MgJZz8zVXIbxZuF0XJ" crossorigin="anonymous"></script>
<script defer src="https://cdn.jsdelivr.net/npm/katex@0.19.5/dist/contrib/auto-render.min.js" integrity="sha384-EuueiR9dKnqzLXvC6pAUEt3tJ1tkTlO97f7N3Ce89pwD4ImNXZ4caczsLvoGyxPi" crossorigin="anonymous" onload="renderMathInElement(document.querySelector('.research'), { delimiters: [{ left: '\\[', right: '\\]', display: true }, { left: '\\(', right: '\\)', display: false }] });"></script>
