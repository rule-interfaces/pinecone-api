public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestoreCompletedOutput: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var packFilename: String
        public var packSize: Int64
        public var targetContextId: String
        public var targetSlug: String
        public var sourcesStaged: Int64
        public var knowledgeStaged: Int64
        public var manifestSet: Bool
        public var corpusGroupsSet: Int64
        public var sampleQueries: [String]
        public var startedAt: String
        public var completedAt: String

        public init(
            state: String,
            packFilename: String,
            packSize: Int64,
            targetContextId: String,
            targetSlug: String,
            sourcesStaged: Int64,
            knowledgeStaged: Int64,
            manifestSet: Bool,
            corpusGroupsSet: Int64,
            sampleQueries: [String],
            startedAt: String,
            completedAt: String
        ) {
            self.state = state
            self.packFilename = packFilename
            self.packSize = packSize
            self.targetContextId = targetContextId
            self.targetSlug = targetSlug
            self.sourcesStaged = sourcesStaged
            self.knowledgeStaged = knowledgeStaged
            self.manifestSet = manifestSet
            self.corpusGroupsSet = corpusGroupsSet
            self.sampleQueries = sampleQueries
            self.startedAt = startedAt
            self.completedAt = completedAt
        }
    }
}
