public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Firestore_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleFirestoreContracts.API.Projects.Databases {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChangeStreams: ChangeStreams.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListChangeStreamsResponse
            func create(
                projectId: String,
                databaseId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.CreateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.Create
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ChangeStream
            func get(
                projectId: String,
                databaseId: String,
                changeStreamId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ChangeStream
            func delete(
                projectId: String,
                databaseId: String,
                changeStreamId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.DeleteQuery
            ) async throws(Google.Firestore.Failure)
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "changeStreams"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "changeStreams"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.CreateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.Create.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "changeStreams"
        \.changeStreamId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "changeStreams"
        \.changeStreamId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request.DeleteQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("changeStreamId")
        public var changeStreamId: String?
        public var fields: String?

        public init(changeStreamId: String? = nil, fields: String? = nil) {
            self.changeStreamId = changeStreamId
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("collectionGroupScope")
        public var collectionGroupScope: Google.Firestore.GoogleFirestoreAdminV1CollectionGroupScope?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("databaseScope")
        public var databaseScope: JSON?
        public var etag: String?
        public var name: String?
        @Named("retentionPeriod")
        public var retentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("startTime")
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            collectionGroupScope: Google.Firestore.GoogleFirestoreAdminV1CollectionGroupScope? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            databaseScope: JSON? = nil,
            etag: String? = nil,
            name: String? = nil,
            retentionPeriod: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.collectionGroupScope = collectionGroupScope
            self.createTime = createTime
            self.databaseScope = databaseScope
            self.etag = etag
            self.name = name
            self.retentionPeriod = retentionPeriod
            self.startTime = startTime
            self.updateTime = updateTime
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.ChangeStreams.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var etag: String?

        public init(etag: String? = nil) {
            self.etag = etag
        }
    }
}
