public import JSON

extension Pinecone.Assistant {
    public enum SnippetModel: Hashable, Sendable, JSON.Coded {
        indirect case textSnippetModel(Pinecone.Assistant.TextSnippetModel)
        indirect case multiModalSnippetModel(Pinecone.Assistant.MultiModalSnippetModel)
        case other(JSON)
    }
}

extension Pinecone.Assistant.SnippetModel {
    public static var coder: Pinecone.Assistant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .textSnippetModel(try Pinecone.Assistant.TextSnippetModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("multimodal") { return .multiModalSnippetModel(try Pinecone.Assistant.MultiModalSnippetModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .textSnippetModel(let value): try Pinecone.Assistant.TextSnippetModel.coder.json(value)
                case .multiModalSnippetModel(let value): try Pinecone.Assistant.MultiModalSnippetModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
