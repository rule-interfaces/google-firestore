import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1IndexConfig: Hashable, Sendable, JSON.Coded {
        @Named("ancestorField")
        public var ancestorField: String?
        public var indexes: [Google.Firestore.GoogleFirestoreAdminV1Index]?
        public var reverting: Bool?
        @Named("usesAncestorConfig")
        public var usesAncestorConfig: Bool?

        public init(ancestorField: String? = nil, indexes: [Google.Firestore.GoogleFirestoreAdminV1Index]? = nil, reverting: Bool? = nil, usesAncestorConfig: Bool? = nil) {
            self.ancestorField = ancestorField
            self.indexes = indexes
            self.reverting = reverting
            self.usesAncestorConfig = usesAncestorConfig
        }
    }
}
