import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ListIndexesResponse: Hashable, Sendable, JSON.Coded {
        public var indexes: [Google.Firestore.GoogleFirestoreAdminV1Index]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(indexes: [Google.Firestore.GoogleFirestoreAdminV1Index]? = nil, nextPageToken: String? = nil) {
            self.indexes = indexes
            self.nextPageToken = nextPageToken
        }
    }
}
