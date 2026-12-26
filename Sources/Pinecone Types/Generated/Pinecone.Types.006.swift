public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupScheduleResponse: Hashable, Sendable, JSON.Coded {
        public var scheduleId: String
        public var name: String
        public var indexId: String
        public var projectId: String
        public var scheduleType: String
        public var frequency: String
        public var retentionExpireAfterDays: Int32
        public var enabled: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var nextScheduledRun: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            scheduleId: String,
            name: String,
            indexId: String,
            projectId: String,
            scheduleType: String,
            frequency: String,
            retentionExpireAfterDays: Int32,
            enabled: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nextScheduledRun: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.scheduleId = scheduleId
            self.name = name
            self.indexId = indexId
            self.projectId = projectId
            self.scheduleType = scheduleType
            self.frequency = frequency
            self.retentionExpireAfterDays = retentionExpireAfterDays
            self.enabled = enabled
            self.createdAt = createdAt
            self.nextScheduledRun = nextScheduledRun
        }
    }
}
