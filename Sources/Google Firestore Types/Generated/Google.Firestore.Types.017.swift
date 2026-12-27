import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionOptions: Hashable, Sendable, JSON.Coded {
        @Named("readOnly")
        public var readOnly: Google.Firestore.ReadOnly?
        @Named("readWrite")
        public var readWrite: Google.Firestore.ReadWrite?

        public init(readOnly: Google.Firestore.ReadOnly? = nil, readWrite: Google.Firestore.ReadWrite? = nil) {
            self.readOnly = readOnly
            self.readWrite = readWrite
        }
    }
}
