# 外部仕様書: CopierService クラス

## 1. 概要
`CopierService` クラスは、抽出された `IconFileGroup` を指定されたディレクトリにコピーするアプリケーションサービスです。

## 2. 責務
- `Source_Icon_File_Group` 内のすべてのアイコンファイルを `Destination_Directory` にコピーする。
- コピー先ディレクトリが存在しない場合は作成する。
- コピー完了後に SHA256 ハッシュ値を検証し、整合性を確認する。
- コピー結果を `CopyMapping` として記録する。

## 3. 依存関係
- ファイルシステム操作モジュール
- コピー履歴テーブル

## 4. メソッド
- `copy(source_group, destination_directory)`: 
  - `source_group` を `destination_directory` にコピーし、検証を行う。

## 5. 関連する要件
- 要件 8: アイコンファイルのコピー機能
