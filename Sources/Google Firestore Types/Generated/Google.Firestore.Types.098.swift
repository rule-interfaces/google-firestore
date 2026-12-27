public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExecutionStats: Hashable, Sendable, JSON.Coded {
        @Named("debugStats")
        public var debugStats: [String: JSON]?
        @Named("executionDuration")
        public var executionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("readOperations")
        public var readOperations: Coder::Coder.Text<Int64>?
        @Named("resultsReturned")
        public var resultsReturned: Coder::Coder.Text<Int64>?

        public init(
            debugStats: [String: JSON]? = nil,
            executionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            readOperations: Coder::Coder.Text<Int64>? = nil,
            resultsReturned: Coder::Coder.Text<Int64>? = nil
        ) {
            self.debugStats = debugStats
            self.executionDuration = executionDuration
            self.readOperations = readOperations
            self.resultsReturned = resultsReturned
        }
    }
}
