public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Connectors.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Start: Start.Interface, Sendable {
        public protocol Interface {
            func get(provider: String, _ query: PineconeNexusContracts.API.Connectors.Oauth.Start.Request.GetQuery) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ConnectorOauthStart
        }
    }
}

extension PineconeNexusContracts.API.Connectors.Oauth.Start: HTTP.Interface {}

extension PineconeNexusContracts.API.Connectors.Oauth.Start.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/connectors/oauth"
        \.provider
        "start"
        HTTP.Query.form(PineconeNexusContracts.API.Connectors.Oauth.Start.Request.GetQuery.self)
    }
}

extension PineconeNexusContracts.API.Connectors.Oauth.Start {
    public enum Request {}
}

extension PineconeNexusContracts.API.Connectors.Oauth.Start.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var returnTo: String?

        public init(returnTo: String? = nil) {
            self.returnTo = returnTo
        }
    }
}
