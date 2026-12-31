public import Google_Firestore_Types

extension Google.Firestore.Path.Project {
    public struct Location: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.Firestore.Path.Project {
    public func location(_ locationId: String) -> Google.Firestore.Path.Project.Location { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.Firestore.Path.Project.Location {
    public func get(fields: String? = nil) async throws(Google.Firestore.Failure) -> Google.Firestore.Location {
        try await self.contract.projects.locations.get(projectId: self.projectId, locationId: self.locationId, GoogleFirestoreContracts.API.Projects.Locations.Request.GetQuery(fields: fields))
    }
}
