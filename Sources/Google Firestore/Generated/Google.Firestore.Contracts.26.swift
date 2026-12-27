public import Google_Firestore_Types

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
    public func get() async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule {
        try await self.contract.projects.databases.backupSchedules.get(projectId: self.projectId, databaseId: self.databaseId, backupScheduleId: self.backupScheduleId)
    }

    public func update(
        _ query: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.UpdateQuery,
        _ request: GoogleFirestoreContracts.API.Projects.Databases.BackupSchedules.Request.Update
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1BackupSchedule {
        try await self.contract.projects.databases.backupSchedules.update(projectId: self.projectId, databaseId: self.databaseId, backupScheduleId: self.backupScheduleId, query, request)
    }

    public func delete() async throws(Google.Firestore.Failure) {
        try await self.contract.projects.databases.backupSchedules.delete(projectId: self.projectId, databaseId: self.databaseId, backupScheduleId: self.backupScheduleId)
    }
}
