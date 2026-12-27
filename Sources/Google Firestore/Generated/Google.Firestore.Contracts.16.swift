public import Google_Firestore_Types

extension Google.Firestore.Path {
    public struct Project: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
    }
}

extension Google.Firestore.Path {
    public func project(_ projectId: String) -> Google.Firestore.Path.Project { .init(contract: contract, projectId: projectId) }
}
