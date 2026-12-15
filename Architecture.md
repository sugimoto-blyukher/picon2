P!CON — Software Architecture
- Version: 0.1
- Status: Proposed / PoC
1. Overview
P!CONの既存バックエンドを中央集約型からエッジ自律型へ再設計する。
専門処理層をWebAssemblyモジュールとして実装し、Flutterアプリケーションに組み込んだWasmランタイム上で実行する。UI、CORE層およびその他のアプリケーション処理はFlutter/Dart側が担う。
2. Design Goals
- 専門処理層の計算機中立性
- エッジ端末上での自律的な処理
- 専門処理モジュールの独立性と交換可能性
- ケーパビリティに基づくホスト資源へのアクセス制御
- マルチプラットフォーム対応
- 複雑性の局所化と、人間によるレビュー可能性の維持
3. System Architecture
以下は目標とする論理構成であり、実装済みの構成を表すものではない。
```mermaid
flowchart TD
    Server[Distribution Server] -. Module distribution .-> App
    subgraph App[Flutter Application]
        UI[UI Layer] <--> Core[CORE Layer]
        Core <--> Bridge[Runtime Interface / FFI]
        Bridge <--> Runtime[Embedded WAMR]
        Runtime <--> Audio[Audio Wasm Module]
        Runtime <--> Vision[Vision Wasm Module]
        Runtime <--> Other[Other Wasm Modules]
        Core <--> Platform[Platform Interface]
        Runtime <--> Host[Host API]
        Host <--> Platform
    end
    Platform <--> OS[Operating System / Native APIs]
    OS <-->|BLE| Device[P!CON Device]
```
専門処理モジュールの種類、配信サーバーおよびデバイス通信は将来的な実装対象であり、初期PoCには含めない。
4. Component Responsibilities
Component	Responsibility
UI Layer	利用者との対話、状態および処理結果の表示
CORE Layer	専門処理結果の統合、アプリケーションの状態管理、制御判断
Runtime Interface / FFI	Dartとネイティブランタイム間の接続、呼び出しとリソース管理
Embedded Wasm Runtime	Wasmモジュールのロード、インスタンス化、実行、解放
Wasm Modules	音声・画像等の個別の専門処理
Host API	モジュールに許可されたホスト機能の公開
Platform Interface	OS固有の機能、センサー、通信、必要に応じたネイティブ推論への接続
Distribution Server	将来的なモジュール配信。実行時の判定には関与しない
Platform InterfaceやHost APIは論理的な責務を示す。独立したクラスやパッケージとして実装することを要求しない。
5. Architectural Constraints
- 専門処理はWasmモジュールとして分離する。UI、CORE層およびアプリケーション全体の管理はFlutter/Dart側に置く。
- Wasmランタイムはアプリケーション内に組み込む。外部プロセスや中央サーバーを実行の前提にしない。
- UIはランタイムのC APIやネイティブポインタを直接操作しない。ランタイム操作は必要最小限のRuntime Interfaceに集約する。
- WAMR固有の実装詳細をCORE層やUIに露出させない。ただし、複数ランタイムを想定したFactory等を先行実装しない。
- Wasmモジュールは必要なホスト機能を明示的に許可されたAPI経由で利用する。OS固有の処理をモジュールに直接依存させない。
- AI推論にネイティブ機能が必要な場合はHost API経由の利用を検討する。推論方式およびデータ交換形式は個別の仕様書で定める。
- リソースの所有権、ライフサイクル、エラーの伝播を明確にする。
- モジュール取得後のオフライン動作を設計目標とする。動的配信の方法は対象OSの制約を検証して決定する。
- 将来の拡張を理由に未使用の抽象化、並行処理、管理機構を導入しない。
6. Repository Structure
picon/
├── AGENTS.md
├── Architecture.md
├── README.md
├── picon_edge/          # Flutter application
├── modules/             # Wasm module sources (planned)
└── docs/
    └── specs/           # Feature specifications (planned)
その他のディレクトリは必要になった時点で追加する。WAMRの配置およびビルド統合方式は初期PoCの仕様で決定する。
7. Initial Technical Direction
Technology	Status
Flutter / Dart	採用方針
WebAssembly	採用方針
WAMR	第一候補。PoCで検証
Dart FFI / C API	ランタイム組み込み方式の候補
Linux x86_64	初期検証環境
Android ARM64	次の検証対象
iOS	将来の対応候補。実現性は未検証
8. Initial Scope
初期PoCでは、以下の成立性のみを検証する。
- Flutterアプリケーションの起動
- WAMRの組み込みと初期化
- 同梱された単純なWasmモジュールのロードと関数実行
- 実行結果のUI表示
- 失敗時のエラー処理と確保済みリソースの解放
CORE層、AI処理、動的配信、BLE通信、複数モジュール管理、実行資源制限、並行実行は初期PoCの対象外とする。UIは動作確認用とし、最終的なデザインは確定しない。
9. Architecture Governance
- AGENTS.md に定める開発・承認規則に従う。
- 個別の機能仕様は docs/specs/ に記録する。
- 本文書は構造、責務、依存関係および設計上の制約を定義する。詳細なAPIやビルド手順は個別仕様で定める。
- アーキテクチャと個別仕様に矛盾がある場合は実装を開始せず、人間の判断を求める。
- アーキテクチャの変更には人間の明示的な承認を必要とする。
- 実験結果に基づいて設計を見直す。未検証の設計目標を実装済みの保証として扱わない。