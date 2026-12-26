public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryStringScoring: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.Index.QueryStringScoring.TypeValue
        public var query: String
        public var alias: String?

        public init(query: String, alias: String? = nil) {
            self.query = query
            self.alias = alias
            self.type = .queryString
        }

        private init(type: Pinecone.Index.QueryStringScoring.TypeValue, query: String, alias: String?) {
            self.type = type
            self.query = query
            self.alias = alias
        }
    }
}

extension Pinecone.Index.QueryStringScoring.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.Index.QueryStringScoring {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queryString = "query_string"
    }
}
