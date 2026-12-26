public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseEmbedScoring: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.Index.SparseEmbedScoring.TypeValue
        public var query: String
        public var alias: String?
        public var fields: [String]?
        public var field: String?

        public init(query: String, alias: String? = nil, fields: [String]? = nil, field: String? = nil) {
            self.query = query
            self.alias = alias
            self.fields = fields
            self.field = field
            self.type = .sparseEmbed
        }

        private init(type: Pinecone.Index.SparseEmbedScoring.TypeValue, query: String, alias: String?, fields: [String]?, field: String?) {
            self.type = type
            self.query = query
            self.alias = alias
            self.fields = fields
            self.field = field
        }
    }
}

extension Pinecone.Index.SparseEmbedScoring.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.Index.SparseEmbedScoring {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sparseEmbed = "sparse_embed"
    }
}
