public import JSON

extension Pinecone.Nexus {
    public enum QueryStream: Hashable, Sendable, JSON.Coded {
        indirect case any(Pinecone.Nexus.QueryEvent)
        indirect case query(Pinecone.Nexus.Query)
        case other(JSON)
    }
}

extension Pinecone.Nexus.QueryStream {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Pinecone.Nexus.has(json, ["id", "object", "session_id", "created", "status", "input", "output", "citations", "steps", "usage", "runtime_ms"]) {
                    return .query(try Pinecone.Nexus.Query.coder.parse(json: json))
                }
                if json.isObject { return .any(try Pinecone.Nexus.QueryEvent.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Pinecone.Nexus.QueryEvent.coder.json(value)
                case .query(let value): try Pinecone.Nexus.Query.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
