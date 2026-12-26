public import JSON

extension Pinecone.Assistant {
    public enum MultiModalContentBlocksModel: Hashable, Sendable, JSON.Coded {
        indirect case multiModalContentTextBlockModel(Pinecone.Assistant.MultiModalContentTextBlockModel)
        indirect case multiModalContentImageBlockModel(Pinecone.Assistant.MultiModalContentImageBlockModel)
        case other(JSON)
    }
}

extension Pinecone.Assistant.MultiModalContentBlocksModel {
    public static var coder: Pinecone.Assistant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("text") { return .multiModalContentTextBlockModel(try Pinecone.Assistant.MultiModalContentTextBlockModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("image") { return .multiModalContentImageBlockModel(try Pinecone.Assistant.MultiModalContentImageBlockModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .multiModalContentTextBlockModel(let value): try Pinecone.Assistant.MultiModalContentTextBlockModel.coder.json(value)
                case .multiModalContentImageBlockModel(let value): try Pinecone.Assistant.MultiModalContentImageBlockModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
