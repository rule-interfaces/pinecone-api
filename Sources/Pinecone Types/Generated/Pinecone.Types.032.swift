public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var plan: String
        public var paymentStatus: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var supportTier: String

        public init(id: String, name: String, plan: String, paymentStatus: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, supportTier: String) {
            self.id = id
            self.name = name
            self.plan = plan
            self.paymentStatus = paymentStatus
            self.createdAt = createdAt
            self.supportTier = supportTier
        }
    }
}
