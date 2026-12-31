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
        public var stageProgress: Pinecone.Nexus.StageProgress?
        public var sourcesCount: Int64?
        public var knowledgeCount: Int64?

        public init(
            state: String,
            packFilename: String? = nil,
            packSize: Int64? = nil,
            targetContextId: String? = nil,
            targetSlug: String? = nil,
            startedAt: String? = nil,
            stageProgress: Pinecone.Nexus.StageProgress? = nil,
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
