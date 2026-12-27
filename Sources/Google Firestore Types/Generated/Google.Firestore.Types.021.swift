import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchWriteResponse: Hashable, Sendable, JSON.Coded {
        public var status: [Google.Firestore.Status]?
        @Named("writeResults")
        public var writeResults: [Google.Firestore.WriteResult]?

        public init(status: [Google.Firestore.Status]? = nil, writeResults: [Google.Firestore.WriteResult]? = nil) {
            self.status = status
            self.writeResults = writeResults
        }
    }
}
