public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceRemoved: Hashable, Sendable, JSON.Coded {
        public var removedVersion: Int64
        public var removedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(removedVersion: Int64, removedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.removedVersion = removedVersion
            self.removedAt = removedAt
        }
    }
}
