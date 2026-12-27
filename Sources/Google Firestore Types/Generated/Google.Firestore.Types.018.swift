import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequestOptions: Hashable, Sendable, JSON.Coded {
        @Named("requestTags")
        public var requestTags: [String]?

        public init(requestTags: [String]? = nil) {
            self.requestTags = requestTags
        }
    }
}
