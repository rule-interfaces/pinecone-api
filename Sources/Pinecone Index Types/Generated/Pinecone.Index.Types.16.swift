public import JSON

extension Pinecone.Index {
    public enum DocumentScoringMethod: Hashable, Sendable, JSON.Coded {
        indirect case denseVectorScoring(Pinecone.Index.DenseVectorScoring)
        indirect case sparseVectorScoring(Pinecone.Index.SparseVectorScoring)
        indirect case textScoring(Pinecone.Index.TextScoring)
        indirect case queryStringScoring(Pinecone.Index.QueryStringScoring)
        indirect case embedScoring(Pinecone.Index.EmbedScoring)
        indirect case sparseEmbedScoring(Pinecone.Index.SparseEmbedScoring)
        case other(JSON)
    }
}

extension Pinecone.Index.DocumentScoringMethod {
    public static var coder: Pinecone.Index.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("dense_vector") { return .denseVectorScoring(try Pinecone.Index.DenseVectorScoring.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sparse_vector") { return .sparseVectorScoring(try Pinecone.Index.SparseVectorScoring.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("text") { return .textScoring(try Pinecone.Index.TextScoring.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("query_string") { return .queryStringScoring(try Pinecone.Index.QueryStringScoring.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("embed") { return .embedScoring(try Pinecone.Index.EmbedScoring.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sparse_embed") { return .sparseEmbedScoring(try Pinecone.Index.SparseEmbedScoring.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .denseVectorScoring(let value): try Pinecone.Index.DenseVectorScoring.coder.json(value)
                case .sparseVectorScoring(let value): try Pinecone.Index.SparseVectorScoring.coder.json(value)
                case .textScoring(let value): try Pinecone.Index.TextScoring.coder.json(value)
                case .queryStringScoring(let value): try Pinecone.Index.QueryStringScoring.coder.json(value)
                case .embedScoring(let value): try Pinecone.Index.EmbedScoring.coder.json(value)
                case .sparseEmbedScoring(let value): try Pinecone.Index.SparseEmbedScoring.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
