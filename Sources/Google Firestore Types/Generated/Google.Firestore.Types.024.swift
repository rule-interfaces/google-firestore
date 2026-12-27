public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StructuredPipeline: Hashable, Sendable, JSON.Coded {
        public var options: [String: Google.Firestore.Value]?
        public var pipeline: Google.Firestore.Pipeline?

        public init(options: [String: Google.Firestore.Value]? = nil, pipeline: Google.Firestore.Pipeline? = nil) {
            self.options = options
            self.pipeline = pipeline
        }
    }
}
