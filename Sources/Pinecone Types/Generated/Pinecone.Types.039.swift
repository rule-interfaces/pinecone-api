public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceAccountList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.ServiceAccount]
        public var pagination: Pinecone.ServiceAccountList.Pagination?

        public init(data: [Pinecone.ServiceAccount], pagination: Pinecone.ServiceAccountList.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension Pinecone.ServiceAccountList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
