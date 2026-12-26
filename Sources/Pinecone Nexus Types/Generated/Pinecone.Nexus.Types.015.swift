public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceFileManifest: Hashable, Sendable, JSON.Coded {
        public var files: [Pinecone.Nexus.SourceFileManifest.Files]
        public var total: Int64

        public init(files: [Pinecone.Nexus.SourceFileManifest.Files], total: Int64) {
            self.files = files
            self.total = total
        }
    }
}

extension Pinecone.Nexus.SourceFileManifest {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var size: Int64
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(path: String, size: Int64, lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.path = path
            self.size = size
            self.lastModified = lastModified
        }
    }
}
