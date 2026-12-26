public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BackupScheduleHistoryItem: Hashable, Sendable, JSON.Coded {
        public var backupId: String
        public var sourceIndexId: String
        public var sourceIndexName: String
        public var name: String
        public var status: String
        public var cloud: String
        public var region: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tags: [String: String]?
        public var description: String?
        public var schema: Pinecone.BackupScheduleHistoryItem.Schema?
        public var recordCount: Int64?
        public var namespaceCount: Int64?
        public var sizeBytes: Int64?
        public var scheduledExecutionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            backupId: String,
            sourceIndexId: String,
            sourceIndexName: String,
            name: String,
            status: String,
            cloud: String,
            region: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tags: [String: String]? = nil,
            description: String? = nil,
            schema: Pinecone.BackupScheduleHistoryItem.Schema? = nil,
            recordCount: Int64? = nil,
            namespaceCount: Int64? = nil,
            sizeBytes: Int64? = nil,
            scheduledExecutionAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.backupId = backupId
            self.sourceIndexId = sourceIndexId
            self.sourceIndexName = sourceIndexName
            self.name = name
            self.status = status
            self.cloud = cloud
            self.region = region
            self.createdAt = createdAt
            self.tags = tags
            self.description = description
            self.schema = schema
            self.recordCount = recordCount
            self.namespaceCount = namespaceCount
            self.sizeBytes = sizeBytes
            self.scheduledExecutionAt = scheduledExecutionAt
        }
    }
}

extension Pinecone.BackupScheduleHistoryItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Pinecone.IndexSchemaField]

        public init(fields: [String: Pinecone.IndexSchemaField]) {
            self.fields = fields
        }
    }
}
