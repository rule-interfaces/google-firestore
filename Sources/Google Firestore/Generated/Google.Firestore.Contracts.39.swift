public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Location {
    public struct Backups: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.Firestore.Path.Project.Location {
    public var backups: Google.Firestore.Path.Project.Location.Backups { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.Firestore.Path.Project.Location.Backups {
    public func list(filter: String? = nil, fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.GoogleFirestoreAdminV1ListBackupsResponse {
        try await self.contract.projects.locations.backups.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleFirestoreContracts.API.Projects.Locations.Backups.Request.ListQuery(filter: filter, fields: fields)
        )
    }
}
