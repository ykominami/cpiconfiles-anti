# 外部仕様書: GlobalIconFileGroupTable クラス

## 1. 概要
`GlobalIconFileGroupTable` クラスは、すべてのスキャン対象ディレクトリにおける最新の `IndividualSnapshot` を集約し、システム全体で利用可能な `IconFileGroup` へのアクセスを提供するドメインモデル（またはリポジトリ）です。

## 2. 責務
- 各スキャン対象ディレクトリの最新スナップショットを管理する。
- 最新のスナップショットに含まれるすべての `IconFileGroup` を一覧・検索する窓口となる。

## 3. プロパティ
- `latest_snapshots` (Hash<Integer, IndividualSnapshot>): スキャン対象ディレクトリIDをキーとした最新スナップショットのマップ。

## 4. メソッド
- `update_snapshot(snapshot)`: 新しいスナップショットで状態を更新する。
- `all_groups`: 管理下のすべての `IconFileGroup` を返す。
- `find_groups(criteria)`: 指定された条件に合致する `IconFileGroup` を検索する。

## 5. 関連する要件
- 要件 4: Individual_Snapshot 管理
- 要件 6: Icon_File_Group の一覧表示・選択
