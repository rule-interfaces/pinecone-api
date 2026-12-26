public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CostUsageExportList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.CostUsageExport]
        public var pagination: Pinecone.CostUsageExportList.Pagination?

        public init(data: [Pinecone.CostUsageExport], pagination: Pinecone.CostUsageExportList.Pagination? = nil) {
            self.data = data
            self.pagination = pagination
        }
    }
}

extension Pinecone.CostUsageExportList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
