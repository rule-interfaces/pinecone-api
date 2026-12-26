public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetadataSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Pinecone.Index.MetadataSchema.Fields]?

        public init(fields: [String: Pinecone.Index.MetadataSchema.Fields]? = nil) {
            self.fields = fields
        }
    }
}

extension Pinecone.Index.MetadataSchema.Fields.Filterable {
    public static var coder: Pinecone.Index.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Pinecone.Index.MetadataSchema.Fields {
    public enum Filterable: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Pinecone.Index.MetadataSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public let filterable: Pinecone.Index.MetadataSchema.Fields.Filterable

        public init() {
            self.filterable = .`true`
        }

        private init(filterable: Pinecone.Index.MetadataSchema.Fields.Filterable) {
            self.filterable = filterable
        }
    }
}
