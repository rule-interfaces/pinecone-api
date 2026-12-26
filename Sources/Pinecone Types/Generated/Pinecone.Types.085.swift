public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DenseVectorField: Hashable, Sendable, JSON.Coded {
        public let type: Pinecone.DenseVectorField.TypeValue
        public var dimension: Int32
        public var metric: String
        public var description: String?

        public init(dimension: Int32, metric: String, description: String? = nil) {
            self.dimension = dimension
            self.metric = metric
            self.description = description
            self.type = .denseVector
        }

        private init(type: Pinecone.DenseVectorField.TypeValue, dimension: Int32, metric: String, description: String?) {
            self.type = type
            self.dimension = dimension
            self.metric = metric
            self.description = description
        }
    }
}

extension Pinecone.DenseVectorField.TypeValue {
    public var description: String { rawValue }
}

extension Pinecone.DenseVectorField {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case denseVector = "dense_vector"
    }
}
