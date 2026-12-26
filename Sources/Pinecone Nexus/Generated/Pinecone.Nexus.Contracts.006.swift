public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            func create(provider: String, _ request: PineconeNexusContracts.API.Connectors.Keys.Request.Create) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorView
        }
    }
}

extension PineconeNexusContracts.API.Connectors.Keys: HTTP.Interface {}

extension PineconeNexusContracts.API.Connectors.Keys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/connectors/keys"
        \.provider
        HTTP.Body.json(PineconeNexusContracts.API.Connectors.Keys.Request.Create.self)
    }
}

extension PineconeNexusContracts.API.Connectors.Keys {
    public enum Request {}
}

extension PineconeNexusContracts.API.Connectors.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var apiKey: String
        public var accountLabel: String?

        public init(apiKey: String, accountLabel: String? = nil) {
            self.apiKey = apiKey
            self.accountLabel = accountLabel
        }
    }
}
