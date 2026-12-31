public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    public enum StepCode: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case document(Pinecone.Nexus.StepCode.Document)
        case other(JSON)
    }
}

extension Pinecone.Nexus.StepCode {
    public static var coder: Pinecone.Nexus.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isObject { return .document(try Pinecone.Nexus.StepCode.Document.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .document(let value): try Pinecone.Nexus.StepCode.Document.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Pinecone.Nexus.StepCode {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Document: Hashable, Sendable, JSON.Coded {
        public var language: String?
        public var source: String?

        public init(language: String? = nil, source: String? = nil) {
            self.language = language
            self.source = source
        }
    }
}
