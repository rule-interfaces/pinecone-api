public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaskList: Hashable, Sendable, JSON.Coded {
        public var items: [Pinecone.Nexus.TaskResponse]
        public var total: Int64
        public var limit: Int64
        public var offset: Int64
        public var page: Int64
        public var pages: Int64

        public init(items: [Pinecone.Nexus.TaskResponse], total: Int64, limit: Int64, offset: Int64, page: Int64, pages: Int64) {
            self.items = items
            self.total = total
            self.limit = limit
            self.offset = offset
            self.page = page
            self.pages = pages
        }
    }
}
