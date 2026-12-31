public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Location {
    public struct Backup: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let locationId: String
        package let backupId: String
    }
}

extension Google.Firestore.Path.Project.Location {
    public func backup(_ backupId: String) -> Google.Firestore.Path.Project.Location.Backup { .init(contract: contract, projectId: projectId, locationId: locationId, backupId: backupId) }
}

extension Google.Firestore.Path.Project.Location.Backup {
    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1Backup {
        try await self.contract.projects.locations.backups.get(
            projectId: self.projectId,
            locationId: self.locationId,
            backupId: self.backupId,
            GoogleFirestoreContracts.API.Projects.Locations.Backups.Request.GetQuery(fields: fields)
        )
    }

    public func delete() async throws(Google.Firestore.Failure) {
        try await self.contract.projects.locations.backups.delete(projectId: self.projectId, locationId: self.locationId, backupId: self.backupId)
    }
}
