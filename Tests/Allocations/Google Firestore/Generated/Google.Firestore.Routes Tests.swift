#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Google_Firestore
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.List.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.List.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Create.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Create.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Get.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Get.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Update.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Update.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Delete.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Delete.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.List.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.List.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Create.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Create.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Get.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Get.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Delete.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Delete.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Get.route", expected: 5) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Get.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Update.route", expected: 5) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Update.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.List.route", expected: 5) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.List.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.List.route", expected: 5) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.List.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Create.route", expected: 5) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Create.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Get.route", expected: 5) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Get.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Delete.route", expected: 5) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Delete.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.BatchGet.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.BatchGet.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.BatchWrite.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.BatchWrite.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.BeginTransaction.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.BeginTransaction.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.Commit.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.Commit.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.ExecutePipeline.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.ExecutePipeline.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.ListProjectIdDatabaseIdCollectionIdQuery.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.ListProjectIdDatabaseIdCollectionIdQuery.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.Create.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.Create.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.Listen.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.Listen.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.Rollback.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.Rollback.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.Write.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.Write.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.Get.route", expected: 4) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.Get.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.Delete.route", expected: 6) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.Delete.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.ListProjectIdDatabaseIdCollectionIdDocumentPath.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.ListProjectIdDatabaseIdCollectionIdDocumentPath.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.ListCollectionIdsProjectIdDatabaseIdRequest.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.ListCollectionIdsProjectIdDatabaseIdRequest.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.ListCollectionIdsProjectIdDatabaseIdCollectionId.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.ListCollectionIdsProjectIdDatabaseIdCollectionId.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.PartitionQueryProjectIdDatabaseIdRequest.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.PartitionQueryProjectIdDatabaseIdRequest.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.PartitionQueryProjectIdDatabaseIdCollectionId.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.PartitionQueryProjectIdDatabaseIdCollectionId.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.RunAggregationQueryProjectIdDatabaseIdRequest.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.RunAggregationQueryProjectIdDatabaseIdRequest.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.RunAggregationQueryProjectIdDatabaseIdCollectionId.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.RunAggregationQueryProjectIdDatabaseIdCollectionId.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.RunQueryProjectIdDatabaseIdRequest.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.RunQueryProjectIdDatabaseIdRequest.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Documents.RunQueryProjectIdDatabaseIdCollectionId.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Documents.RunQueryProjectIdDatabaseIdCollectionId.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Operations.Cancel.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Operations.Cancel.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Operations.Get.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Operations.Get.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Operations.Delete.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Operations.Delete.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Operations.List.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Operations.List.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.UserCreds.List.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.List.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Create.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Create.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Get.route", expected: 4) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Get.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Delete.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Delete.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Disable.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Disable.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Enable.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.Enable.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.UserCreds.ResetPassword.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.UserCreds.ResetPassword.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.BulkDeleteDocuments.route", expected: 3) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.BulkDeleteDocuments.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Clone.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Clone.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.List.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.List.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Create.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Create.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Get.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Get.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Update.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Update.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Delete.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Delete.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.ExportDocuments.route", expected: 3) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.ExportDocuments.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.ImportDocuments.route", expected: 3) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.ImportDocuments.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Databases.Restore.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Databases.Restore.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Locations.Backups.Get.route", expected: 4) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Locations.Backups.Get.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Locations.Backups.Delete.route", expected: 4) {
                Benchmark.consume(GoogleFirestoreContracts.API.Projects.Locations.Backups.Delete.route)
            }
            Self.record("GoogleFirestoreContracts.API.Projects.Locations.Backups.List.route", expected: 4) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Locations.Backups.List.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Locations.Get.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Locations.Get.route) }
            Self.record("GoogleFirestoreContracts.API.Projects.Locations.List.route", expected: 3) { Benchmark.consume(GoogleFirestoreContracts.API.Projects.Locations.List.route) }
        }
    }
#endif
