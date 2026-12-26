public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceManifestEntry: Hashable, Sendable, JSON.Coded {
        public var hash: String
        public var curatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var size: Int64
        public var mtime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(hash: String, curatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, size: Int64, mtime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.hash = hash
            self.curatedAt = curatedAt
            self.size = size
            self.mtime = mtime
        }
    }
}
