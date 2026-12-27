public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aggregation: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var avg: Google.Firestore.Avg?
        public var count: Google.Firestore.Count?
        public var sum: Google.Firestore.Sum?

        public init(alias: String? = nil, avg: Google.Firestore.Avg? = nil, count: Google.Firestore.Count? = nil, sum: Google.Firestore.Sum? = nil) {
            self.alias = alias
            self.avg = avg
            self.count = count
            self.sum = sum
        }
    }
}
