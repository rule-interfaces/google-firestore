import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1CmekConfig: Hashable, Sendable, JSON.Coded {
        @Named("activeKeyVersion")
        public var activeKeyVersion: [String]?
        @Named("kmsKeyName")
        public var kmsKeyName: String?

        public init(activeKeyVersion: [String]? = nil, kmsKeyName: String? = nil) {
            self.activeKeyVersion = activeKeyVersion
            self.kmsKeyName = kmsKeyName
        }
    }
}
