public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Manifest {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.ManifestTemplateCatalog
        }
    }
}

extension PineconeNexusContracts.API.Manifest.Templates: HTTP.Interface {}

extension PineconeNexusContracts.API.Manifest.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/manifest/templates"
    }
}
