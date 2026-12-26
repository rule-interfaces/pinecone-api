public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Queries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Trace: Trace.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.Trace
        }
    }
}

extension PineconeNexusContracts.API.Queries.Trace: HTTP.Interface {}

extension PineconeNexusContracts.API.Queries.Trace.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/queries"
        \.id
        "trace"
    }
}
