public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Count: Hashable, Sendable, JSON.Coded {
        @Named("upTo")
        public var upTo: Coder::Coder.Text<Int64>?

        public init(upTo: Coder::Coder.Text<Int64>? = nil) {
            self.upTo = upTo
        }
    }
}
