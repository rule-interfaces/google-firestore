import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleLongrunningListOperationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var operations: [Google.Firestore.GoogleLongrunningOperation]?
        public var unreachable: [String]?

        public init(nextPageToken: String? = nil, operations: [Google.Firestore.GoogleLongrunningOperation]? = nil, unreachable: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.operations = operations
            self.unreachable = unreachable
        }
    }
}
