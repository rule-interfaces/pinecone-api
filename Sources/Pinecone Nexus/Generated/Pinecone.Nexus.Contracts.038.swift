public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeNexusContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Manifest: Manifest.Interface, Sendable {
        public protocol Interface {
            var templates: PineconeNexusContracts.API.Manifest.Templates { get }
        }
    }
}

extension PineconeNexusContracts.API.Manifest: HTTP.Interface {}
