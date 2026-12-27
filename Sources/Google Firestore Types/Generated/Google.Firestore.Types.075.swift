public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var before: Bool?
        public var values: [Google.Firestore.Value]?

        public init(before: Bool? = nil, values: [Google.Firestore.Value]? = nil) {
            self.before = before
            self.values = values
        }
    }
}
