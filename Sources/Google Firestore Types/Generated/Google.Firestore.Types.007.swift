import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1Field: Hashable, Sendable, JSON.Coded {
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
