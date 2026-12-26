public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupScheduleRetentionInput: Hashable, Sendable, JSON.Coded {
        public var expireAfterDays: Int32

        public init(expireAfterDays: Int32) {
            self.expireAfterDays = expireAfterDays
        }
    }
}
