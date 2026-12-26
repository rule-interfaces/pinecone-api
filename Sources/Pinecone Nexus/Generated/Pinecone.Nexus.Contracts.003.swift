public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Project: Project.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ProjectWithWorkspaces
        }
    }
}

extension PineconeNexusContracts.API.Project: HTTP.Interface {}

extension PineconeNexusContracts.API.Project.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/project"
    }
}
