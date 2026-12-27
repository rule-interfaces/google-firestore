import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListDocumentsResponse: Hashable, Sendable, JSON.Coded {
        public var documents: [Google.Firestore.Document]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(documents: [Google.Firestore.Document]? = nil, nextPageToken: String? = nil) {
            self.documents = documents
            self.nextPageToken = nextPageToken
        }
    }
}
