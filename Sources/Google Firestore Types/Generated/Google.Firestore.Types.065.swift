public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Function: Hashable, Sendable, JSON.Coded {
        public var args: [Google.Firestore.Value]?
        public var name: String?
        public var options: [String: Google.Firestore.Value]?

        public init(args: [Google.Firestore.Value]? = nil, name: String? = nil, options: [String: Google.Firestore.Value]? = nil) {
            self.args = args
            self.name = name
            self.options = options
        }
    }
}
