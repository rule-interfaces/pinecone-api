public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SourceMetadataFields: SourceMetadataFields.Interface, Sendable {
        public protocol Interface {
            func get(slug: String) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.SourceMetadataFields
        }
    }
}

extension PineconeNexusContracts.API.Contexts.SourceMetadataFields: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.SourceMetadataFields.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/contexts"
        \.slug
        "source-metadata-fields"
    }
}
