public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeAssistantContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var files: PineconeAssistantContracts.API.Files { get }
            var operations: PineconeAssistantContracts.API.Operations { get }
            var chat: PineconeAssistantContracts.API.Chat { get }
        }
    }
}

extension PineconeAssistantContracts.API: HTTP.Interface {}
