public import Coder
public import Google_Firestore_Types
public import IETF_RFC_3339
public import IETF_RFC_4648

extension Google.Firestore.Path.Project.Database {
    public struct Subcollection: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let collectionId: String
        package let documentPath: String
        package let subcollectionId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public func subcollection(_ collectionId: String, _ documentPath: String, _ subcollectionId: String) -> Google.Firestore.Path.Project.Database.Subcollection {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, collectionId: collectionId, documentPath: documentPath, subcollectionId: subcollectionId)
    }
}

extension Google.Firestore.Path.Project.Database.Subcollection {
    public func list(
        maskFieldPaths: [String]? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        readTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        recursive: Bool? = nil,
        requestOptionsRequestTags: [String]? = nil,
        showMissing: Bool? = nil,
        transaction: IETF.RFC.`4648`.Base64.Bytes? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListDocumentsResponse {
        try await self.contract.projects.databases.documents.list(
            projectId: self.projectId,
            databaseId: self.databaseId,
            collectionId: self.collectionId,
            documentPath: self.documentPath,
            subcollectionId: self.subcollectionId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.ListProjectIdDatabaseIdCollectionIdDocumentPathQuery(
                maskFieldPaths: maskFieldPaths,
                orderBy: orderBy,
                pageSize: pageSize,
                pageToken: pageToken,
                readTime: readTime,
                recursive: recursive,
                requestOptionsRequestTags: requestOptionsRequestTags,
                showMissing: showMissing,
                transaction: transaction
            )
        )
    }

    public func update(
        documentId: String? = nil,
        maskFieldPaths: [String]? = nil,
        requestOptionsRequestTags: [String]? = nil,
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
            subcollectionId: self.subcollectionId,
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionIdQuery(
                documentId: documentId,
                maskFieldPaths: maskFieldPaths,
                requestOptionsRequestTags: requestOptionsRequestTags
            ),
            GoogleFirestoreContracts.API.Projects.Databases.Documents.Request.UpdateProjectIdDatabaseIdCollectionIdDocumentPathSubcollectionId(
                createTime: createTime,
                fields: fields,
                name: name,
                updateTime: updateTime
            )
        )
    }
}
