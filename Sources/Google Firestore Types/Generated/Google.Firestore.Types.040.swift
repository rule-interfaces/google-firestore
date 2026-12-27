import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ListUserCredsResponse: Hashable, Sendable, JSON.Coded {
        @Named("userCreds")
        public var userCreds: [Google.Firestore.GoogleFirestoreAdminV1UserCreds]?

        public init(userCreds: [Google.Firestore.GoogleFirestoreAdminV1UserCreds]? = nil) {
            self.userCreds = userCreds
        }
    }
}
