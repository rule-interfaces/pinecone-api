public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantFileModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: String
        public var size: Int64?
        public var metadata: JSON?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: String?
        public var signedUrl: String?
        public var multimodal: Bool?

        public init(
            name: String,
            id: String,
            size: Int64? = nil,
            metadata: JSON? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: String? = nil,
            signedUrl: String? = nil,
            multimodal: Bool? = nil
        ) {
            self.name = name
            self.id = id
            self.size = size
            self.metadata = metadata
            self.createdOn = createdOn
            self.updatedOn = updatedOn
            self.status = status
            self.signedUrl = signedUrl
            self.multimodal = multimodal
        }
    }
}
