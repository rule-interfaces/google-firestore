public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ListDatabasesResponse: Hashable, Sendable, JSON.Coded {
        public var databases: [Google.Firestore.GoogleFirestoreAdminV1Database]?
        public var unreachable: [String]?

        public init(databases: [Google.Firestore.GoogleFirestoreAdminV1Database]? = nil, unreachable: [String]? = nil) {
            self.databases = databases
            self.unreachable = unreachable
        }
    }
}
