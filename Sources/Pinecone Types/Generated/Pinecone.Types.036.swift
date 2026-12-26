public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InviteList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.Invite]
        public var pagination: Pinecone.InviteList.Pagination?

        public init(data: [Pinecone.Invite], pagination: Pinecone.InviteList.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension Pinecone.InviteList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
