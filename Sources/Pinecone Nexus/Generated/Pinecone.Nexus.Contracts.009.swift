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
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            func list(slug: String) async throws(Pinecone.Nexus.Failure) -> [Pinecone.Nexus.ContextConnectorView]
            func replace(
                slug: String,
                connectorId: String,
                _ request: PineconeNexusContracts.API.Contexts.Connectors.Request.Replace
            ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ContextConnectorView
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Connectors: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Connectors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "connectors"
    }
}

extension PineconeNexusContracts.API.Contexts.Connectors.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/contexts"
        \.slug
        "connectors"
        \.connectorId
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Connectors.Request.Replace.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Connectors {
    public enum Request {}
}

extension PineconeNexusContracts.API.Contexts.Connectors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}
