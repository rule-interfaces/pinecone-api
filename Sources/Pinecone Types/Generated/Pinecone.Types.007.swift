public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Pinecone.MetadataSchema.Fields]?

        public init(fields: [String: Pinecone.MetadataSchema.Fields]? = nil) {
            self.fields = fields
        }
    }
}

extension Pinecone.MetadataSchema.Fields.Filterable {
    public static var coder: Pinecone.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Pinecone.MetadataSchema.Fields {
    public enum Filterable: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Pinecone.MetadataSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public let filterable: Pinecone.MetadataSchema.Fields.Filterable

        public init() {
            self.filterable = .`true`
        }

        private init(filterable: Pinecone.MetadataSchema.Fields.Filterable) {
            self.filterable = filterable
        }
    }
}
