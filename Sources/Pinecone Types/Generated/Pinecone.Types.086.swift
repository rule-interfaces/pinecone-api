public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SparseVectorField: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.SparseVectorField.TypeValue
        public var description: String?

        public init(description: String? = nil) {
            self.description = description
            self.type = .sparseVector
        }

        private init(type: Pinecone.SparseVectorField.TypeValue, description: String?) {
            self.type = type
            self.description = description
        }
    }
}

extension Pinecone.SparseVectorField.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.SparseVectorField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sparseVector = "sparse_vector"
    }
}
