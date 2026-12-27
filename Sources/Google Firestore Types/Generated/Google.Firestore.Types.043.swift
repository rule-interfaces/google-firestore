import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1EncryptionConfig: Hashable, Sendable, JSON.Coded {
        @Named("customerManagedEncryption")
        public var customerManagedEncryption: Google.Firestore.GoogleFirestoreAdminV1CustomerManagedEncryptionOptions?
        @Named("googleDefaultEncryption")
        public var googleDefaultEncryption: JSON?
        @Named("useSourceEncryption")
        public var useSourceEncryption: JSON?

        public init(customerManagedEncryption: Google.Firestore.GoogleFirestoreAdminV1CustomerManagedEncryptionOptions? = nil, googleDefaultEncryption: JSON? = nil, useSourceEncryption: JSON? = nil) {
            self.customerManagedEncryption = customerManagedEncryption
            self.googleDefaultEncryption = googleDefaultEncryption
            self.useSourceEncryption = useSourceEncryption
        }
    }
}
