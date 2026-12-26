public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StringField: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.StringField.TypeValue
        public var description: String?
        public var fullTextSearch: Pinecone.StringField.FullTextSearch?
        public var storeText: Bool?
        public var embed: Pinecone.CreateEmbedConfig?
        public var sparseEmbed: Pinecone.CreateSparseEmbedConfig?

        public init(
            description: String? = nil,
            fullTextSearch: Pinecone.StringField.FullTextSearch? = nil,
            storeText: Bool? = nil,
            embed: Pinecone.CreateEmbedConfig? = nil,
            sparseEmbed: Pinecone.CreateSparseEmbedConfig? = nil
        ) {
            self.description = description
            self.fullTextSearch = fullTextSearch
            self.storeText = storeText
            self.embed = embed
            self.sparseEmbed = sparseEmbed
            self.type = .string
        }

        private init(
            type: Pinecone.StringField.TypeValue,
            description: String?,
            fullTextSearch: Pinecone.StringField.FullTextSearch?,
            storeText: Bool?,
            embed: Pinecone.CreateEmbedConfig?,
            sparseEmbed: Pinecone.CreateSparseEmbedConfig?
        ) {
            self.type = type
            self.description = description
            self.fullTextSearch = fullTextSearch
            self.storeText = storeText
            self.embed = embed
            self.sparseEmbed = sparseEmbed
        }
    }
}

extension Pinecone.StringField.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.StringField.FullTextSearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ngram: Hashable, Sendable, JSON.Coded {
        public var minGram: Int64
        public var maxGram: Int64
        public var prefixOnly: Bool?

        public init(minGram: Int64, maxGram: Int64, prefixOnly: Bool? = nil) {
            self.minGram = minGram
            self.maxGram = maxGram
            self.prefixOnly = prefixOnly
        }
    }
}

extension Pinecone.StringField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case string
    }
}

extension Pinecone.StringField {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullTextSearch: Hashable, Sendable, JSON.Coded {
        public var language: String?
        public var stemming: Bool?
        public var stopWords: Bool?
        public var ngram: Pinecone.StringField.FullTextSearch.Ngram?

        public init(language: String? = nil, stemming: Bool? = nil, stopWords: Bool? = nil, ngram: Pinecone.StringField.FullTextSearch.Ngram? = nil) {
            self.language = language
            self.stemming = stemming
            self.stopWords = stopWords
            self.ngram = ngram
        }
    }
}
