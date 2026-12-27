public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pipeline: Hashable, Sendable, JSON.Coded {
        public var stages: [Google.Firestore.Stage]?

        public init(stages: [Google.Firestore.Stage]? = nil) {
            self.stages = stages
        }
    }
}
