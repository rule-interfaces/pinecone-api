public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactType: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var kind: String?
        public var scope: String?
        public var icon: String?
        public var description: String?
        public var coverage: [String]?
        public var sections: [String]?
        public var minDocCount: Int64?
        public var format: String?
        public var columns: [Pinecone.Nexus.ArtifactType.Columns]?
        public var naturalKey: [String]?

        public init(
            name: String,
            kind: String? = nil,
            scope: String? = nil,
            icon: String? = nil,
            description: String? = nil,
            coverage: [String]? = nil,
            sections: [String]? = nil,
            minDocCount: Int64? = nil,
            format: String? = nil,
            columns: [Pinecone.Nexus.ArtifactType.Columns]? = nil,
            naturalKey: [String]? = nil
        ) {
            self.name = name
            self.kind = kind
            self.scope = scope
            self.icon = icon
            self.description = description
            self.coverage = coverage
            self.sections = sections
            self.minDocCount = minDocCount
            self.format = format
            self.columns = columns
            self.naturalKey = naturalKey
        }
    }
}

extension Pinecone.Nexus.ArtifactType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String?
        public var description: String?

        public init(name: String, type: String? = nil, description: String? = nil) {
            self.name = name
            self.type = type
            self.description = description
        }
    }
}
