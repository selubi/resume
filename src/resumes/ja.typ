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

大規模な開発者向けプラットフォームおよびインフラを専門とする、シニア プラットフォーム＆インフラエンジニアです。日・英・インドネシア語のトリリンガル（TOEIC 990 / JLPT N1）であり、実力評価による早期のシニアポジション昇格を果たしました。

実績として、4,000名以上の開発者が関与する環境において、ソフトウェアの実行環境をインフラから分離（デカップリング）し、技術的ボトルネックを解消することでグローバル規模のOS移行を推進しました。さらに、インフラ管理の領域では、6万台規模のサーバー群の運用および自動化を牽引した経験を持っています。

大規模環境におけるPythonエコシステムの管理およびインフラ自動化について、深い知見を持っています。ハンズオンでの高度な技術力と、多様な文化が交差するグローバルチームにおいて、利害が複雑に絡むステークホルダーを巻き込み、プロジェクトを推進する能力を強みとしています。

== 職歴

#institution(
  institution: "ウーブン・バイ・トヨタ株式会社",
  location: "東京、日本",
)\
#role(
  role: "プラットフォームエンジニア（派遣）",
  dates: [2026/01 -- 現在],
)
- AD/ADAS領域において、トヨタグループ各社を横断する4,000名超の開発者が利用する異種混在のモノレポ環境（Bazel、Poetry、独自スクリプト等）に対し、標準化されたPythonインタープリタ決定ポリシーを策定。共通のインタープリタ呼び出し基盤を実装して同ポリシーをシステムに組み込むことで、Pythonの実行環境をOSのライフサイクルから切り離し、開発者への影響を最小限に抑えつつグローバル規模のOSアップグレードのブロッカーを解消。

#institution(
  institution: "楽天グループ株式会社",
  location: "東京、日本",
)\
#role(
  role: "シニアインフラエンジニア",
  dates: [2026/01],
)
- ハードウェア検証ラボの構築および大規模サーバー廃棄プロジェクトを主導した実績が評価され、シニアポジション（Grade A / P4）へ早期昇格を達成。


#role(
  role: "インフラエンジニア",
  dates: [2025/01 -- 2025/12],
)
- 購買前ベンチマーク用の独立したハードウェア検証ラボをゼロから構築。プリンシパルエンジニアよりプロジェクトオーナーを継承し、設計の進化から調達戦略、自動テスト実装までを一貫して担当。
- 組織標準となるサーバー廃棄のワークフローをEnd-to-End設計・実装。5,000台超の老朽化サーバー退役により月間数百万円規模のコスト削減を実現。後任へのメンタリングを通じ、持続可能な運用体制を確立。
- 20万行超のPythonコードで構成される社内自動化基盤の共同オーナーとして、運用保守および継続的な機能改善を主導。複雑なインフラ障害の根本原因分析（RCA）を通じて課題の特定と改善を繰り返し、多部署にわたる運用プロセスの最適化に貢献。

#role(
  role: "アソシエイトインフラエンジニア",
  dates: [2023/04 -- 2024/12],
)
- 6万台規模のグローバルなベアメタル・アズ・ア・サービス（BMaaS）プラットフォームにおいて、Python/Bash/Jenkinsを用いた多岐にわたる自動化パイプラインを構築・改善。大規模環境におけるサーバープロビジョニングと構成管理（Chef Infra）のワークフローを効率化。
- Python製Chef配信システムをリファクタリングし、競合状態の非決定的な挙動を排除。各環境境界内の整合性を担保し、日次同期時間を12分の1（6時間から30分）へ短縮。
- ファームウェア更新およびハード・ネットワークのヘルスチェックを自動化。プロビジョニングエラー率の30%から10%への低減に大きく寄与し、デプロイの信頼性向上に貢献。


== 学歴

#institution(
  institution: "関西学院大学",
  location: "兵庫、日本",
)\
#role(
  role: "工学（情報）",
  dates: [2019/04 -- 2023/03],
)
- 学科内成績最優秀者（GPA 3.88/4.0）。全課程を日本語で修了。
- 成績優秀者として、学費および月々の生活費をカバーする複数の給付型奨学金を受給（受賞履歴参照）。
- 学部在学中に筆頭著者として学術論文を発表（学術論文参照）。
- 課外活動: 大学祭総部, プロジェクションマッピング

== スキル

- *言語:* 英語（ネイティブに近いレベル / TOEFL iBT 108）、日本語（ネイティブに近いレベル / JLPT N1）、インドネシア語（母国語）

- *システム＆インフラ:* Linux、Bare-Metal-as-a-Service (BMaaS)、サーバーの物理・論理一元管理、オンプレミス・プライベートクラウド

- *プラットフォーム＆DevOps:* Bazel、Nix、Chef Infra、Ansible、Jenkins、GitHub Actions、Docker、開発者向けツール群

- *プログラミング言語:* Python、Bash、Go、Ruby、C++

== 資格
#certification(
  name: "Dante Certification Level 3",
  date: [2025/01],
  issuer: "Audinate",
)

#certification(
  name: "AWS Certified Solutions Architect - Associate",
  date: [2024/03],
  issuer: "Amazon Web Services (AWS)",
)

#certification(
  name: "応用情報技術者試験",
  date: [2022/12],
  issuer: "情報処理推進機構",
)

#certification(
  name: "TOEIC L&R 満点 (990 点)",
  date: [2021/11],
  issuer: "ETS",
)

#certification(
  name: "基本情報技術者試験",
  date: [2021/03],
  issuer: "情報処理推進機構",
)

#certification(
  name: "日本語能力試験一級 (N1)",
  date: [2019/01],
  issuer: "JEES",
)

#certification(
  name: "TOEFL iBT (108 点)",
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

== 経験（その他）
- 競技プログラミング (AtCoder 緑色, C++を使用).
- Dante Certified Level 3認定。趣味として音響機器やAVoIPを用いたネットワーク構築を実践。
- AI活用人材育成プログラムスタディアシスタント: 学生にクライアントサーバーAPIアーキテクチャと仮想環境の指導
- 留学生向け学受験準備の数学講座を担当（30名程度）
