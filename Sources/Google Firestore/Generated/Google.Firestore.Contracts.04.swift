import Coder_Macros
public import Form
public import Form_Macros
public import Google_Firestore_Types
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
    public struct Indexes: Indexes.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                databaseId: String,
                collectionGroupId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.ListQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListIndexesResponse
            func create(
                projectId: String,
                databaseId: String,
                collectionGroupId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.CreateQuery,
                _ request: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleLongrunningOperation
            func get(
                projectId: String,
                databaseId: String,
                collectionGroupId: String,
                indexId: String,
                _ query: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.GetQuery
            ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Index
            func delete(projectId: String, databaseId: String, collectionGroupId: String, indexId: String) async throws(Google.Firestore.Failure)
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes: HTTP.Interface {}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "collectionGroups"
        \.collectionGroupId
        "indexes"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.ListQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "collectionGroups"
        \.collectionGroupId
        "indexes"
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.CreateQuery.self)
        HTTP.Body.json(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "collectionGroups"
        \.collectionGroupId
        "indexes"
        \.indexId
        HTTP.Query.form(GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.GetQuery.self)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "databases"
        \.databaseId
        "collectionGroups"
        \.collectionGroupId
        "indexes"
        \.indexId
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes {
    public enum Request {}
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request {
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

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("apiScope")
        public var apiScope: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.ApiScope?
        public var density: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.Density?
        public var fields: [Google.Firestore.GoogleFirestoreAdminV1IndexField]?
        public var multikey: Bool?
        public var name: String?
        @Named("queryScope")
        public var queryScope: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.QueryScope?
        @Named("searchIndexOptions")
        public var searchIndexOptions: Google.Firestore.GoogleFirestoreAdminV1SearchIndexOptions?
        @Named("shardCount")
        public var shardCount: Int32?
        public var state: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.State?
        public var unique: Bool?

        public init(
            apiScope: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.ApiScope? = nil,
            density: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.Density? = nil,
            fields: [Google.Firestore.GoogleFirestoreAdminV1IndexField]? = nil,
            multikey: Bool? = nil,
            name: String? = nil,
            queryScope: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.QueryScope? = nil,
            searchIndexOptions: Google.Firestore.GoogleFirestoreAdminV1SearchIndexOptions? = nil,
            shardCount: Int32? = nil,
            state: GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.State? = nil,
            unique: Bool? = nil
        ) {
            self.apiScope = apiScope
            self.density = density
            self.fields = fields
            self.multikey = multikey
            self.name = name
            self.queryScope = queryScope
            self.searchIndexOptions = searchIndexOptions
            self.shardCount = shardCount
            self.state = state
            self.unique = unique
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.ApiScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANY_API": .anyApi
            case "DATASTORE_MODE_API": .datastoreModeApi
            case "MONGODB_COMPATIBLE_API": .mongodbCompatibleApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anyApi: "ANY_API"
        case .datastoreModeApi: "DATASTORE_MODE_API"
        case .mongodbCompatibleApi: "MONGODB_COMPATIBLE_API"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.Density {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DENSITY_UNSPECIFIED": .densityUnspecified
            case "SPARSE_ALL": .sparseAll
            case "SPARSE_ANY": .sparseAny
            case "DENSE": .dense
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .densityUnspecified: "DENSITY_UNSPECIFIED"
        case .sparseAll: "SPARSE_ALL"
        case .sparseAny: "SPARSE_ANY"
        case .dense: "DENSE"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.QueryScope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "QUERY_SCOPE_UNSPECIFIED": .queryScopeUnspecified
            case "COLLECTION": .collection
            case "COLLECTION_GROUP": .collectionGroup
            case "COLLECTION_RECURSIVE": .collectionRecursive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queryScopeUnspecified: "QUERY_SCOPE_UNSPECIFIED"
        case .collection: "COLLECTION"
        case .collectionGroup: "COLLECTION_GROUP"
        case .collectionRecursive: "COLLECTION_RECURSIVE"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "CREATING": .creating
            case "READY": .ready
            case "NEEDS_REPAIR": .needsRepair
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .creating: "CREATING"
        case .ready: "READY"
        case .needsRepair: "NEEDS_REPAIR"
        case .other(let value): value
        }
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create {
    public enum ApiScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyApi
        case datastoreModeApi
        case mongodbCompatibleApi
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create {
    public enum Density: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case densityUnspecified
        case sparseAll
        case sparseAny
        case dense
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create {
    public enum QueryScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queryScopeUnspecified
        case collection
        case collectionGroup
        case collectionRecursive
        case other(String)
    }
}

extension GoogleFirestoreContracts.API.Projects.Databases.CollectionGroups.Indexes.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case ready
        case needsRepair
        case other(String)
    }
}
