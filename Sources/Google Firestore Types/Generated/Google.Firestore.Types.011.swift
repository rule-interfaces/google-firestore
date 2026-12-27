import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ListFieldsResponse: Hashable, Sendable, JSON.Coded {
        public var fields: [Google.Firestore.GoogleFirestoreAdminV1Field]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(fields: [Google.Firestore.GoogleFirestoreAdminV1Field]? = nil, nextPageToken: String? = nil) {
            self.fields = fields
            self.nextPageToken = nextPageToken
        }
    }
}
