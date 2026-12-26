public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeIndexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            var imports: PineconeIndexContracts.API.Bulk.Imports { get }
        }
    }
}

extension PineconeIndexContracts.API.Bulk: HTTP.Interface {}
