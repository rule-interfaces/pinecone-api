public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroomMetricsOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var budget: Int64
        public var batchesStaged: Int64
        public var batchesConsumed: Int64
        public var factsDistilled: Int64
        public var factsAdded: Int64
        public var factsMerged: Int64
        public var factsDroppedUntyped: Int64
        public var edgesAdded: Int64
        public var artifactsPruned: Int64
        public var artifactFilesWritten: Int64
        public var artifactFilesDeleted: Int64
        public var artifactCount: Int64
        public var artifactBytes: Int64
        public var durationMs: Int64

        public init(
            status: String,
            budget: Int64,
            batchesStaged: Int64,
            batchesConsumed: Int64,
            factsDistilled: Int64,
            factsAdded: Int64,
            factsMerged: Int64,
            factsDroppedUntyped: Int64,
            edgesAdded: Int64,
            artifactsPruned: Int64,
            artifactFilesWritten: Int64,
            artifactFilesDeleted: Int64,
            artifactCount: Int64,
            artifactBytes: Int64,
            durationMs: Int64
        ) {
            self.status = status
            self.budget = budget
            self.batchesStaged = batchesStaged
            self.batchesConsumed = batchesConsumed
            self.factsDistilled = factsDistilled
            self.factsAdded = factsAdded
            self.factsMerged = factsMerged
            self.factsDroppedUntyped = factsDroppedUntyped
            self.edgesAdded = edgesAdded
            self.artifactsPruned = artifactsPruned
            self.artifactFilesWritten = artifactFilesWritten
            self.artifactFilesDeleted = artifactFilesDeleted
            self.artifactCount = artifactCount
            self.artifactBytes = artifactBytes
            self.durationMs = durationMs
        }
    }
}
