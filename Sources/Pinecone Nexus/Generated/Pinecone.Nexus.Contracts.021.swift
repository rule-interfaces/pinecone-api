public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts.Source {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func delete(slug: String, path: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.DeletedSourceFile
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Source.Delete: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Source.Delete.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/contexts"
        \.slug
        "source/delete"
        \.path
    }
}
