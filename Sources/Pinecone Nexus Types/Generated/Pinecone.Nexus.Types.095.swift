public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreRunningOutput: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var packFilename: String?
        public var packSize: Int64?
        public var targetContextId: String?
        public var targetSlug: String?
        public var startedAt: String?
        public var stageProgress: Pinecone.Nexus.RestoreRunningOutput.StageProgress?
        public var sourcesCount: Int64?
        public var knowledgeCount: Int64?

        public init(
            state: String,
            packFilename: String? = nil,
            packSize: Int64? = nil,
            targetContextId: String? = nil,
            targetSlug: String? = nil,
            startedAt: String? = nil,
            stageProgress: Pinecone.Nexus.RestoreRunningOutput.StageProgress? = nil,
            sourcesCount: Int64? = nil,
            knowledgeCount: Int64? = nil
        ) {
            self.state = state
            self.packFilename = packFilename
            self.packSize = packSize
            self.targetContextId = targetContextId
            self.targetSlug = targetSlug
            self.startedAt = startedAt
            self.stageProgress = stageProgress
            self.sourcesCount = sourcesCount
            self.knowledgeCount = knowledgeCount
        }
    }
}

extension Pinecone.Nexus.RestoreRunningOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StageProgress: Hashable, Sendable, JSON.Coded {
        public var phase: String
        public var done: Int64
        public var total: Int64

        public init(phase: String, done: Int64, total: Int64) {
            self.phase = phase
            self.done = done
            self.total = total
        }
    }
}
