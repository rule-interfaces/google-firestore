import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ListChangeStreamsResponse: Hashable, Sendable, JSON.Coded {
        @Named("changeStreams")
        public var changeStreams: [Google.Firestore.GoogleFirestoreAdminV1ChangeStream]?

        public init(changeStreams: [Google.Firestore.GoogleFirestoreAdminV1ChangeStream]? = nil) {
            self.changeStreams = changeStreams
        }
    }
}
