public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database {
    public struct CollectionGroups: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public var collectionGroups: Google.Firestore.Path.Project.Database.CollectionGroups { .init(contract: contract, projectId: projectId, databaseId: databaseId) }
}
