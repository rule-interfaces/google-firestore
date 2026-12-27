public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1BackupSource: Hashable, Sendable, JSON.Coded {
        public var backup: String?

        public init(backup: String? = nil) {
            self.backup = backup
        }
    }
}
