# 外部仕様書: IndividualSnapshot クラス

## 1. 概要
`IndividualSnapshot` クラスは、特定の時点における `ScanTargetDirectory` 配下の `IconFileGroup` 群の状態を保持するドメインモデルです。

## 2. 責務
- スキャン対象ディレクトリに対して実行されたスキャンの結果（スナップショット）を管理する。
- スナップショットの作成日時を保持する。
- スナップショットに含まれるすべての `IconFileGroup` を管理する。

## 3. プロパティ
- `scan_target_directory_id` (Integer): 対応するスキャン対象ディレクトリのID。
- `individual_snapshot_id` (Integer): このスナップショットの一意なID。
- `created_at` (Time): スナップショットの取得日時。
- `icon_file_groups` (Array<IconFileGroup>): 取得されたグループのリスト。

## 4. メソッド
- `initialize(scan_target_directory_id, individual_snapshot_id, created_at, icon_file_groups)`: プロパティを初期化する。

## 5. 関連する要件
- 要件 4: Individual_Snapshot 管理
