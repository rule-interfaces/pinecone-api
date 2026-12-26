public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleBinding: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var principalType: String
        public var principalId: String
        public var resourceType: String
        public var resourceId: String
        public var role: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            principalType: String,
            principalId: String,
            resourceType: String,
            resourceId: String,
            role: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.principalType = principalType
            self.principalId = principalId
            self.resourceType = resourceType
            self.resourceId = resourceId
            self.role = role
            self.createdAt = createdAt
        }
    }
}
