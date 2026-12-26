public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportModel: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var uri: String
        public var status: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("percentComplete")
        public var percentComplete: Double
        @Named("recordsImported")
        public var recordsImported: Int64
        @Named("finishedAt")
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: String?
        @Named("validationResult")
        public var validationResult: Pinecone.Index.ImportValidationResult?

        public init(
            id: String,
            uri: String,
            status: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            percentComplete: Double,
            recordsImported: Int64,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: String? = nil,
            validationResult: Pinecone.Index.ImportValidationResult? = nil
        ) {
            self.id = id
            self.uri = uri
            self.status = status
            self.createdAt = createdAt
            self.percentComplete = percentComplete
            self.recordsImported = recordsImported
            self.finishedAt = finishedAt
            self.error = error
            self.validationResult = validationResult
        }
    }
}
