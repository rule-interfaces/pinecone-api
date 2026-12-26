public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeNexusContracts.API.Tasks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            var read: PineconeNexusContracts.API.Tasks.Files.Read { get }
            var metadata: PineconeNexusContracts.API.Tasks.Files.Metadata { get }
            var list: PineconeNexusContracts.API.Tasks.Files.List { get }
            var delete: PineconeNexusContracts.API.Tasks.Files.Delete { get }
        }
    }
}

extension PineconeNexusContracts.API.Tasks.Files: HTTP.Interface {}
