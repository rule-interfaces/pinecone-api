public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelCatalog: Hashable, Sendable, JSON.Coded {
        public var `default`: String
        public var models: [Pinecone.Nexus.ModelCatalog.Models]
        public var tiers: [String: String]
        public var phaseDefaults: [String: String]
        public var supportedCurateModels: [String]
        public var queryDefaults: Pinecone.Nexus.ModelCatalog.QueryDefaults

        public init(
            default: String,
            models: [Pinecone.Nexus.ModelCatalog.Models],
            tiers: [String: String],
            phaseDefaults: [String: String],
            supportedCurateModels: [String],
            queryDefaults: Pinecone.Nexus.ModelCatalog.QueryDefaults
        ) {
            self.`default` = `default`
            self.models = models
            self.tiers = tiers
            self.phaseDefaults = phaseDefaults
            self.supportedCurateModels = supportedCurateModels
            self.queryDefaults = queryDefaults
        }
    }
}

extension Pinecone.Nexus.ModelCatalog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Models: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String
        public var provider: String
        public var available: Bool

        public init(id: String, label: String, provider: String, available: Bool) {
            self.id = id
            self.label = label
            self.provider = provider
            self.available = available
        }
    }
}

extension Pinecone.Nexus.ModelCatalog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDefaults: Hashable, Sendable, JSON.Coded {
        public var maxSteps: [String: Int64]
        public var thinkingLevels: [String]
        public var thinkingLevel: String

        public init(maxSteps: [String: Int64], thinkingLevels: [String], thinkingLevel: String) {
            self.maxSteps = maxSteps
            self.thinkingLevels = thinkingLevels
            self.thinkingLevel = thinkingLevel
        }
    }
}
