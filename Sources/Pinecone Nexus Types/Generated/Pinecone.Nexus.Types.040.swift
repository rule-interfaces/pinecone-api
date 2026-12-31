public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurateManifest: Hashable, Sendable, JSON.Coded {
        public var chunks: Pinecone.Nexus.ChunksConfig?
        public var artifacts: Pinecone.Nexus.ArtifactsConfig?

        public init(chunks: Pinecone.Nexus.ChunksConfig? = nil, artifacts: Pinecone.Nexus.ArtifactsConfig? = nil) {
            self.chunks = chunks
            self.artifacts = artifacts
        }
    }
}
