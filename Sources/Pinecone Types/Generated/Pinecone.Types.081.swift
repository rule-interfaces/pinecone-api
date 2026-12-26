public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexSchemaField: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var description: String?
        public var dimension: Int32?
        public var metric: String?
        public var filterable: Bool?
        public var fullTextSearch: Pinecone.ResponseFullTextSearchConfig?
        public var storeText: Bool?
        public var embed: Pinecone.ResponseEmbedConfig?
        public var mimeTypes: [String]?
        public var sparseEmbed: Pinecone.ResponseSparseEmbedConfig?
        public var model: String?
        public var writeParameters: JSON?
        public var readParameters: JSON?

        public init(
            type: String? = nil,
            description: String? = nil,
            dimension: Int32? = nil,
            metric: String? = nil,
            filterable: Bool? = nil,
            fullTextSearch: Pinecone.ResponseFullTextSearchConfig? = nil,
            storeText: Bool? = nil,
            embed: Pinecone.ResponseEmbedConfig? = nil,
            mimeTypes: [String]? = nil,
            sparseEmbed: Pinecone.ResponseSparseEmbedConfig? = nil,
            model: String? = nil,
            writeParameters: JSON? = nil,
            readParameters: JSON? = nil
        ) {
            self.type = type
            self.description = description
            self.dimension = dimension
            self.metric = metric
            self.filterable = filterable
            self.fullTextSearch = fullTextSearch
            self.storeText = storeText
            self.embed = embed
            self.mimeTypes = mimeTypes
            self.sparseEmbed = sparseEmbed
            self.model = model
            self.writeParameters = writeParameters
            self.readParameters = readParameters
        }
    }
}
