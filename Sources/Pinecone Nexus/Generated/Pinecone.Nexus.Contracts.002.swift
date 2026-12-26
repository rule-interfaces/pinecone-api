public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var login: PineconeNexusContracts.API.Auth.Login { get }
            func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.IdentityResponse
        }
    }
}

extension PineconeNexusContracts.API.Auth: HTTP.Interface {}

extension PineconeNexusContracts.API.Auth.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/auth"
    }
}
