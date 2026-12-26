public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupScheduleList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.BackupScheduleResponse]
        public var incompatibleData: [Pinecone.IncompatibleBackupSchedule]
        public var pagination: Pinecone.BackupScheduleList.Pagination?

        public init(data: [Pinecone.BackupScheduleResponse], incompatibleData: [Pinecone.IncompatibleBackupSchedule], pagination: Pinecone.BackupScheduleList.Pagination? = nil) {
            self.data = data
            self.incompatibleData = incompatibleData
            self.pagination = pagination
        }
    }
}

extension Pinecone.BackupScheduleList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String

        public init(next: String) {
            self.next = next
        }
    }
}
