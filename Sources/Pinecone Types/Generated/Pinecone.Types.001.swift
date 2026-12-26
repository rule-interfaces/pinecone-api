public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupList: Hashable, Sendable, JSON.Coded {
        public var incompatibleData: [Pinecone.IncompatibleBackup]
        public var data: [Pinecone.BackupModel]?
        public var pagination: Pinecone.BackupList.Pagination?

        public init(incompatibleData: [Pinecone.IncompatibleBackup], data: [Pinecone.BackupModel]? = nil, pagination: Pinecone.BackupList.Pagination? = nil) {
            self.incompatibleData = incompatibleData
            self.data = data
            self.pagination = pagination
        }
    }
}

extension Pinecone.BackupList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String

        public init(next: String) {
            self.next = next
        }
    }
}
