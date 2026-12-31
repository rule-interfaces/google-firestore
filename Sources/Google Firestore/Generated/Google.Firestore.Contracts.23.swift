public import Coder
public import Google_Firestore_Types
public import IETF_RFC_3339
public import IETF_RFC_4648

extension Google.Firestore.Path.Project.Database {
    public struct Documents: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public var documents: Google.Firestore.Path.Project.Database.Documents { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}

extension Google.Firestore.Path.Project.Database.Documents {
    public func batchGet(
        fields: String? = nil,
        documents: [String]? = nil,
        mask: Google.Firestore.DocumentMask? = nil,
        newTransaction: Google.Firestore.TransactionOptions? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Google.Firestore.Failure) -> [Google.Firestore.BatchGetDocumentsResponse] {
        try await self.contract.projects.databases.documents.batchGet(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchGetQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchGet(
                documents: documents,
                mask: mask,
                newTransaction: newTransaction,
                readTime: readTime,
                requestOptions: requestOptions,
                transaction: transaction
            )
        )
    }

    public func batchWrite(
        fields: String? = nil,
        labels: [String: String]? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        writes: [Google.Firestore.Write]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.BatchWriteResponse {
        try await self.contract.projects.databases.documents.batchWrite(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchWriteQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BatchWrite(labels: labels, requestOptions: requestOptions, writes: writes)
        )
    }

    public func beginTransaction(
        fields: String? = nil,
        options: Google.Firestore.TransactionOptions? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.BeginTransactionResponse {
        try await self.contract.projects.databases.documents.beginTransaction(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BeginTransactionQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.BeginTransaction(options: options, requestOptions: requestOptions)
        )
    }

    public func commit(
        fields: String? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        transaction: IETF.RFC.`4648`.Base64.Bytes? = nil,
        writes: [Google.Firestore.Write]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.CommitResponse {
        try await self.contract.projects.databases.documents.commit(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.CommitQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Commit(requestOptions: requestOptions, transaction: transaction, writes: writes)
        )
    }

    public func executePipeline(
        fields: String? = nil,
        autoCommitTransaction: Bool? = nil,
        newTransaction: Google.Firestore.TransactionOptions? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        structuredPipeline: Google.Firestore.StructuredPipeline? = nil,
        transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Google.Firestore.Failure) -> [Google.Firestore.ExecutePipelineResponse] {
        try await self.contract.projects.databases.documents.executePipeline(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ExecutePipelineQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ExecutePipeline(
                autoCommitTransaction: autoCommitTransaction,
                newTransaction: newTransaction,
                readTime: readTime,
                requestOptions: requestOptions,
                structuredPipeline: structuredPipeline,
                transaction: transaction
            )
        )
    }

    public func listen(
        fields: String? = nil,
        addTarget: Google.Firestore.Target? = nil,
        labels: [String: String]? = nil,
        removeTarget: Int32? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListenResponse {
        try await self.contract.projects.databases.documents.listen(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListenQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Listen(addTarget: addTarget, labels: labels, removeTarget: removeTarget, requestOptions: requestOptions)
        )
    }

    public func rollback(transaction: IETF.RFC.`4648`.Base64.Bytes, requestOptions: Google.Firestore.RequestOptions? = nil) async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.documents.rollback(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Rollback(transaction: transaction, requestOptions: requestOptions)
        )
    }

    public func write(
        fields: String? = nil,
        labels: [String: String]? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        streamId: String? = nil,
        streamToken: IETF.RFC.`4648`.Base64.Bytes? = nil,
        writes: [Google.Firestore.Write]? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.WriteResponse {
        try await self.contract.projects.databases.documents.write(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.WriteQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.Write(labels: labels, requestOptions: requestOptions, streamId: streamId, streamToken: streamToken, writes: writes)
        )
    }

    public func listCollectionIds(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListCollectionIdsResponse {
        try await self.contract.projects.databases.documents.listCollectionIds(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdRequest(
                pageSize: pageSize,
                pageToken: pageToken,
                readTime: readTime,
                requestOptions: requestOptions
            )
        )
    }

    public func partitionQuery(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        partitionCount: Coder::Coder.Text<Int64>? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        structuredQuery: Google.Firestore.StructuredQuery? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.PartitionQueryResponse {
        try await self.contract.projects.databases.documents.partitionQuery(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdRequest(
                pageSize: pageSize,
                pageToken: pageToken,
                partitionCount: partitionCount,
                readTime: readTime,
                requestOptions: requestOptions,
                structuredQuery: structuredQuery
            )
        )
    }

    public func runAggregationQuery(
        explainOptions: Google.Firestore.ExplainOptions? = nil,
        newTransaction: Google.Firestore.TransactionOptions? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        structuredAggregationQuery: Google.Firestore.StructuredAggregationQuery? = nil,
        transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Google.Firestore.Failure) -> [Google.Firestore.RunAggregationQueryResponse] {
        try await self.contract.projects.databases.documents.runAggregationQuery(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdRequest(
                explainOptions: explainOptions,
                newTransaction: newTransaction,
                readTime: readTime,
                requestOptions: requestOptions,
                structuredAggregationQuery: structuredAggregationQuery,
                transaction: transaction
            )
        )
    }

    public func runQuery(
        explainOptions: Google.Firestore.ExplainOptions? = nil,
        newTransaction: Google.Firestore.TransactionOptions? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptions: Google.Firestore.RequestOptions? = nil,
        structuredQuery: Google.Firestore.StructuredQuery? = nil,
        transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Google.Firestore.Failure) -> [Google.Firestore.RunQueryResponse] {
        try await self.contract.projects.databases.documents.runQuery(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdRequest(
                explainOptions: explainOptions,
                newTransaction: newTransaction,
                readTime: readTime,
                requestOptions: requestOptions,
                structuredQuery: structuredQuery,
                transaction: transaction
            )
        )
    }
}
