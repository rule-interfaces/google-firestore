import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListCollectionIdsResponse: Hashable, Sendable, JSON.Coded {
        @Named("collectionIds")
        public var collectionIds: [String]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(collectionIds: [String]? = nil, nextPageToken: String? = nil) {
            self.collectionIds = collectionIds
            self.nextPageToken = nextPageToken
        }
    }
}
