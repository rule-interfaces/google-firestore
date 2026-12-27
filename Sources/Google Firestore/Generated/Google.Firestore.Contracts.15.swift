public import Google_Firestore_Types

extension Google.Firestore.Path {
    public struct Projects: Sendable {
        package let contract: GoogleFirestoreContracts.API
    }
}

extension Google.Firestore.Path {
    public var projects: Google.Firestore.Path.Projects { .init(contract: contract) }
}
