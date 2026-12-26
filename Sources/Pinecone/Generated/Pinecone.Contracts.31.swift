public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var token: PineconeContracts.API.Oauth.Token { get }
        }
    }
}

extension PineconeContracts.API.Oauth: HTTP.Interface {}
