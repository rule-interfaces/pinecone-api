public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupModel: Hashable, Sendable, JSON.Coded {
        public var backupId: String
        public var sourceIndexName: String
        public var sourceIndexId: String
        public var status: String
        public var cloud: String
        public var region: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sourceIndexDeletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var description: String?
        public var scheduledExecutionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var schema: Pinecone.IndexSchema?
        public var recordCount: Int64?
        public var namespaceCount: Int64?
        public var sizeBytes: Int64?
        public var tags: [String: String]?

        public init(
            backupId: String,
            sourceIndexName: String,
            sourceIndexId: String,
            status: String,
            cloud: String,
            region: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sourceIndexDeletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            description: String? = nil,
            scheduledExecutionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            schema: Pinecone.IndexSchema? = nil,
            recordCount: Int64? = nil,
            namespaceCount: Int64? = nil,
            sizeBytes: Int64? = nil,
            tags: [String: String]? = nil
        ) {
            self.backupId = backupId
            self.sourceIndexName = sourceIndexName
            self.sourceIndexId = sourceIndexId
            self.status = status
            self.cloud = cloud
            self.region = region
            self.createdAt = createdAt
            self.sourceIndexDeletedAt = sourceIndexDeletedAt
            self.name = name
            self.description = description
            self.scheduledExecutionAt = scheduledExecutionAt
            self.schema = schema
            self.recordCount = recordCount
            self.namespaceCount = namespaceCount
            self.sizeBytes = sizeBytes
            self.tags = tags
        }
    }
}
