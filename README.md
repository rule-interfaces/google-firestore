# google-firestore

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The whole Cloud Firestore API: databases, documents, queries, indexes and backups, as one typed interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-firestore", branch: "main")`
- `.product(name: "Google Firestore", package: "google-firestore")`
- `.product(name: "Google Firestore HTTP Client", package: "google-firestore")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Firestore Test Support", package: "google-firestore")`

## Products

- `Google Firestore` (library)
- `Google Firestore HTTP Client` (library)
- `Google Firestore Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `GoogleFirestoreContracts.API.Projects.Databases`

- `bulkDeleteDocuments(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}:bulkDeleteDocuments`
- `exportDocuments(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}:exportDocuments`
- `importDocuments(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}:importDocuments`
- `clone(projectId:_:)`: `POST /v1/projects/{projectId}/databases:clone`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/databases`
- `create(projectId:_:_:)`: `POST /v1/projects/{projectId}/databases`
- `get(projectId:databaseId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}`
- `update(projectId:databaseId:_:_:)`: `PATCH /v1/projects/{projectId}/databases/{databaseId}`
- `delete(projectId:databaseId:_:)`: `DELETE /v1/projects/{projectId}/databases/{databaseId}`
- `restore(projectId:_:)`: `POST /v1/projects/{projectId}/databases:restore`

### `GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules`

- `list(projectId:databaseId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/backupSchedules`
- `create(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/backupSchedules`
- `get(projectId:databaseId:backupScheduleId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/backupSchedules/{backupScheduleId}`
- `update(projectId:databaseId:backupScheduleId:_:_:)`: `PATCH /v1/projects/{projectId}/databases/{databaseId}/backupSchedules/{backupScheduleId}`
- `delete(projectId:databaseId:backupScheduleId:)`: `DELETE /v1/projects/{projectId}/databases/{databaseId}/backupSchedules/{backupScheduleId}`

### `GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams`

- `list(projectId:databaseId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/changeStreams`
- `create(projectId:databaseId:_:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/changeStreams`
- `get(projectId:databaseId:changeStreamId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/changeStreams/{changeStreamId}`
- `delete(projectId:databaseId:changeStreamId:_:)`: `DELETE /v1/projects/{projectId}/databases/{databaseId}/changeStreams/{changeStreamId}`

### `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields`

- `get(projectId:databaseId:collectionGroupId:fieldId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/collectionGroups/{collectionGroupId}/fields/{fieldId}`
- `update(projectId:databaseId:collectionGroupId:fieldId:_:_:)`: `PATCH /v1/projects/{projectId}/databases/{databaseId}/collectionGroups/{collectionGroupId}/fields/{fieldId}`
- `list(projectId:databaseId:collectionGroupId:_:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/collectionGroups/{collectionGroupId}/fields`

### `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes`

- `list(projectId:databaseId:collectionGroupId:_:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/collectionGroups/{collectionGroupId}/indexes`
- `create(projectId:databaseId:collectionGroupId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/collectionGroups/{collectionGroupId}/indexes`
- `get(projectId:databaseId:collectionGroupId:indexId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/collectionGroups/{collectionGroupId}/indexes/{indexId}`
- `delete(projectId:databaseId:collectionGroupId:indexId:)`: `DELETE /v1/projects/{projectId}/databases/{databaseId}/collectionGroups/{collectionGroupId}/indexes/{indexId}`

### `GoogleFirestoreContracts.API.Projects.Databases.Documents`

- `listCollectionIds(projectId:databaseId:collectionId:documentPath:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}:listCollectionIds`
- `partitionQuery(projectId:databaseId:collectionId:documentPath:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}:partitionQuery`
- `runAggregationQuery(projectId:databaseId:collectionId:documentPath:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}:runAggregationQuery`
- `runQuery(projectId:databaseId:collectionId:documentPath:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}:runQuery`
- `batchGet(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:batchGet`
- `batchWrite(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:batchWrite`
- `beginTransaction(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:beginTransaction`
- `commit(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:commit`
- `executePipeline(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:executePipeline`
- `list(projectId:databaseId:collectionId:_:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}`
- `create(projectId:databaseId:collectionId:_:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}`
- `listen(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:listen`
- `rollback(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:rollback`
- `write(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:write`
- `get(projectId:databaseId:collectionId:documentPath:_:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}`
- `update(projectId:databaseId:collectionId:documentPath:_:_:)`: `PATCH /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}`
- `delete(projectId:databaseId:collectionId:documentPath:_:)`: `DELETE /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}`
- `list(projectId:databaseId:collectionId:documentPath:subcollectionId:_:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}/{subcollectionId}`
- `update(projectId:databaseId:collectionId:documentPath:subcollectionId:_:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents/{collectionId}/{documentPath}/{subcollectionId}`
- `listCollectionIds(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:listCollectionIds`
- `partitionQuery(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:partitionQuery`
- `runAggregationQuery(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:runAggregationQuery`
- `runQuery(projectId:databaseId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/documents:runQuery`

### `GoogleFirestoreContracts.API.Projects.Databases.Operations`

- `cancel(projectId:databaseId:operationId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/operations/{operationId}:cancel`
- `get(projectId:databaseId:operationId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/operations/{operationId}`
- `delete(projectId:databaseId:operationId:)`: `DELETE /v1/projects/{projectId}/databases/{databaseId}/operations/{operationId}`
- `list(projectId:databaseId:_:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/operations`

### `GoogleFirestoreContracts.API.Projects.Databases.UserCreds`

- `disable(projectId:databaseId:userCredId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/userCreds/{userCredId}:disable`
- `enable(projectId:databaseId:userCredId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/userCreds/{userCredId}:enable`
- `resetPassword(projectId:databaseId:userCredId:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/userCreds/{userCredId}:resetPassword`
- `list(projectId:databaseId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/userCreds`
- `create(projectId:databaseId:_:_:)`: `POST /v1/projects/{projectId}/databases/{databaseId}/userCreds`
- `get(projectId:databaseId:userCredId:)`: `GET /v1/projects/{projectId}/databases/{databaseId}/userCreds/{userCredId}`
- `delete(projectId:databaseId:userCredId:)`: `DELETE /v1/projects/{projectId}/databases/{databaseId}/userCreds/{userCredId}`

### `GoogleFirestoreContracts.API.Projects.Locations`

- `get(projectId:locationId:)`: `GET /v1/projects/{projectId}/locations/{locationId}`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/locations`

### `GoogleFirestoreContracts.API.Projects.Locations.Backups`

- `get(projectId:locationId:backupId:)`: `GET /v1/projects/{projectId}/locations/{locationId}/backups/{backupId}`
- `delete(projectId:locationId:backupId:)`: `DELETE /v1/projects/{projectId}/locations/{locationId}/backups/{backupId}`
- `list(projectId:locationId:_:)`: `GET /v1/projects/{projectId}/locations/{locationId}/backups`

## Laws

- `Google.Firestore.API.Laws.reads(_:)`

## Left out

- `documents.listen` and `documents.write` are written as single requests. Google offers them as streams in both directions, which HTTP cannot carry.
- A server that reads requests cannot tell `subcollection(_:_:_:).list` from `document(_:_:).get`, or `subcollection(_:_:_:).create` from `document(_:_:)`, because a document path keeps its slashes. A client writes each request correctly.
- A `doubleValue` of `NaN` or `Infinity`, which Google writes as a string, is not read.
- A refusal of a call that answers with a list keeps its status, without Google's explanation where Google sends the error inside a list.
- Signing in: the client takes an access token. [google-identity](https://github.com/rule-interfaces/google-identity) gives one, for a user or for a service account.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/firestore.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/e2fb1c7f54bd474a0bb2d75216dae6caae7a3278/discoveries/firestore.v1.json) of googleapis/discovery-artifact-manager, revision 20260928, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Firestore Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
