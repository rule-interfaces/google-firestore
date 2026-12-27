import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1SearchTextSpec: Hashable, Sendable, JSON.Coded {
        @Named("indexSpecs")
        public var indexSpecs: [Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec]?

        public init(indexSpecs: [Google.Firestore.GoogleFirestoreAdminV1SearchTextIndexSpec]? = nil) {
            self.indexSpecs = indexSpecs
        }
    }
}
