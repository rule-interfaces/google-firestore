# Notice

`discovery.json` in this folder is a copy of `discoveries/firestore.v1.json` in
https://github.com/googleapis/discovery-artifact-manager, on its `master`
branch. The weekly update (`.github/workflows/update.yml`) copies it again, from
the address in `source.json`, so the history of the file says when its copy was
made. It is licensed under the Apache License 2.0, the text of which is in
`LICENSE`, unchanged from `LICENSE` there; the update stops when that text
changes.

The file was not changed by us. The vendor repository has no NOTICE file, so
none is copied here.

`openapi.json` in this folder is made from `discovery.json` by
[rule-codes/google-discovery](https://github.com/rule-codes/google-discovery).

`profile.json` corrects that description by the HTTP bindings of Google's own
`google/firestore/v1/firestore.proto` in https://github.com/googleapis/googleapis
at commit `53f74ec4ed5e9398c6cf5d46bf1ce9f604a59d13` (Apache License 2.0):

- the queries `runQuery`, `runAggregationQuery`, `partitionQuery` and
  `listCollectionIds` also stand at the root `documents`, and a new document can
  be created in a collection at the root (the additional bindings);
- `batchGet`, `runQuery`, `runAggregationQuery` and `executePipeline` answer with
  a list of replies (the methods are declared `returns (stream ...)`);
- the path of a document is `documents/{collectionId}/{documentPath}`, and the
  path of a collection within a document ends in `{subcollectionId}`.
