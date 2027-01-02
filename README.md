# google-firestore

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The whole Cloud Firestore API: databases, documents, queries, indexes and backups, as one typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-firestore", branch: "main")`
- `.product(name: "Google Firestore", package: "google-firestore")`
- `.product(name: "Google Firestore HTTP Client", package: "google-firestore")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Firestore Test Support", package: "google-firestore")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Google Firestore Generator" generate` writes the files in the `Generated` folders again, and `coverage` in its place lists what is missing.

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

## Interface

### Google_Firestore

- `Google.Firestore.API` (typealias)
- `Google.Firestore.Path` (struct)
- `Google.Firestore.Path.Project` (struct)
- `Google.Firestore.Path.Project.Database` (struct)
- `Google.Firestore.Path.Project.Database.BackupSchedule` (struct)
- `Google.Firestore.Path.Project.Database.BackupSchedules` (struct)
- `Google.Firestore.Path.Project.Database.ChangeStream` (struct)
- `Google.Firestore.Path.Project.Database.ChangeStreams` (struct)
- `Google.Firestore.Path.Project.Database.Collection` (struct)
- `Google.Firestore.Path.Project.Database.CollectionGroup` (struct)
- `Google.Firestore.Path.Project.Database.CollectionGroup.Field` (struct)
- `Google.Firestore.Path.Project.Database.CollectionGroup.Fields` (struct)
- `Google.Firestore.Path.Project.Database.CollectionGroup.Index` (struct)
- `Google.Firestore.Path.Project.Database.CollectionGroup.Indexes` (struct)
- `Google.Firestore.Path.Project.Database.CollectionGroups` (struct)
- `Google.Firestore.Path.Project.Database.Document` (struct)
- `Google.Firestore.Path.Project.Database.Documents` (struct)
- `Google.Firestore.Path.Project.Database.Operation` (struct)
- `Google.Firestore.Path.Project.Database.Operations` (struct)
- `Google.Firestore.Path.Project.Database.Subcollection` (struct)
- `Google.Firestore.Path.Project.Database.UserCred` (struct)
- `Google.Firestore.Path.Project.Database.UserCreds` (struct)
- `Google.Firestore.Path.Project.Databases` (struct)
- `Google.Firestore.Path.Project.Location` (struct)
- `Google.Firestore.Path.Project.Location.Backup` (struct)
- `Google.Firestore.Path.Project.Location.Backups` (struct)
- `Google.Firestore.Path.Project.Locations` (struct)
- `Google.Firestore.Path.Projects` (struct)
- `GoogleFirestoreContracts` (enum)
- `GoogleFirestoreContracts.API` (struct)
- `GoogleFirestoreContracts.API.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Create` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Update` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.UpdateQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.Create` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.CreateQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.DeleteQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.ListQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.Update` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.UpdateQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.ApiScope` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.Density` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.QueryScope` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.State` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.ListQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchGet` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchWrite` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BeginTransaction` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Commit` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Create` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.CreateQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.DeleteQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ExecutePipeline` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.GetQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdCollectionId` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdRequest` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListProjectIdDatabaseIdCollectionIdDocumentPathQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListProjectIdDatabaseIdCollectionIdQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Listen` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdCollectionId` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdRequest` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Rollback` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdCollectionId` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdRequest` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdCollectionId` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdRequest` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery2` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionIdQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Write` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.Operations` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Operations.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.Operations.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Operations.Request.ListQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.BulkDeleteDocuments` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Clone` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.AppEngineIntegrationMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.ConcurrencyMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DatabaseEdition` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.DeleteProtectionState` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.FirestoreDataAccessMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.MongodbCompatibleDataAccessMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.PointInTimeRecoveryEnablement` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.RealtimeUpdatesMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Create.TypeValue` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.CreateQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.DeleteQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.ExportDocuments` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.ImportDocuments` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.ListQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Restore` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.AppEngineIntegrationMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.ConcurrencyMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DatabaseEdition` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.DeleteProtectionState` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.FirestoreDataAccessMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.MongodbCompatibleDataAccessMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.PointInTimeRecoveryEnablement` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.RealtimeUpdatesMode` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.Update.TypeValue` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.Request.UpdateQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.UserCreds` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create` (struct)
- `GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.Create.State` (enum)
- `GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Request.CreateQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Locations` (struct)
- `GoogleFirestoreContracts.API.Projects.Locations.Backups` (struct)
- `GoogleFirestoreContracts.API.Projects.Locations.Backups.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Locations.Backups.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Locations.Backups.Request.ListQuery` (struct)
- `GoogleFirestoreContracts.API.Projects.Locations.Interface` (protocol)
- `GoogleFirestoreContracts.API.Projects.Locations.Request` (enum)
- `GoogleFirestoreContracts.API.Projects.Locations.Request.ListQuery` (struct)

### Google_Firestore_Test_Support

- `GoogleFirestoreContracts.API.Laws` (enum)

### Google_Firestore_Types

- `Google.Firestore` (enum)
- `Google.Firestore.Aggregation` (struct)
- `Google.Firestore.AggregationResult` (struct)
- `Google.Firestore.ArrayValue` (struct)
- `Google.Firestore.Avg` (struct)
- `Google.Firestore.BatchGetDocumentsResponse` (struct)
- `Google.Firestore.BatchWriteResponse` (struct)
- `Google.Firestore.BeginTransactionResponse` (struct)
- `Google.Firestore.BitSequence` (struct)
- `Google.Firestore.BloomFilter` (struct)
- `Google.Firestore.CollectionSelector` (struct)
- `Google.Firestore.CommitResponse` (struct)
- `Google.Firestore.CompositeFilter` (struct)
- `Google.Firestore.CompositeFilter.Op` (enum)
- `Google.Firestore.Count` (struct)
- `Google.Firestore.Cursor` (struct)
- `Google.Firestore.Document` (struct)
- `Google.Firestore.DocumentChange` (struct)
- `Google.Firestore.DocumentDelete` (struct)
- `Google.Firestore.DocumentMask` (struct)
- `Google.Firestore.DocumentRemove` (struct)
- `Google.Firestore.DocumentTransform` (struct)
- `Google.Firestore.DocumentsTarget` (struct)
- `Google.Firestore.ExecutePipelineResponse` (struct)
- `Google.Firestore.ExecutionStats` (struct)
- `Google.Firestore.ExistenceFilter` (struct)
- `Google.Firestore.ExplainMetrics` (struct)
- `Google.Firestore.ExplainOptions` (struct)
- `Google.Firestore.ExplainStats` (struct)
- `Google.Firestore.Failure` (enum)
- `Google.Firestore.Failure.Explanation` (struct)
- `Google.Firestore.Failure.Refusal` (struct)
- `Google.Firestore.Failure.Refusal.Body` (typealias)
- `Google.Firestore.Failure.Refusal.Buffer` (typealias)
- `Google.Firestore.Failure.Refusal.Failure` (typealias)
- `Google.Firestore.Failure.Refusal.Input` (typealias)
- `Google.Firestore.Failure.Refusal.Output` (typealias)
- `Google.Firestore.FieldFilter` (struct)
- `Google.Firestore.FieldFilter.Op` (enum)
- `Google.Firestore.FieldReference` (struct)
- `Google.Firestore.FieldTransform` (struct)
- `Google.Firestore.FieldTransform.SetToServerValue` (enum)
- `Google.Firestore.Filter` (struct)
- `Google.Firestore.FindNearest` (struct)
- `Google.Firestore.FindNearest.DistanceMeasure` (enum)
- `Google.Firestore.Function` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Backup` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Backup.State` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1BackupSchedule` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1BackupSource` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ChangeStream` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1CmekConfig` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1CollectionGroupScope` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1CustomerManagedEncryptionOptions` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Database` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Database.AppEngineIntegrationMode` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.ConcurrencyMode` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.DatabaseEdition` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.DeleteProtectionState` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.FirestoreDataAccessMode` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.MongodbCompatibleDataAccessMode` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.PointInTimeRecoveryEnablement` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.RealtimeUpdatesMode` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Database.TypeValue` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1EncryptionConfig` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Field` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Index` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Index.ApiScope` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Index.Density` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Index.QueryScope` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1Index.State` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1IndexConfig` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1IndexField` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1IndexField.ArrayConfig` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1IndexField.Order` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1ListBackupSchedulesResponse` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ListBackupsResponse` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ListChangeStreamsResponse` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ListDatabasesResponse` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ListFieldsResponse` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ListIndexesResponse` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ListUserCredsResponse` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1PitrSnapshot` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1ResourceIdentity` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1SearchConfig` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1SearchGeoSpec` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1SearchIndexOptions` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.IndexType` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec.MatchType` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1SearchTextSpec` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1SourceInfo` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1Stats` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1TtlConfig` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1TtlConfig.State` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1UserCreds` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1UserCreds.State` (enum)
- `Google.Firestore.GoogleFirestoreAdminV1VectorConfig` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence` (struct)
- `Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence.Day` (enum)
- `Google.Firestore.GoogleLongrunningListOperationsResponse` (struct)
- `Google.Firestore.GoogleLongrunningOperation` (struct)
- `Google.Firestore.LatLng` (struct)
- `Google.Firestore.ListCollectionIdsResponse` (struct)
- `Google.Firestore.ListDocumentsResponse` (struct)
- `Google.Firestore.ListLocationsResponse` (struct)
- `Google.Firestore.ListenResponse` (struct)
- `Google.Firestore.Location` (struct)
- `Google.Firestore.MapValue` (struct)
- `Google.Firestore.Order` (struct)
- `Google.Firestore.Order.Direction` (enum)
- `Google.Firestore.PartitionQueryResponse` (struct)
- `Google.Firestore.Pipeline` (struct)
- `Google.Firestore.PlanSummary` (struct)
- `Google.Firestore.Precondition` (struct)
- `Google.Firestore.Projection` (struct)
- `Google.Firestore.QueryTarget` (struct)
- `Google.Firestore.ReadOnly` (struct)
- `Google.Firestore.ReadWrite` (struct)
- `Google.Firestore.ReadWrite.ConcurrencyMode` (enum)
- `Google.Firestore.RequestOptions` (struct)
- `Google.Firestore.RunAggregationQueryResponse` (struct)
- `Google.Firestore.RunQueryResponse` (struct)
- `Google.Firestore.Stage` (struct)
- `Google.Firestore.Status` (struct)
- `Google.Firestore.StructuredAggregationQuery` (struct)
- `Google.Firestore.StructuredPipeline` (struct)
- `Google.Firestore.StructuredQuery` (struct)
- `Google.Firestore.Sum` (struct)
- `Google.Firestore.Target` (struct)
- `Google.Firestore.TargetChange` (struct)
- `Google.Firestore.TargetChange.TargetChangeType` (enum)
- `Google.Firestore.TransactionOptions` (struct)
- `Google.Firestore.UnaryFilter` (struct)
- `Google.Firestore.UnaryFilter.Op` (enum)
- `Google.Firestore.Value` (struct)
- `Google.Firestore.Write` (struct)
- `Google.Firestore.WriteResponse` (struct)
- `Google.Firestore.WriteResult` (struct)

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

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/firestore.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/firestore.v1.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Firestore Generator" generate` writes the files again, and `coverage` in its place lists what is missing.
