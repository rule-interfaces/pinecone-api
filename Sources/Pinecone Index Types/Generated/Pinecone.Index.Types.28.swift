public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NamespaceAliasDescription: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var targetNamespace: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(name: String, targetNamespace: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.name = name
            self.targetNamespace = targetNamespace
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
