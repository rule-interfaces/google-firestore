import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1Index: Hashable, Sendable, JSON.Coded {
        @Named("apiScope")
        public var apiScope: Google.Firestore.GoogleFirestoreAdminV1Index.ApiScope?
        public var density: Google.Firestore.GoogleFirestoreAdminV1Index.Density?
        public var fields: [Google.Firestore.GoogleFirestoreAdminV1IndexField]?
        public var multikey: Bool?
        public var name: String?
        @Named("queryScope")
        public var queryScope: Google.Firestore.GoogleFirestoreAdminV1Index.QueryScope?
        @Named("searchIndexOptions")
        public var searchIndexOptions: Google.Firestore.GoogleFirestoreAdminV1SearchIndexOptions?
        @Named("shardCount")
        public var shardCount: Int32?
        public var state: Google.Firestore.GoogleFirestoreAdminV1Index.State?
        public var unique: Bool?

        public init(
            apiScope: Google.Firestore.GoogleFirestoreAdminV1Index.ApiScope? = nil,
            density: Google.Firestore.GoogleFirestoreAdminV1Index.Density? = nil,
            fields: [Google.Firestore.GoogleFirestoreAdminV1IndexField]? = nil,
            multikey: Bool? = nil,
            name: String? = nil,
            queryScope: Google.Firestore.GoogleFirestoreAdminV1Index.QueryScope? = nil,
            searchIndexOptions: Google.Firestore.GoogleFirestoreAdminV1SearchIndexOptions? = nil,
            shardCount: Int32? = nil,
            state: Google.Firestore.GoogleFirestoreAdminV1Index.State? = nil,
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

extension Google.Firestore.GoogleFirestoreAdminV1Index.ApiScope {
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

extension Google.Firestore.GoogleFirestoreAdminV1Index.Density {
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

extension Google.Firestore.GoogleFirestoreAdminV1Index.QueryScope {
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

extension Google.Firestore.GoogleFirestoreAdminV1Index.State {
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

extension Google.Firestore.GoogleFirestoreAdminV1Index {
    public enum ApiScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anyApi
        case datastoreModeApi
        case mongodbCompatibleApi
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Index {
    public enum Density: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case densityUnspecified
        case sparseAll
        case sparseAny
        case dense
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Index {
    public enum QueryScope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queryScopeUnspecified
        case collection
        case collectionGroup
        case collectionRecursive
        case other(String)
    }
}

extension Google.Firestore.GoogleFirestoreAdminV1Index {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case creating
        case ready
        case needsRepair
        case other(String)
    }
}
