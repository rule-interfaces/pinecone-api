public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMetadataSearchResult: Hashable, Sendable, JSON.Coded {
        public var sources: [Pinecone.Nexus.SourceMetadataSearchResult.Sources]
        public var pagination: Pinecone.Nexus.SourceMetadataSearchResult.Pagination
        public var totalMatched: Int64?

        public init(sources: [Pinecone.Nexus.SourceMetadataSearchResult.Sources], pagination: Pinecone.Nexus.SourceMetadataSearchResult.Pagination, totalMatched: Int64? = nil) {
            self.sources = sources
            self.pagination = pagination
            self.totalMatched = totalMatched
        }
    }
}

extension Pinecone.Nexus.SourceMetadataSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        public var path: String
        public var metadata: JSON?

        public init(path: String, metadata: JSON? = nil) {
            self.path = path
            self.metadata = metadata
        }
    }
}

extension Pinecone.Nexus.SourceMetadataSearchResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var next: String?

        public init(next: String? = nil) {
            self.next = next
        }
    }
}
