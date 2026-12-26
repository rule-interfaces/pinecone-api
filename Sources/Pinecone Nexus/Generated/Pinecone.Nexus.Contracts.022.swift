public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeNexusContracts.API.Contexts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Source: Source.Interface, Sendable {
        public protocol Interface {
            var list: PineconeNexusContracts.API.Contexts.Source.List { get }
            var stats: PineconeNexusContracts.API.Contexts.Source.Stats { get }
            var manifest: PineconeNexusContracts.API.Contexts.Source.Manifest { get }
            var read: PineconeNexusContracts.API.Contexts.Source.Read { get }
            var delete: PineconeNexusContracts.API.Contexts.Source.Delete { get }
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Source: HTTP.Interface {}
