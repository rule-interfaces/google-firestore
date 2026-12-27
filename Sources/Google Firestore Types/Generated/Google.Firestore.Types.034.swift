import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PartitionQueryResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var partitions: [Google.Firestore.Cursor]?

        public init(nextPageToken: String? = nil, partitions: [Google.Firestore.Cursor]? = nil) {
            self.nextPageToken = nextPageToken
            self.partitions = partitions
        }
    }
}
