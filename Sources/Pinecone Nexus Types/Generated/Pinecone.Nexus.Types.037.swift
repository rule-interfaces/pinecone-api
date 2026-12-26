public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    public enum TaskFileMetadata: Hashable, Sendable, JSON.Coded {
        indirect case archived(Pinecone.Nexus.TaskFileMetadata.Archived)
        indirect case live(Pinecone.Nexus.TaskFileMetadata.Live)
        case other(JSON)
    }
}

extension Pinecone.Nexus.TaskFileMetadata {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Pinecone.Nexus.has(json, ["kind", "size", "mode", "mtime"]) { return .live(try Pinecone.Nexus.TaskFileMetadata.Live.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["is_dir", "is_file", "size"]) { return .archived(try Pinecone.Nexus.TaskFileMetadata.Archived.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .archived(let value): try Pinecone.Nexus.TaskFileMetadata.Archived.coder.json(value)
                case .live(let value): try Pinecone.Nexus.TaskFileMetadata.Live.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Pinecone.Nexus.TaskFileMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Archived: Hashable, Sendable, JSON.Coded {
        public var isDir: Bool
        public var isFile: Bool
        public var size: Int64
        public var modified: Int64?

        public init(isDir: Bool, isFile: Bool, size: Int64, modified: Int64? = nil) {
            self.isDir = isDir
            self.isFile = isFile
            self.size = size
            self.modified = modified
        }
    }
}

extension Pinecone.Nexus.TaskFileMetadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Live: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var size: Int64
        public var mode: String
        public var mtime: String
        public var linkTarget: String?

        public init(kind: String, size: Int64, mode: String, mtime: String, linkTarget: String? = nil) {
            self.kind = kind
            self.size = size
            self.mode = mode
            self.mtime = mtime
            self.linkTarget = linkTarget
        }
    }
}
