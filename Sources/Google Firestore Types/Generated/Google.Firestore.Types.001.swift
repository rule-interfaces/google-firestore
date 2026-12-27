import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleFirestoreAdminV1ListBackupSchedulesResponse: Hashable, Sendable, JSON.Coded {
        @Named("backupSchedules")
        public var backupSchedules: [Google.Firestore.GoogleFirestoreAdminV1BackupSchedule]?

        public init(backupSchedules: [Google.Firestore.GoogleFirestoreAdminV1BackupSchedule]? = nil) {
            self.backupSchedules = backupSchedules
        }
    }
}
