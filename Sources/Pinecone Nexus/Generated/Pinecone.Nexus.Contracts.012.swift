public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeNexusContracts.API.Contexts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            var stats: PineconeNexusContracts.API.Contexts.Tasks.Stats { get }
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Tasks: HTTP.Interface {}
