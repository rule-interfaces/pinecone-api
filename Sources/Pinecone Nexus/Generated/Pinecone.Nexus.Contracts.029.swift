public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Contexts: Contexts.Interface, Sendable {
        public protocol Interface {
            var connectors: PineconeNexusContracts.API.Contexts.Connectors { get }
            var manifest: PineconeNexusContracts.API.Contexts.Manifest { get }
            var tasks: PineconeNexusContracts.API.Contexts.Tasks { get }
            var curate: PineconeNexusContracts.API.Contexts.Curate { get }
            var `import`: PineconeNexusContracts.API.Contexts.Import { get }
            var source: PineconeNexusContracts.API.Contexts.Source { get }
            var sourceMetadata: PineconeNexusContracts.API.Contexts.SourceMetadata { get }
            var sourceMetadataFields: PineconeNexusContracts.API.Contexts.SourceMetadataFields { get }
            var knowledge: PineconeNexusContracts.API.Contexts.Knowledge { get }
            func list() async throws(Pinecone.Nexus.Failure) -> [Pinecone.Nexus.ContextResponse]
            func create(_ request: PineconeNexusContracts.API.Contexts.Request.Create) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextResponse
            func get(slug: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextResponse
            func replace(slug: String, _ request: PineconeNexusContracts.API.Contexts.Request.Replace) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextResponse
            func delete(slug: String) async throws(Pinecone.Nexus.Failure)
            func optimize(slug: String, _ request: PineconeNexusContracts.API.Contexts.Request.Optimize) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse
            func explore(slug: String, _ request: PineconeNexusContracts.API.Contexts.Request.Explore) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse
            func profile(slug: String, _ request: PineconeNexusContracts.API.Contexts.Request.Profile) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse
            func sourceMetadataSearch(
                slug: String,
                _ request: PineconeNexusContracts.API.Contexts.Request.SourceMetadataSearch
            ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceMetadataSearchResult
        }
    }
}

extension PineconeNexusContracts.API.Contexts: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
    }
}

extension PineconeNexusContracts.API.Contexts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Request.Create.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
    }
}

extension PineconeNexusContracts.API.Contexts.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/contexts"
        \.slug
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Request.Replace.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/contexts"
        \.slug
    }
}

extension PineconeNexusContracts.API.Contexts.Optimize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        \.slug
        "optimize"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Request.Optimize.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Explore: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        \.slug
        "explore"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Request.Explore.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Profile: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        \.slug
        "profile"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Request.Profile.self)
    }
}

extension PineconeNexusContracts.API.Contexts.SourceMetadataSearch: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        \.slug
        "source-metadata-search"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Request.SourceMetadataSearch.self)
    }
}

extension PineconeNexusContracts.API.Contexts {
    public enum Request {}
}

extension PineconeNexusContracts.API.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var name: String
        public var description: String?
        public var guide: String?
        public var manifest: PineconeNexusContracts.API.Contexts.Request.Create.Manifest?
        public var kind: String?
        public var pineconeApiKey: String?

        public init(
            slug: String,
            name: String,
            description: String? = nil,
            guide: String? = nil,
            manifest: PineconeNexusContracts.API.Contexts.Request.Create.Manifest? = nil,
            kind: String? = nil,
            pineconeApiKey: String? = nil
        ) {
            self.slug = slug
            self.name = name
            self.description = description
            self.guide = guide
            self.manifest = manifest
            self.kind = kind
            self.pineconeApiKey = pineconeApiKey
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var slug: String?
        public var name: String?
        public var description: String?
        public var guide: String?
        public var manifest: Pinecone.Nexus.Manifest?

        public init(slug: String? = nil, name: String? = nil, description: String? = nil, guide: String? = nil, manifest: Pinecone.Nexus.Manifest? = nil) {
            self.slug = slug
            self.name = name
            self.description = description
            self.guide = guide
            self.manifest = manifest
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Optimize: Hashable, Sendable, JSON.Coded {
        public var evalPassRateThreshold: Double?
        public var retrievalP90LatencyMs: Int64?
        public var optimizeTimeoutSeconds: Int64?
        public var maxIterations: Int64?
        public var maxToolTurns: Int64?
        public var models: [String]?
        public var candidateQueries: [Pinecone.Nexus.CandidateQuery]?
        public var pineconeApiKey: String?

        public init(
            evalPassRateThreshold: Double? = nil,
            retrievalP90LatencyMs: Int64? = nil,
            optimizeTimeoutSeconds: Int64? = nil,
            maxIterations: Int64? = nil,
            maxToolTurns: Int64? = nil,
            models: [String]? = nil,
            candidateQueries: [Pinecone.Nexus.CandidateQuery]? = nil,
            pineconeApiKey: String? = nil
        ) {
            self.evalPassRateThreshold = evalPassRateThreshold
            self.retrievalP90LatencyMs = retrievalP90LatencyMs
            self.optimizeTimeoutSeconds = optimizeTimeoutSeconds
            self.maxIterations = maxIterations
            self.maxToolTurns = maxToolTurns
            self.models = models
            self.candidateQueries = candidateQueries
            self.pineconeApiKey = pineconeApiKey
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Explore: Hashable, Sendable, JSON.Coded {
        public var guide: String?
        public var pineconeApiKey: String?

        public init(guide: String? = nil, pineconeApiKey: String? = nil) {
            self.guide = guide
            self.pineconeApiKey = pineconeApiKey
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public var manifest: PineconeNexusContracts.API.Contexts.Request.Profile.Manifest?
        public var pineconeApiKey: String?

        public init(manifest: PineconeNexusContracts.API.Contexts.Request.Profile.Manifest? = nil, pineconeApiKey: String? = nil) {
            self.manifest = manifest
            self.pineconeApiKey = pineconeApiKey
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourceMetadataSearch: Hashable, Sendable, JSON.Coded {
        public var filter: JSON?
        public var limit: Int64?
        public var paginationToken: String?
        public var includeMetadata: Bool?

        public init(filter: JSON? = nil, limit: Int64? = nil, paginationToken: String? = nil, includeMetadata: Bool? = nil) {
            self.filter = filter
            self.limit = limit
            self.paginationToken = paginationToken
            self.includeMetadata = includeMetadata
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Manifest: Hashable, Sendable, JSON.Coded {
        public var curate: Pinecone.Nexus.CurateManifest?
        public var optimize: Pinecone.Nexus.OptimizeManifest?
        public var search: Pinecone.Nexus.SearchManifest?

        public init(curate: Pinecone.Nexus.CurateManifest? = nil, optimize: Pinecone.Nexus.OptimizeManifest? = nil, search: Pinecone.Nexus.SearchManifest? = nil) {
            self.curate = curate
            self.optimize = optimize
            self.search = search
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Request.Profile {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Manifest: Hashable, Sendable, JSON.Coded {
        public var curate: Pinecone.Nexus.CurateManifest?
        public var optimize: Pinecone.Nexus.OptimizeManifest?
        public var search: Pinecone.Nexus.SearchManifest?

        public init(curate: Pinecone.Nexus.CurateManifest? = nil, optimize: Pinecone.Nexus.OptimizeManifest? = nil, search: Pinecone.Nexus.SearchManifest? = nil) {
            self.curate = curate
            self.optimize = optimize
            self.search = search
        }
    }
}
