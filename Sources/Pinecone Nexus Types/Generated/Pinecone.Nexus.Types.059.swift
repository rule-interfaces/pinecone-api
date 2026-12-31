public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LiveFileListing: Hashable, Sendable, JSON.Coded {
        public var entries: [Pinecone.Nexus.LiveFileListing.Entries]
        public var total: Int64
        public var offset: Int64
        public var limit: Int64
        public var nextOffset: Int64?

        public init(entries: [Pinecone.Nexus.LiveFileListing.Entries], total: Int64, offset: Int64, limit: Int64, nextOffset: Int64? = nil) {
            self.entries = entries
            self.total = total
            self.offset = offset
            self.limit = limit
            self.nextOffset = nextOffset
        }
    }
}

extension Pinecone.Nexus.LiveFileListing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Entries: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var kind: String
        public var size: Int64
        public var mode: String
        public var mtime: String

        public init(name: String, kind: String, size: Int64, mode: String, mtime: String) {
            self.name = name
            self.kind = kind
            self.size = size
            self.mode = mode
            self.mtime = mtime
        }
    }
}
