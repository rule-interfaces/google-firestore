public import Google_Firestore_Types

extension Google.Firestore.Path.Project.Database {
    public struct CollectionGroup: Sendable {
        package let contract: GoogleFirestoreContracts.API
        package let projectId: String
        package let databaseId: String
        package let collectionGroupId: String
    }
}

extension Google.Firestore.Path.Project.Database {
    public func collectionGroup(_ collectionGroupId: String) -> Google.Firestore.Path.Project.Database.CollectionGroup {
        .init(contract: contract, projectId: projectId, databaseId: databaseId, collectionGroupId: collectionGroupId)
    }
}
