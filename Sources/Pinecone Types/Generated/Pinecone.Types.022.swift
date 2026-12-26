public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreJobModel: Hashable, Sendable, JSON.Coded {
        public var restoreJobId: String
        public var backupId: String
        public var targetIndexName: String
        public var targetIndexId: String
        public var status: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var percentComplete: Int32?

        public init(
            restoreJobId: String,
            backupId: String,
            targetIndexName: String,
            targetIndexId: String,
            status: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            percentComplete: Int32? = nil
        ) {
            self.restoreJobId = restoreJobId
            self.backupId = backupId
            self.targetIndexName = targetIndexName
            self.targetIndexId = targetIndexId
            self.status = status
            self.createdAt = createdAt
            self.completedAt = completedAt
            self.percentComplete = percentComplete
        }
    }
}
