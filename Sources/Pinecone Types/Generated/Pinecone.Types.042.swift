public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleBindingList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.RoleBinding]
        public var pagination: Pinecone.RoleBindingList.Pagination?

        public init(data: [Pinecone.RoleBinding], pagination: Pinecone.RoleBindingList.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension Pinecone.RoleBindingList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
