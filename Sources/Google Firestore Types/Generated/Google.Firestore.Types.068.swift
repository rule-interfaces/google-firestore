public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentsTarget: Hashable, Sendable, JSON.Coded {
        public var documents: [String]?

        public init(documents: [String]? = nil) {
            self.documents = documents
        }
    }
}
