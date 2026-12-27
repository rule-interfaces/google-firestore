import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1CollectionGroupScope: Hashable, Sendable, JSON.Coded {
        @Named("collectionGroupId")
        public var collectionGroupId: String?

        public init(collectionGroupId: String? = nil) {
            self.collectionGroupId = collectionGroupId
        }
    }
}
