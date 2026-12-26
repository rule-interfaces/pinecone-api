public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMetadataFields: Hashable, Sendable, JSON.Coded {
        public var fields: [Pinecone.Nexus.SourceMetadataFields.Fields]
        public var capped: Bool

        public init(fields: [Pinecone.Nexus.SourceMetadataFields.Fields], capped: Bool) {
            self.fields = fields
            self.capped = capped
        }
    }
}

extension Pinecone.Nexus.SourceMetadataFields {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var types: [String]
        public var documentCount: Int64
        public var origin: [String]

        public init(name: String, types: [String], documentCount: Int64, origin: [String]) {
            self.name = name
            self.types = types
            self.documentCount = documentCount
            self.origin = origin
        }
    }
}
