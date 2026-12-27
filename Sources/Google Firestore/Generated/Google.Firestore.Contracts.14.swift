public import Google_Firestore_Types

extension Google.Firestore {
    public struct Path: Sendable {
        package let contract: GoogleFirestoreContracts.API

        public init(_ api: GoogleFirestoreContracts.API) { contract = api }
    }
}
