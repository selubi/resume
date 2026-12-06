// src/resumes/ja.typ
// Content © Gregorius Bryan. All rights reserved. Not covered by the repository's MIT license.

#import "/src/lib/selu-cv.typ": *

#show: resume.with(
  // Your name: the big heading at the top, and the PDF's Author field
  author: "Gregorius Bryan",
  // Title metadata for the PDF, and on the footer (defaults to "<author>'s Resume")
  title: "Gregorius Bryanの職務経歴書",
  location: "東京、日本",
  email: "gregorius.bryan@selubi.tech",
  github: "github.com/selubi",
  linkedin: "linkedin.com/in/selubi",
  lang: "ja",
  accent-color: rgb("#14213D"),
  // Set by the build: typst compile --input source=...
  source: sys.inputs.at("source", default: ""),
)

== 概要

プラットフォーム＆インフラ領域のシニアエンジニアとして、社内顧客向けに開発者プラットフォームとベアメタルインフラを構築してきました。

英語・日本語（JLPT N1）・インドネシア語のトリリンガルです。日本人中心のチームと多国籍チームの両方で、言語・時差・仕事の進め方の違いを越えて成果を出しています。組織ごとの意思決定の仕方に合わせ、スピード重視の推進と事前の根回しによる合意形成を使い分けています。肩書きに頼らず関係者の納得を得て、チームや会社をまたぐ施策を定着させた実績があります。

ウーブン・バイ・トヨタでは、4,000名超の開発者が利用するAD/ADAS向けモノレポにおいて、Pythonツールチェーンや再現可能なオフラインビルドから、セキュリティ問題の修正やインシデント対応まで、開発者プラットフォームの整備を推進しています。楽天では、6万台超のサーバーを擁するベアメタルIaaS基盤の運用を自動化・標準化し、入社3年足らずでシニアに昇格しました。

漠然とした要望を具体的な課題に落とし込むところから設計、チーム横断の導入、長期的な保守まで、オーナーシップを持って一気通貫で担う姿勢が評価されてきました。構築したシステムは、周囲がほとんど手を入れずに済むほど安定稼働しています。ボトルネックでありながら誰も拾わないボールを、手を挙げて拾ってきました。チームにとって前例のない領域でも、高度な専門分野でも、短期間で習得し成果につなげてきました。AIは使いどころを見極めて活用しています。最終的な判断と責任は自分が持ち、生成されたコードはリリース前に必ず自らレビューしています。

*就労資格:* 日本（在留資格: 技術・人文知識・国際業務）、インドネシア（国籍保有） \
*本職務経歴書の最新版:* #link("https://resume.selubi.tech/ja")[https://resume.selubi.tech/ja]（日本語）、#link("https://resume.selubi.tech/en")[https://resume.selubi.tech/en]（英語）

== 職歴

#institution(
  institution: "ウーブン・バイ・トヨタ株式会社",
  location: "東京、日本",
)\
#role(
  role: "プラットフォームエンジニア（派遣）",
  dates: [2026/01 -- 現在],
)
- トヨタグループ各社にまたがる4,000名超の開発者が利用するAD/ADAS向けモノレポ（Bazel、Poetry、独自スクリプト）を対象に、Pythonインタープリタの決定方針を設計。PythonをOSのライフサイクルから切り離し、OS移行において6か月以上続いていたPython起因のブロッカーを、入社4か月以内に解消。方針を実装し、各社のコードオーナーの承認を得て本番導入。pyenvでビルドしたバージョン固定のインタープリタをCI・開発用イメージに組み込み、独自のPythonツールチェーン経由でBazelへ提供することで、開発者のワークフローを一切変えずに展開。
- オフラインビルドのワークフローを設計・構築。コンプライアンス要件であるリリースビルドの保管と、ネットワーク接続なしでの再現を実現。標準の手法が使えない、長期保守が前提の数百万行規模のBazelモノレポに適用し、正式な手順として公開。
- 業界全体に影響したeMudhra認証局（CA）の侵害に対し、Pythonエコシステムのエキスパートとして2種類の車載プラットフォーム向けコンテナイメージを修正。イメージ内のすべてのpipとCA証明書バンドルから該当のルート証明書を削除。再発を防ぐセキュリティ検査をイメージビルドに追加。Dockerなど他のツールの改修もレビュー。
- 18名のチーム向けに、Arene組織標準に準拠した軽量なインシデント対応プロセスを設計。報告は、最小限の入力で起票できる形に簡素化。経過報告とポストモーテムを兼ねたテンプレートを作成し、対応作業を見える化。承認を経て、現行プロセスの基盤として定着。

#institution(
  institution: "楽天グループ株式会社",
  location: "東京、日本",
)\
#role(
  role: "シニアインフラエンジニア",
  dates: [2026/01],
)
- ハードウェア検証ラボ構築とサーバー廃棄のプロジェクトを主導した実績が評価され、シニアに昇格。2025年末の人事評価で、退職を申し出た後に決定。担当していた全領域を、5名のエンジニアに分担して引き継ぎ。


#role(
  role: "インフラエンジニア",
  dates: [2025/01 -- 2025/12],
)
- 購買前ベンチマーク用のハードウェア検証ラボをゼロから構築。ネットワーク、プロビジョニング、ツール群まで本番環境から独立させて整備。プロジェクトのプリンシパルエンジニアから設計責任者兼オーナーを引き継ぎ、全体設計、調達戦略、自動テストを一貫して担当。
- サーバー廃棄のワークフロー全体を設計・実装し、組織の標準プロセスとして確立。シリアル番号をキーに、物理（Device42）・論理（社内システム）の管理データを突合する方針について、関係チーム間の合意を形成。多段の安全チェックを順に適用し、廃棄候補の優先度付けを自動化。
- 老朽化サーバー5,000台超を退役（自ら3,000台超、育成した後任が2,000台超）。月数百万円規模の削減と属人化解消。
- Chef cookbookの同期パイプライン（ソースリポジトリ→全AZのChef Server）をリファクタリングし、競合状態を解消。環境ごとに再現性と整合性のある同期を実現し、日次同期時間を6時間から30分に短縮。

#role(
  role: "アソシエイトインフラエンジニア",
  dates: [2023/04 -- 2024/12],
)
- 返却サーバーを再提供前に検査するリサイクル工程を、拡張可能なパイプラインとして再構築。既知のSSDファームウェア不具合を機に、ファームウェアの自動更新やヘルスチェックを組み込み。組織全体のプロビジョニングエラー率を30%から10%に下げることに貢献。
- AZの新規構築からサーバー廃棄までを担う、20万行超のPython製自動化基盤を共同オーナーとして開発・保守。同基盤はJenkins上で社内のプロビジョニングシステムやChef Infraなどを統合制御し、グローバルなベアメタル環境の6万台超のサーバーを管理。


== 学歴

#institution(
  institution: "関西学院大学",
  location: "兵庫、日本",
)\
#role(
  role: "学士（工学） 理工学部 人間システム工学科",
  dates: [2019/04 -- 2023/03],
)
- 学科内で成績最優秀（GPA 3.88/4.0）。全課程を日本語で修了。
- 学費と月々の生活費を賄う、成績に基づく給付型奨学金を複数受給（受賞履歴参照）。
- 岡留研究室にて自然言語処理（NLP）を研究し、学部在学中に筆頭著者として学術論文を発表（学術論文参照）。
- 課外活動: 大学祭総部、プロジェクションマッピング団体。

== スキル

- *言語:* 英語（ネイティブに近いレベル）、日本語（ネイティブに近いレベル／JLPT N1）、インドネシア語（母語）

- *システム＆インフラ:* Linux（Debian系・RHEL系）、ネットワーク、Bare-Metal-as-a-Service（BMaaS）、サーバー機器（物理設置、ファームウェア、ヘルスチェック、ベンチマーク）、サーバーライフサイクル管理（物理・論理）、DCIM（Device42）、オンプレミス・プライベートクラウド、閉域環境

- *プラットフォーム＆DevOps:* Bazel、Pythonツールチェーン・パッケージング、再現可能なビルド、Nix、Docker、Jenkins、GitHub Actions、CI/CD、Cloudflare（Workers、DNS）、Chef Infra、Ansible、Infrastructure as Code（IaC）、インシデント対応、開発者向けツール

- *プログラミング言語:* Python、Bash（業務で常用）／Ruby、C++（使用経験あり）

== 資格
#certification(
  name: "Dante Certification Level 3",
  date: [2025/01],
  issuer: "Audinate",
)

#certification(
  name: "AWS Certified Solutions Architect – Associate",
  date: [2024/03],
  issuer: "Amazon Web Services（AWS）",
)

#certification(
  name: "応用情報技術者試験",
  date: [2022/12],
  issuer: "情報処理推進機構（IPA）",
)

#certification(
  name: "TOEIC L&R 990点（満点）",
  date: [2021/11],
  issuer: "ETS",
)

#certification(
  name: "日本語能力試験 N1",
  date: [2019/01],
  issuer: "日本国際教育支援協会（JEES）",
)

#certification(
  name: "TOEFL iBT 108点",
  date: [2019/01],
  issuer: "ETS",
)

== 学術論文
#institution(
  institution: "The 20th Annual Workshop of the Australasian Language Technology Association",
  location: "アデレード、オーストラリア",
)\
#role(
  role: "Generating Code-Switched Text from Monolingual Text with Dependency Tree",
  dates: [2022/12],
)

== 受賞履歴
#certification(
  name: "私費留学生奨学金",
  date: [2019 -- 2023],
  issuer: "佐藤陽国際奨学財団",
)

#certification(
  name: "産学合同育英奨学金",
  date: [2020 -- 2022],
  issuer: "関西学院大学",
)

#certification(
  name: "関西学院大学理工学部同窓会奨励賞",
  date: [2023],
  issuer: "関西学院大学",
)

== その他の経験
- 競技プログラミング（AtCoder 緑色、C++を使用）。
- 趣味として音響機器やAVoIPを用いたネットワーク構築を実践。
- 楽天およびウーブン・バイ・トヨタにて、チームイベントや社内交流の企画・運営を担当。
- AI活用人材育成プログラムのスタディアシスタントとして、学生の開発環境構築とAPIアーキテクチャの理解を支援。
- 大学受験を控えた留学生30名のクラスで数学講師を担当。
