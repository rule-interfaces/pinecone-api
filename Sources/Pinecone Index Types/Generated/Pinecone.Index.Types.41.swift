public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DenseVectorScoring: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.Index.DenseVectorScoring.TypeValue
        public var values: [Double]
        public var alias: String?
        public var fields: [String]?
        public var field: String?

        public init(values: [Double], alias: String? = nil, fields: [String]? = nil, field: String? = nil) {
            self.values = values
            self.alias = alias
            self.fields = fields
            self.field = field
            self.type = .denseVector
        }

        private init(type: Pinecone.Index.DenseVectorScoring.TypeValue, values: [Double], alias: String?, fields: [String]?, field: String?) {
            self.type = type
            self.values = values
            self.alias = alias
            self.fields = fields
            self.field = field
        }
    }
}

extension Pinecone.Index.DenseVectorScoring.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.Index.DenseVectorScoring {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case denseVector = "dense_vector"
    }
}
