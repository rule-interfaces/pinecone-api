public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.User]
        public var pagination: Pinecone.UserList.Pagination?

        public init(data: [Pinecone.User], pagination: Pinecone.UserList.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension Pinecone.UserList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
