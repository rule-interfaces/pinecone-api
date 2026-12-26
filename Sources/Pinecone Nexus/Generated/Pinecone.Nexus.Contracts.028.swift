public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeNexusContracts.API.Contexts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Knowledge: Knowledge.Interface, Sendable {
        public protocol Interface {
            var list: PineconeNexusContracts.API.Contexts.Knowledge.List { get }
            var stats: PineconeNexusContracts.API.Contexts.Knowledge.Stats { get }
            var read: PineconeNexusContracts.API.Contexts.Knowledge.Read { get }
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Knowledge: HTTP.Interface {}
