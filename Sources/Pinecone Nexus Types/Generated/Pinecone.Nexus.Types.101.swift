public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurateManifestTuneOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var flipped: Bool
        public var versioned: Bool
        public var mode: String
        public var usage: Pinecone.Nexus.CurateUsage
        public var delta: Pinecone.Nexus.CurateManifestTuneOutput.Delta

        public init(status: String, flipped: Bool, versioned: Bool, mode: String, usage: Pinecone.Nexus.CurateUsage, delta: Pinecone.Nexus.CurateManifestTuneOutput.Delta) {
            self.status = status
            self.flipped = flipped
            self.versioned = versioned
            self.mode = mode
            self.usage = usage
            self.delta = delta
        }
    }
}

extension Pinecone.Nexus.CurateManifestTuneOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var artifactsReevaluated: Int64
        public var failed: Int64
        public var failedSources: [String]
        public var failedSourcesTruncated: Bool
        public var failedSourcesFile: String
        public var corpusArtifacts: Int64
        public var corpusEdges: Int64
        public var chunksCreated: Int64
        public var chunksUpdated: Int64
        public var artifactsCreated: Int64
        public var artifactsUpdated: Int64
        public var chunksScreened: Int64
        public var artifactsScreened: Int64
        public var imagesSkippedNoVision: Int64
        public var sourcesSkippedUnreadable: Int64
        public var artifactsErrored: Int64
        public var sourcesContentTruncated: Int64

        public init(
            artifactsReevaluated: Int64,
            failed: Int64,
            failedSources: [String],
            failedSourcesTruncated: Bool,
            failedSourcesFile: String,
            corpusArtifacts: Int64,
            corpusEdges: Int64,
            chunksCreated: Int64,
            chunksUpdated: Int64,
            artifactsCreated: Int64,
            artifactsUpdated: Int64,
            chunksScreened: Int64,
            artifactsScreened: Int64,
            imagesSkippedNoVision: Int64,
            sourcesSkippedUnreadable: Int64,
            artifactsErrored: Int64,
            sourcesContentTruncated: Int64
        ) {
            self.artifactsReevaluated = artifactsReevaluated
            self.failed = failed
            self.failedSources = failedSources
            self.failedSourcesTruncated = failedSourcesTruncated
            self.failedSourcesFile = failedSourcesFile
            self.corpusArtifacts = corpusArtifacts
            self.corpusEdges = corpusEdges
            self.chunksCreated = chunksCreated
            self.chunksUpdated = chunksUpdated
            self.artifactsCreated = artifactsCreated
            self.artifactsUpdated = artifactsUpdated
            self.chunksScreened = chunksScreened
            self.artifactsScreened = artifactsScreened
            self.imagesSkippedNoVision = imagesSkippedNoVision
            self.sourcesSkippedUnreadable = sourcesSkippedUnreadable
            self.artifactsErrored = artifactsErrored
            self.sourcesContentTruncated = sourcesContentTruncated
        }
    }
}
