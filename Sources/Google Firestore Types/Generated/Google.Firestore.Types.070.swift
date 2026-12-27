import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DocumentChange: Hashable, Sendable, JSON.Coded {
        public var document: Google.Firestore.Document?
        @Named("removedTargetIds")
        public var removedTargetIds: [Int32]?
        @Named("targetIds")
        public var targetIds: [Int32]?

        public init(document: Google.Firestore.Document? = nil, removedTargetIds: [Int32]? = nil, targetIds: [Int32]? = nil) {
            self.document = document
            self.removedTargetIds = removedTargetIds
            self.targetIds = targetIds
        }
    }
}
