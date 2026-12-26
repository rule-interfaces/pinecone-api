public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreJobList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.RestoreJobModel]
        public var incompatibleData: [Pinecone.IncompatibleRestoreJob]
        public var pagination: Pinecone.RestoreJobList.Pagination?

        public init(data: [Pinecone.RestoreJobModel], incompatibleData: [Pinecone.IncompatibleRestoreJob], pagination: Pinecone.RestoreJobList.Pagination? = nil) {
            self.data = data
            self.incompatibleData = incompatibleData
            self.pagination = pagination
        }
    }
}

extension Pinecone.RestoreJobList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String

        public init(next: String) {
            self.next = next
        }
    }
}
