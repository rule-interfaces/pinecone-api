public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorScoring: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.Index.SparseVectorScoring.TypeValue
        public var sparseValues: Pinecone.Index.SparseValues
        public var alias: String?
        public var fields: [String]?
        public var field: String?

        public init(sparseValues: Pinecone.Index.SparseValues, alias: String? = nil, fields: [String]? = nil, field: String? = nil) {
            self.sparseValues = sparseValues
            self.alias = alias
            self.fields = fields
            self.field = field
            self.type = .sparseVector
        }

        private init(type: Pinecone.Index.SparseVectorScoring.TypeValue, sparseValues: Pinecone.Index.SparseValues, alias: String?, fields: [String]?, field: String?) {
            self.type = type
            self.sparseValues = sparseValues
            self.alias = alias
            self.fields = fields
            self.field = field
        }
    }
}

extension Pinecone.Index.SparseVectorScoring.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.Index.SparseVectorScoring {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sparseVector = "sparse_vector"
    }
}
