public import Google_Firestore_Types

extension Google.Firestore.Path.Project {
    public struct Locations: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
    }
}

extension Google.Firestore.Path.Project {
    public var locations: Google.Firestore.Path.Project.Locations { .init(contract: contract, projectId: projectId) }
}

extension Google.Firestore.Path.Project.Locations {
    public func list(
        extraLocationTypes: [String]? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.Firestore.Failure) -> Google.Firestore.ListLocationsResponse {
        try await self.contract.projects.locations.list(
            projectId: self.projectId,
            GoogleFirestoreContracts.API.Projects.Locations.Request.ListQuery(extraLocationTypes: extraLocationTypes, filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
