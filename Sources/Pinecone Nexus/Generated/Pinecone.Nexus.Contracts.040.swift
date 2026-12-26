public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Tasks.Files {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(id: String, path: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.TaskFileMetadata
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Files.Metadata: HTTP.Interface {}

extension PineconeNexusContracts.API.Tasks.Files.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/tasks"
        \.id
        "files/metadata"
        \.path
    }
}
