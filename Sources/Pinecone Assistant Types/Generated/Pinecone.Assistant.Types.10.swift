public import JSON

extension Pinecone.Assistant {
    public enum StreamChatChunkModel: Hashable, Sendable, JSON.Coded {
        indirect case messageStartModel(Pinecone.Assistant.MessageStartModel)
        indirect case contentChunkModel(Pinecone.Assistant.ContentChunkModel)
        indirect case citationChunkModel(Pinecone.Assistant.CitationChunkModel)
        indirect case messageEndModel(Pinecone.Assistant.MessageEndModel)
        case other(JSON)
    }
}

extension Pinecone.Assistant.StreamChatChunkModel {
    public static var coder: Pinecone.Assistant.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("message_start") { return .messageStartModel(try Pinecone.Assistant.MessageStartModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("content_chunk") { return .contentChunkModel(try Pinecone.Assistant.ContentChunkModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("citation") { return .citationChunkModel(try Pinecone.Assistant.CitationChunkModel.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("message_end") { return .messageEndModel(try Pinecone.Assistant.MessageEndModel.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .messageStartModel(let value): try Pinecone.Assistant.MessageStartModel.coder.json(value)
                case .contentChunkModel(let value): try Pinecone.Assistant.ContentChunkModel.coder.json(value)
                case .citationChunkModel(let value): try Pinecone.Assistant.CitationChunkModel.coder.json(value)
                case .messageEndModel(let value): try Pinecone.Assistant.MessageEndModel.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
