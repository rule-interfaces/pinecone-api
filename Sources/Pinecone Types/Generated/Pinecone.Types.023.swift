public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversionJobList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.ConversionJobModel]
        public var incompatibleData: [Pinecone.IncompatibleConversionJob]
        public var pagination: Pinecone.ConversionJobList.Pagination?

        public init(data: [Pinecone.ConversionJobModel], incompatibleData: [Pinecone.IncompatibleConversionJob], pagination: Pinecone.ConversionJobList.Pagination? = nil) {
            self.data = data
            self.incompatibleData = incompatibleData
            self.pagination = pagination
        }
    }
}

extension Pinecone.ConversionJobList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String

        public init(next: String) {
            self.next = next
        }
    }
}
