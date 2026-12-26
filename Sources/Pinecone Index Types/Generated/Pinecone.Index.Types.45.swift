public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmbedScoring: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.Index.EmbedScoring.TypeValue
        public var query: JSON
        public var alias: String?
        public var fields: [String]?
        public var field: String?
        public var parameters: JSON?

        public init(query: JSON, alias: String? = nil, fields: [String]? = nil, field: String? = nil, parameters: JSON? = nil) {
            self.query = query
            self.alias = alias
            self.fields = fields
            self.field = field
            self.parameters = parameters
            self.type = .embed
        }

        private init(type: Pinecone.Index.EmbedScoring.TypeValue, query: JSON, alias: String?, fields: [String]?, field: String?, parameters: JSON?) {
            self.type = type
            self.query = query
            self.alias = alias
            self.fields = fields
            self.field = field
            self.parameters = parameters
        }
    }
}

extension Pinecone.Index.EmbedScoring.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.Index.EmbedScoring {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case embed
    }
}
