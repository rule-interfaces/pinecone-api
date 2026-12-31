public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CurateRunOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var flipped: Bool
        public var versioned: Bool
        public var mode: String
        public var scope: String
        public var imagesSkippedNoVision: Int64
        public var sourcesSkippedUnreadable: Int64
        public var usage: Pinecone.Nexus.CurateUsage
        public var sampleQueries: [String]
        public var delta: Pinecone.Nexus.CurateRunOutput.Delta

        public init(
            status: String,
            flipped: Bool,
            versioned: Bool,
            mode: String,
            scope: String,
            imagesSkippedNoVision: Int64,
            sourcesSkippedUnreadable: Int64,
            usage: Pinecone.Nexus.CurateUsage,
            sampleQueries: [String],
            delta: Pinecone.Nexus.CurateRunOutput.Delta
        ) {
            self.status = status
            self.flipped = flipped
            self.versioned = versioned
            self.mode = mode
            self.scope = scope
            self.imagesSkippedNoVision = imagesSkippedNoVision
            self.sourcesSkippedUnreadable = sourcesSkippedUnreadable
            self.usage = usage
            self.sampleQueries = sampleQueries
            self.delta = delta
        }
    }
}

extension Pinecone.Nexus.CurateRunOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delta: Hashable, Sendable, JSON.Coded {
        public var new: Int64
        public var changed: Int64
        public var deleted: Int64
        public var processed: Int64
        public var failed: Int64
        public var failedSources: [String]
        public var failedSourcesTruncated: Bool
        public var failedSourcesFile: String
        public var corpusArtifacts: Int64
        public var corpusEdges: Int64
        public var corpusArtifactsScreened: Int64
        public var screened: Int64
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
            new: Int64,
            changed: Int64,
            deleted: Int64,
            processed: Int64,
            failed: Int64,
            failedSources: [String],
            failedSourcesTruncated: Bool,
            failedSourcesFile: String,
            corpusArtifacts: Int64,
            corpusEdges: Int64,
            corpusArtifactsScreened: Int64,
            screened: Int64,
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
            self.new = new
            self.changed = changed
            self.deleted = deleted
            self.processed = processed
            self.failed = failed
            self.failedSources = failedSources
            self.failedSourcesTruncated = failedSourcesTruncated
            self.failedSourcesFile = failedSourcesFile
            self.corpusArtifacts = corpusArtifacts
            self.corpusEdges = corpusEdges
            self.corpusArtifactsScreened = corpusArtifactsScreened
            self.screened = screened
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
