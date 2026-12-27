public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplainStats: Hashable, Sendable, JSON.Coded {
        public var data: [String: JSON]?

        public init(data: [String: JSON]? = nil) {
            self.data = data
        }
    }
}
