public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ListBackupsResponse: Hashable, Sendable, JSON.Coded {
        public var backups: [Google.Firestore.GoogleFirestoreAdminV1Backup]?
        public var unreachable: [String]?

        public init(backups: [Google.Firestore.GoogleFirestoreAdminV1Backup]? = nil, unreachable: [String]? = nil) {
            self.backups = backups
            self.unreachable = unreachable
        }
    }
}
