public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupScheduleHistoryList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.BackupScheduleHistoryItem]
        public var incompatibleData: [Pinecone.IncompatibleBackup]
        public var pagination: Pinecone.BackupScheduleHistoryList.Pagination?

        public init(data: [Pinecone.BackupScheduleHistoryItem], incompatibleData: [Pinecone.IncompatibleBackup], pagination: Pinecone.BackupScheduleHistoryList.Pagination? = nil) {
            self.data = data
            self.incompatibleData = incompatibleData
            self.pagination = pagination
        }
    }
}

extension Pinecone.BackupScheduleHistoryList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String

        public init(next: String) {
            self.next = next
        }
    }
}
