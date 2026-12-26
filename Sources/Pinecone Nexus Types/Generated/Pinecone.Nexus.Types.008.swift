public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextConnectorView: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var provider: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var accountLabel: String?

        public init(
            id: String,
            provider: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            accountLabel: String? = nil
        ) {
            self.id = id
            self.provider = provider
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.enabled = enabled
            self.accountLabel = accountLabel
        }
    }
}
