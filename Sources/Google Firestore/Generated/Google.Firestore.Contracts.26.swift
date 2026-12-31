public import Coder
public import Google_Firestore_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339
public import JSON

extension Google.Firestore.Path.Project.Database {
    public struct BackupSchedule: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let backupScheduleId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public func backupSchedule(_ backupScheduleId: String) -> Google.Firestore.Path.Project.Database.BackupSchedule {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, backupScheduleId: backupScheduleId)
    }
}

extension Google.Firestore.Path.Project.Database.BackupSchedule {
    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule {
        try await self.contract.projects.databases.backupSchedules.get(
            projectId: self.projectId,
            databaseId: self.databaseId,
            backupScheduleId: self.backupScheduleId,
            GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dailyRecurrence: JSON? = nil,
        name: String? = nil,
        retention: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        weeklyRecurrence: Google.Firestore.GoogleFirestoreAdminV1WeeklyRecurrence? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule {
        try await self.contract.projects.databases.backupSchedules.update(
            projectId: self.projectId,
            databaseId: self.databaseId,
            backupScheduleId: self.backupScheduleId,
            GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Update(
                createTime: createTime,
                dailyRecurrence: dailyRecurrence,
                name: name,
                retention: retention,
                updateTime: updateTime,
                weeklyRecurrence: weeklyRecurrence
            )
        )
    }

    public func delete() async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.backupSchedules.delete(projectId: self.projectId, databaseId: self.databaseId, backupScheduleId: self.backupScheduleId)
    }
}
