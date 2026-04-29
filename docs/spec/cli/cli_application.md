# 外部仕様書: CliApplication クラス

## 1. 概要
`CliApplication` クラスは、システムのコマンドラインインターフェース（CLI）のエントリーポイントとなるクラスです。

## 2. 責務
- コマンドライン引数を解析し、適切なサブコマンドにルーティングする。
- 各サブコマンド（`scan`, `list`, `copy`など）に紐づくアプリケーションサービスを呼び出す。
- コマンドの実行結果やエラー内容を標準出力・標準エラー出力に表示する。
- 実行前にデータをロードし、実行後にデータをセーブする（永続化の連携）。

## 3. コマンド構成（サブコマンド）
- `scan <directory>`: `ScannerService` を呼び出してスキャンを実行する。
- `list [options]`: `SelectorService` を呼び出してグループの一覧を表示する。
- `random_copy <sizes> <destination>`: `SelectorService` で無作為抽出し、`CopierService` でコピーを実行する。
- `copy <group_id> <destination>`: 指定されたグループを `CopierService` でコピーする。

## 4. 依存関係
- `ScannerService`
- `SelectorService`
- `CopierService`
- `PersistenceService`

## 5. 関連する要件
- 要件定義書全体（CLIコマンドから各機能を呼び出せること）
