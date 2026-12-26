public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Curate: Curate.Interface, Sendable {
        public protocol Interface {
            var deleteSources: PineconeNexusContracts.API.Contexts.Curate.DeleteSources { get }
            func get(slug: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.CurationState
            func create(slug: String, _ request: PineconeNexusContracts.API.Contexts.Curate.Request.Create) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Curate: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Curate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "curate"
    }
}

extension PineconeNexusContracts.API.Contexts.Curate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        \.slug
        "curate"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Curate.Request.Create.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Curate {
    public enum Request {}
}

extension PineconeNexusContracts.API.Contexts.Curate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var force: Bool?
        public var batchSize: Int64?
        public var scope: String?
        public var trigger: String?
        public var model: String?
        public var pineconeApiKey: String?

        public init(force: Bool? = nil, batchSize: Int64? = nil, scope: String? = nil, trigger: String? = nil, model: String? = nil, pineconeApiKey: String? = nil) {
            self.force = force
            self.batchSize = batchSize
            self.scope = scope
            self.trigger = trigger
            self.model = model
            self.pineconeApiKey = pineconeApiKey
        }
    }
}
