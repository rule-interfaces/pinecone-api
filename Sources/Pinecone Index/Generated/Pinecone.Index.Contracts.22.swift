public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeIndexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            var namespaces: PineconeIndexContracts.API.Records.Namespaces { get }
        }
    }
}

extension PineconeIndexContracts.API.Records: HTTP.Interface {}
