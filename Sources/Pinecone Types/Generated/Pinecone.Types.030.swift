public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Project: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var maxPods: Int64
        public var forceEncryptionWithCmek: Bool
        public var organizationId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            maxPods: Int64,
            forceEncryptionWithCmek: Bool,
            organizationId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.maxPods = maxPods
            self.forceEncryptionWithCmek = forceEncryptionWithCmek
            self.organizationId = organizationId
            self.createdAt = createdAt
        }
    }
}
