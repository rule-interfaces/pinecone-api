public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Citation: Hashable, Sendable, JSON.Coded {
        public var source: String?
        public var sectionPaths: [[String]]?
        public var pages: [Int64]?
        public var score: Double?
        public var grounding: String?
        public var kind: String?
        public var sourcePath: String?
        public var queryId: String?
        public var steps: [String]?
        public var artifactName: String?
        public var sources: [String]?

        public init(
            source: String? = nil,
            sectionPaths: [[String]]? = nil,
            pages: [Int64]? = nil,
            score: Double? = nil,
            grounding: String? = nil,
            kind: String? = nil,
            sourcePath: String? = nil,
            queryId: String? = nil,
            steps: [String]? = nil,
            artifactName: String? = nil,
            sources: [String]? = nil
        ) {
            self.source = source
            self.sectionPaths = sectionPaths
            self.pages = pages
            self.score = score
            self.grounding = grounding
            self.kind = kind
            self.sourcePath = sourcePath
            self.queryId = queryId
            self.steps = steps
            self.artifactName = artifactName
            self.sources = sources
        }
    }
}
