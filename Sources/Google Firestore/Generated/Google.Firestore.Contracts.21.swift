public import Coder
public import Google_Firestore_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339
public import JSON

extension Google.Firestore.Path.Project.Database {
    public struct ChangeStreams: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public var changeStreams: Google.Firestore.Path.Project.Database.ChangeStreams { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}

extension Google.Firestore.Path.Project.Database.ChangeStreams {
    public func list(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListChangeStreamsResponse {
        try await self.contract.projects.databases.changeStreams.list(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.ListQuery(fields: fields)
        )
    }

    public func create(
        changeStreamId: String? = nil,
        fields: String? = nil,
        collectionGroupScope: Google.Firestore.GoogleFirestoreAdminV1CollectionGroupScope? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        databaseScope: JSON? = nil,
        etag: String? = nil,
        name: String? = nil,
        retentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ChangeStream {
        try await self.contract.projects.databases.changeStreams.create(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.CreateQuery(changeStreamId: changeStreamId, fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.Create(
                collectionGroupScope: collectionGroupScope,
                createTime: createTime,
                databaseScope: databaseScope,
                etag: etag,
                name: name,
                retentionPeriod: retentionPeriod,
                startTime: startTime,
                updateTime: updateTime
            )
        )
    }
}
