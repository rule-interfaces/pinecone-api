public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AssistantModel: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: String
        public var instructions: String?
        public var metadata: JSON?
        public var host: String?
        public var region: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            status: String,
            instructions: String? = nil,
            metadata: JSON? = nil,
            host: String? = nil,
            region: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.status = status
            self.instructions = instructions
            self.metadata = metadata
            self.host = host
            self.region = region
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
