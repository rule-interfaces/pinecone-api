public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Login: Login.Interface, Sendable {
        public protocol Interface {
            func create(_ request: PineconeNexusContracts.API.Auth.Login.Request.Create) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.LoginResult
        }
    }
}

extension PineconeNexusContracts.API.Auth.Login: HTTP.Interface {}

extension PineconeNexusContracts.API.Auth.Login.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/auth/login"
        HTTP.Body.json(PineconeNexusContracts.API.Auth.Login.Request.Create.self)
    }
}

extension PineconeNexusContracts.API.Auth.Login {
    public enum Request {}
}

extension PineconeNexusContracts.API.Auth.Login.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var apiKey: String?

        public init(apiKey: String? = nil) {
            self.apiKey = apiKey
        }
    }
}
