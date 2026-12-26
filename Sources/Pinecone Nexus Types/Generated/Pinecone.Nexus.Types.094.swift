public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackCompletedOutput: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var packFilename: String
        public var packSize: Int64
        public var sourcesFiles: Int64
        public var knowledgeFiles: Int64
        public var tracesIncluded: Bool
        public var tracesFiles: Int64
        public var corpusGroupsIncluded: Int64
        public var startedAt: String
        public var completedAt: String
        public var details: Pinecone.Nexus.PackDetails?

        public init(
            state: String,
            packFilename: String,
            packSize: Int64,
            sourcesFiles: Int64,
            knowledgeFiles: Int64,
            tracesIncluded: Bool,
            tracesFiles: Int64,
            corpusGroupsIncluded: Int64,
            startedAt: String,
            completedAt: String,
            details: Pinecone.Nexus.PackDetails? = nil
        ) {
            self.state = state
            self.packFilename = packFilename
            self.packSize = packSize
            self.sourcesFiles = sourcesFiles
            self.knowledgeFiles = knowledgeFiles
            self.tracesIncluded = tracesIncluded
            self.tracesFiles = tracesFiles
            self.corpusGroupsIncluded = corpusGroupsIncluded
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.details = details
        }
    }
}
