public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversionJobModel: Hashable, Sendable, JSON.Coded {
        public var conversionJobId: String
        public var sourceIndexId: String
        public var targetIndexName: String
        public var targetIndexId: String
        public var status: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sourceIndexName: String?
        public var errorMode: Pinecone.ConversionErrorMode?
        public var percentComplete: Double?
        public var recordsConverted: Int64?
        public var recordsSkipped: Int64?
        public var error: String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            conversionJobId: String,
            sourceIndexId: String,
            targetIndexName: String,
            targetIndexId: String,
            status: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sourceIndexName: String? = nil,
            errorMode: Pinecone.ConversionErrorMode? = nil,
            percentComplete: Double? = nil,
            recordsConverted: Int64? = nil,
            recordsSkipped: Int64? = nil,
            error: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.conversionJobId = conversionJobId
            self.sourceIndexId = sourceIndexId
            self.targetIndexName = targetIndexName
            self.targetIndexId = targetIndexId
            self.status = status
            self.createdAt = createdAt
            self.sourceIndexName = sourceIndexName
            self.errorMode = errorMode
            self.percentComplete = percentComplete
            self.recordsConverted = recordsConverted
            self.recordsSkipped = recordsSkipped
            self.error = error
            self.completedAt = completedAt
        }
    }
}
