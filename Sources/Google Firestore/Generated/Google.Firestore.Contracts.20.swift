public import Coder
public import Google_Firestore_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339
public import JSON

extension Google.Firestore.Path.Project.Database {
    public struct BackupSchedules: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public var backupSchedules: Google.Firestore.Path.Project.Database.BackupSchedules { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}

extension Google.Firestore.Path.Project.Database.BackupSchedules {
    public func list(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListBackupSchedulesResponse {
        try await self.contract.projects.databases.backupSchedules.list(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.ListQuery(fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dailyRecurrence: JSON? = nil,
        name: String? = nil,
        retention: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        weeklyRecurrence: Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule {
        try await self.contract.projects.databases.backupSchedules.create(
            projectId: self.projectId,
            databaseId: self.databaseId,
            GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.CreateQuery(fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Create(
                createTime: createTime,
                dailyRecurrence: dailyRecurrence,
                name: name,
                retention: retention,
                updateTime: updateTime,
                weeklyRecurrence: weeklyRecurrence
            )
        )
    }
}
