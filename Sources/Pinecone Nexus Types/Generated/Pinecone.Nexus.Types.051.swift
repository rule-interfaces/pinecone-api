public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactsConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var artifactModel: String?
        public var artifactTypes: [Pinecone.Nexus.ArtifactType]?
        public var edgeTypes: [Pinecone.Nexus.EdgeType]?
        public var minDocCount: Int64?
        public var maxTokens: Int64?
        public var maxDocChars: Int64?
        public var extractionWindowChars: Int64?
        public var mentionMaxChars: Int64?
        public var maxMentionsPerArtifact: Int64?
        public var mentionContextChars: Int64?
        public var maxArtifactsPerType: Int64?

        public init(
            enabled: Bool? = nil,
            artifactModel: String? = nil,
            artifactTypes: [Pinecone.Nexus.ArtifactType]? = nil,
            edgeTypes: [Pinecone.Nexus.EdgeType]? = nil,
            minDocCount: Int64? = nil,
            maxTokens: Int64? = nil,
            maxDocChars: Int64? = nil,
            extractionWindowChars: Int64? = nil,
            mentionMaxChars: Int64? = nil,
            maxMentionsPerArtifact: Int64? = nil,
            mentionContextChars: Int64? = nil,
            maxArtifactsPerType: Int64? = nil
        ) {
            self.enabled = enabled
            self.artifactModel = artifactModel
            self.artifactTypes = artifactTypes
            self.edgeTypes = edgeTypes
            self.minDocCount = minDocCount
            self.maxTokens = maxTokens
            self.maxDocChars = maxDocChars
            self.extractionWindowChars = extractionWindowChars
            self.mentionMaxChars = mentionMaxChars
            self.maxMentionsPerArtifact = maxMentionsPerArtifact
            self.mentionContextChars = mentionContextChars
            self.maxArtifactsPerType = maxArtifactsPerType
        }
    }
}
