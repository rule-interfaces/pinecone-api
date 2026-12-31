public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    public enum ImportInput: Hashable, Sendable, JSON.Coded {
        indirect case connectorImport(Pinecone.Nexus.ImportInput.ConnectorImport)
        indirect case publicRepoImport(Pinecone.Nexus.ImportInput.PublicRepoImport)
        indirect case archiveUpload(Pinecone.Nexus.ImportInput.ArchiveUpload)
        case other(JSON)
    }
}

extension Pinecone.Nexus.ImportInput {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Pinecone.Nexus.has(json, ["provider", "connector_id", "item_type", "files", "path"]) {
                    return .connectorImport(try Pinecone.Nexus.ImportInput.ConnectorImport.coder.parse(json: json))
                }
                if json.isObject && Pinecone.Nexus.has(json, ["provider", "url", "path"]) { return .publicRepoImport(try Pinecone.Nexus.ImportInput.PublicRepoImport.coder.parse(json: json)) }
                if json.isObject && Pinecone.Nexus.has(json, ["raw_archive_key", "path"]) { return .archiveUpload(try Pinecone.Nexus.ImportInput.ArchiveUpload.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .connectorImport(let value): try Pinecone.Nexus.ImportInput.ConnectorImport.coder.json(value)
                case .publicRepoImport(let value): try Pinecone.Nexus.ImportInput.PublicRepoImport.coder.json(value)
                case .archiveUpload(let value): try Pinecone.Nexus.ImportInput.ArchiveUpload.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Pinecone.Nexus.ImportInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectorImport: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var connectorId: String
        public var itemType: String
        public var files: [String]
        public var path: String
        public var folder: String?
        public var limits: Pinecone.Nexus.ImportLimits?

        public init(provider: String, connectorId: String, itemType: String, files: [String], path: String, folder: String? = nil, limits: Pinecone.Nexus.ImportLimits? = nil) {
            self.provider = provider
            self.connectorId = connectorId
            self.itemType = itemType
            self.files = files
            self.path = path
            self.folder = folder
            self.limits = limits
        }
    }
}

extension Pinecone.Nexus.ImportInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicRepoImport: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var url: String
        public var path: String
        public var limits: Pinecone.Nexus.ImportLimits?

        public init(provider: String, url: String, path: String, limits: Pinecone.Nexus.ImportLimits? = nil) {
            self.provider = provider
            self.url = url
            self.path = path
            self.limits = limits
        }
    }
}

extension Pinecone.Nexus.ImportInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveUpload: Hashable, Sendable, JSON.Coded {
        public var rawArchiveKey: String
        public var path: String
        public var limits: Pinecone.Nexus.ImportLimits?

        public init(rawArchiveKey: String, path: String, limits: Pinecone.Nexus.ImportLimits? = nil) {
            self.rawArchiveKey = rawArchiveKey
            self.path = path
            self.limits = limits
        }
    }
}
