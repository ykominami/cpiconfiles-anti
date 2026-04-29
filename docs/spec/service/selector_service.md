# 外部仕様書: SelectorService クラス

## 1. 概要
`SelectorService` クラスは、`GlobalIconFileGroupTable` などを利用して、ユーザーが求める `IconFileGroup` を検索・抽出するアプリケーションサービスです。

## 2. 責務
- 検索条件に基づく `IconFileGroup` の一覧取得および件数表示ロジックの提供。
- 指定されたサイズ群をすべて含み、かつ過去にコピーされたことのない `IconFileGroup` の無作為抽出。

## 3. 依存関係
- `GlobalIconFileGroupTable`
- コピー履歴を管理するテーブル（CopyMappingTable相当）

## 4. メソッド
- `list_groups(criteria)`: 条件に合致するグループの一覧と件数を返す。
- `select_random_group(required_sizes)`: 
  - 要求サイズをすべて持つグループのうち、未コピーのものを抽出し、その中から1つをランダムに選ぶ。候補が0件の場合はエラー。

## 5. 関連する要件
- 要件 6: Icon_File_Group の一覧表示・選択
- 要件 7: Source_Icon_File_Group の無作為抽出
