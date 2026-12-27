public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplainOptions: Hashable, Sendable, JSON.Coded {
        public var analyze: Bool?

        public init(analyze: Bool? = nil) {
            self.analyze = analyze
        }
    }
}
