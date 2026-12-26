public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Types

extension PineconeContracts.API.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeContracts.API.Oauth.Token.Request.Create) async throws(Pinecone.Failure) -> Pinecone.TokenResponse
        }
    }
}

extension PineconeContracts.API.Oauth.Token: HTTP.Interface {}

extension PineconeContracts.API.Oauth.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "oauth/token"
        HTTP.Body.json(PineconeContracts.API.Oauth.Token.Request.Create.self)
        HTTP.Target.Origin("https://login.pinecone.io")
    }
}

extension PineconeContracts.API.Oauth.Token {
    public enum Request {}
}

extension PineconeContracts.API.Oauth.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public var grantType: String
        public var audience: String

        public init(clientId: String, clientSecret: String, grantType: String, audience: String) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.audience = audience
        }
    }
}
