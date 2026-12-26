public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts.Knowledge {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            func get(slug: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.FileStats
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Knowledge.Stats: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Knowledge.Stats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "knowledge/stats"
    }
}
