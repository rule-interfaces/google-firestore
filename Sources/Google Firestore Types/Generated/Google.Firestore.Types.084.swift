import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1CustomerManagedEncryptionOptions: Hashable, Sendable, JSON.Coded {
        @Named("kmsKeyName")
        public var kmsKeyName: String?

        public init(kmsKeyName: String? = nil) {
            self.kmsKeyName = kmsKeyName
        }
    }
}
