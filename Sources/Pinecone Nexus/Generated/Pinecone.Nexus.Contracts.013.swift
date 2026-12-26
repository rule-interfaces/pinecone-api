public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts.Curate {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeleteSources: DeleteSources.Interface, Sendable {
        public protocol Interface {
            func create(slug: String, _ request: PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Request.Create) async throws(Pinecone.Nexus.Failure)
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Curate.DeleteSources: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        \.slug
        "curate/delete-sources"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Request.Create.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Curate.DeleteSources {
    public enum Request {}
}

extension PineconeNexusContracts.API.Contexts.Curate.DeleteSources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sources: [String]

        public init(sources: [String]) {
            self.sources = sources
        }
    }
}
