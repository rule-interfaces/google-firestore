public import Coder
public import Google_Firestore_Types
public import IETF_RFC_3339
public import IETF_RFC_4648

extension Google.Firestore.Path.Project.Database {
    public struct Document: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let collectionId: String
        package let documentPath: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public func document(_ collectionId: String, _ documentPath: String) -> Google.Firestore.Path.Project.Database.Document {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, collectionId: collectionId, documentPath: documentPath)
    }
}

extension Google.Firestore.Path.Project.Database.Document {
    public func get(
        maskFieldPaths: [String]? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptionsRequestTags: [String]? = nil,
        transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.Document {
        try await self.contract.projects.databases.documents.get(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.GetQuery(
                maskFieldPaths: maskFieldPaths,
                readTime: readTime,
                requestOptionsRequestTags: requestOptionsRequestTags,
                transaction: transaction
            )
        )
    }

    public func update(
        currentDocumentExists: Bool? = nil,
        currentDocumentUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maskFieldPaths: [String]? = nil,
        requestOptionsRequestTags: [String]? = nil,
        updateMaskFieldPaths: [String]? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        fields: [String: Google.Firestore.Value]? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.Document {
        try await self.contract.projects.databases.documents.update(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery2(
                currentDocumentExists: currentDocumentExists,
                currentDocumentUpdateTime: currentDocumentUpdateTime,
                maskFieldPaths: maskFieldPaths,
                requestOptionsRequestTags: requestOptionsRequestTags,
                updateMaskFieldPaths: updateMaskFieldPaths
            ),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathQuery(
                createTime: createTime,
                fields: fields,
                name: name,
                updateTime: updateTime
            )
        )
    }

    public func delete(
        currentDocumentExists: Bool? = nil,
        currentDocumentUpdateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        requestOptionsRequestTags: [String]? = nil
    ) async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.documents.delete(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.DeleteQuery(
                currentDocumentExists: currentDocumentExists,
                currentDocumentUpdateTime: currentDocumentUpdateTime,
                requestOptionsRequestTags: requestOptionsRequestTags
            )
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
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListCollectionIdsProjectIdDatabaseIdCollectionId(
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
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.PartitionQueryProjectIdDatabaseIdCollectionId(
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
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunAggregationQueryProjectIdDatabaseIdCollectionId(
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
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.RunQueryProjectIdDatabaseIdCollectionId(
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
