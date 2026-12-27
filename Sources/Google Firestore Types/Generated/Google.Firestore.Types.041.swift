public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ResourceIdentity: Hashable, Sendable, JSON.Coded {
        public var principal: String?

        public init(principal: String? = nil) {
            self.principal = principal
        }
    }
}
