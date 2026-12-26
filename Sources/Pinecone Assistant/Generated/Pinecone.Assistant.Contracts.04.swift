public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeAssistantContracts.API.Chat {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Chat: Chat.Interface, Sendable {
        public protocol Interface {
            var completions: PineconeAssistantContracts.API.Chat.Chat.Completions { get }
        }
    }
}

extension PineconeAssistantContracts.API.Chat.Chat: HTTP.Interface {}
