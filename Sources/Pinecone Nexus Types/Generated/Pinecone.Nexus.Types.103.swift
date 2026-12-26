public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExploreOutput: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var matches: [Pinecone.Nexus.TemplateMatch]
        public var none: Bool
        public var guide: String
        public var models: [String: String]
        public var usage: Pinecone.Nexus.ChatUsage
        public var unknownModels: [String]?

        public init(status: String, matches: [Pinecone.Nexus.TemplateMatch], none: Bool, guide: String, models: [String: String], usage: Pinecone.Nexus.ChatUsage, unknownModels: [String]? = nil) {
            self.status = status
            self.matches = matches
            self.none = none
            self.guide = guide
            self.models = models
            self.usage = usage
            self.unknownModels = unknownModels
        }
    }
}
