public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MediaField: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.MediaField.TypeValue
        public var embed: Pinecone.CreateMediaEmbedConfig
        public var description: String?
        public var mimeTypes: [String]?

        public init(embed: Pinecone.CreateMediaEmbedConfig, description: String? = nil, mimeTypes: [String]? = nil) {
            self.embed = embed
            self.description = description
            self.mimeTypes = mimeTypes
            self.type = .media
        }

        private init(type: Pinecone.MediaField.TypeValue, embed: Pinecone.CreateMediaEmbedConfig, description: String?, mimeTypes: [String]?) {
            self.type = type
            self.embed = embed
            self.description = description
            self.mimeTypes = mimeTypes
        }
    }
}

extension Pinecone.MediaField.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.MediaField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case media
    }
}
