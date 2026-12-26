public import Byte
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts.Knowledge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Read: Read.Interface, Sendable {
        public protocol Interface {
            func get(slug: String, path: String) async throws(Pinecone.Nexus.Failure) -> [Byte]
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Knowledge.Read: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Knowledge.Read.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "knowledge/read"
        \.path
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Octets, Pinecone.Nexus.Failure.Refusal> {
        .init(HTTP.Reply.Octets(), or: Pinecone.Nexus.Failure.refusal)
    }
}
