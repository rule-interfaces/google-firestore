public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1SourceInfo: Hashable, Sendable, JSON.Coded {
        public var backup: Google.Firestore.GoogleFirestoreAdminV1BackupSource?
        public var operation: String?

        public init(backup: Google.Firestore.GoogleFirestoreAdminV1BackupSource? = nil, operation: String? = nil) {
            self.backup = backup
            self.operation = operation
        }
    }
}
