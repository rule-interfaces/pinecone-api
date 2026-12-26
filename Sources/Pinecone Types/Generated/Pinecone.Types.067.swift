public import JSON

extension Pinecone {
    public enum CreateIndexSchemaField: Hashable, Sendable, JSON.Coded {
        indirect case denseVectorField(Pinecone.DenseVectorField)
        indirect case sparseVectorField(Pinecone.SparseVectorField)
        indirect case stringField(Pinecone.StringField)
        indirect case mediaField(Pinecone.MediaField)
        case other(JSON)
    }
}

extension Pinecone.CreateIndexSchemaField {
    public static var coder: Pinecone.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("dense_vector") { return .denseVectorField(try Pinecone.DenseVectorField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("media") { return .mediaField(try Pinecone.MediaField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sparse_vector") { return .sparseVectorField(try Pinecone.SparseVectorField.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("string") { return .stringField(try Pinecone.StringField.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .denseVectorField(let value): try Pinecone.DenseVectorField.coder.json(value)
                case .sparseVectorField(let value): try Pinecone.SparseVectorField.coder.json(value)
                case .stringField(let value): try Pinecone.StringField.coder.json(value)
                case .mediaField(let value): try Pinecone.MediaField.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
