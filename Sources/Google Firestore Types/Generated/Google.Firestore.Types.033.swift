import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Firestore {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StructuredQuery: Hashable, Sendable, JSON.Coded {
        @Named("endAt")
        public var endAt: Google.Firestore.Cursor?
        @Named("findNearest")
        public var findNearest: Google.Firestore.FindNearest?
        public var from: [Google.Firestore.CollectionSelector]?
        public var limit: Int32?
        public var offset: Int32?
        @Named("orderBy")
        public var orderBy: [Google.Firestore.Order]?
        public var select: Google.Firestore.Projection?
        @Named("startAt")
        public var startAt: Google.Firestore.Cursor?
        public var `where`: Google.Firestore.Filter?

        @inline(never)
        public init(
            endAt: Google.Firestore.Cursor? = nil,
            findNearest: Google.Firestore.FindNearest? = nil,
            from: [Google.Firestore.CollectionSelector]? = nil,
            limit: Int32? = nil,
            offset: Int32? = nil,
            orderBy: [Google.Firestore.Order]? = nil,
            select: Google.Firestore.Projection? = nil,
            startAt: Google.Firestore.Cursor? = nil,
            where: Google.Firestore.Filter? = nil
        ) {
            self.endAt = endAt
            self.findNearest = findNearest
            self.from = from
            self.limit = limit
            self.offset = offset
            self.orderBy = orderBy
            self.select = select
            self.startAt = startAt
            self.`where` = `where`
        }
    }
}
