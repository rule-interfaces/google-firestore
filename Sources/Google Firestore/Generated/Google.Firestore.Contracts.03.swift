public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_Firestore_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fields: Fields.Interface, Sendable {
        public protocol Interface {
            func get(
                projectId: String,
                databaseId: String,
                collectionGroupId: String,
                fieldId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Field
            func update(
                projectId: String,
                databaseId: String,
                collectionGroupId: String,
                fieldId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.UpdateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.Update
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func list(
                projectId: String,
                databaseId: String,
                collectionGroupId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListFieldsResponse
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "collectionGroups"
        \.collectionGroupId
        "fields"
        \.fieldId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "collectionGroups"
        \.collectionGroupId
        "fields"
        \.fieldId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.Update.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "collectionGroups"
        \.collectionGroupId
        "fields"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("indexConfig")
        public var indexConfig: Google.Firestore.GoogleFirestoreAdminV1IndexConfig?
        public var name: String?
        @Named("ttlConfig")
        public var ttlConfig: Google.Firestore.GoogleFirestoreAdminV1TtlConfig?

        public init(indexConfig: Google.Firestore.GoogleFirestoreAdminV1IndexConfig? = nil, name: String? = nil, ttlConfig: Google.Firestore.GoogleFirestoreAdminV1TtlConfig? = nil) {
            self.indexConfig = indexConfig
            self.name = name
            self.ttlConfig = ttlConfig
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Fields.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
