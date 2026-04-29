# 外部仕様書: CopyMapping クラス

## 1. 概要
`CopyMapping` クラスは、コピー元の `IconFileGroup` とコピー先の `IconFileGroup` の間の対応関係（コピー履歴）を保持するドメインモデルです。

## 2. 責務
- コピー元とコピー先のグループIDのペアを記録する。
- グループが過去にコピー対象となったかどうかの判定に利用される。

## 3. プロパティ
- `source_group_id` (Integer): コピー元の `IconFileGroup` の識別子。
- `destination_group_id` (Integer): コピー先の `IconFileGroup` の識別子。

## 4. メソッド
- `initialize(source_group_id, destination_group_id)`: プロパティを初期化する。

## 5. 関連する要件
- 要件 7: Source_Icon_File_Group の無作為抽出
- 要件 8: アイコンファイルのコピー機能
