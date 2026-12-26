public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeIndexContracts.API.Namespaces {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Documents: Documents.Interface, Sendable {
        public protocol Interface {
            var upsert: PineconeIndexContracts.API.Namespaces.Documents.Upsert { get }
            var search: PineconeIndexContracts.API.Namespaces.Documents.Search { get }
            var fetch: PineconeIndexContracts.API.Namespaces.Documents.Fetch { get }
            var delete: PineconeIndexContracts.API.Namespaces.Documents.Delete { get }
            var update: PineconeIndexContracts.API.Namespaces.Documents.Update { get }
            var list: PineconeIndexContracts.API.Namespaces.Documents.List { get }
        }
    }
}

extension PineconeIndexContracts.API.Namespaces.Documents: HTTP.Interface {}
