public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeNexusContracts.API.Connectors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var start: PineconeNexusContracts.API.Connectors.Oauth.Start { get }
        }
    }
}

extension PineconeNexusContracts.API.Connectors.Oauth: HTTP.Interface {}
