public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurationState: Hashable, Sendable, JSON.Coded {
        public var manifest: [String: Pinecone.Nexus.SourceManifestEntry]
        public var edges: [String: [String]]
        public var corpusGroups: [Pinecone.Nexus.CorpusGroup]
        public var liveVersion: Int64
        public var versionsStamped: Bool
        public var sourceRemoved: [String: Pinecone.Nexus.SourceRemoved]
        public var redispatchCount: Int64
        public var artifactReclaim: [Pinecone.Nexus.ArtifactReclaim]
        public var sourcePointers: [String: [Pinecone.Nexus.PointerEntry]]
        public var sourceGlossary: [String: [Pinecone.Nexus.GlossaryEntry]]

        public init(
            manifest: [String: Pinecone.Nexus.SourceManifestEntry],
            edges: [String: [String]],
            corpusGroups: [Pinecone.Nexus.CorpusGroup],
            liveVersion: Int64,
            versionsStamped: Bool,
            sourceRemoved: [String: Pinecone.Nexus.SourceRemoved],
            redispatchCount: Int64,
            artifactReclaim: [Pinecone.Nexus.ArtifactReclaim],
            sourcePointers: [String: [Pinecone.Nexus.PointerEntry]],
            sourceGlossary: [String: [Pinecone.Nexus.GlossaryEntry]]
        ) {
            self.manifest = manifest
            self.edges = edges
            self.corpusGroups = corpusGroups
            self.liveVersion = liveVersion
            self.versionsStamped = versionsStamped
            self.sourceRemoved = sourceRemoved
            self.redispatchCount = redispatchCount
            self.artifactReclaim = artifactReclaim
            self.sourcePointers = sourcePointers
            self.sourceGlossary = sourceGlossary
        }
    }
}
