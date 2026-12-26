public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeIndexContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var bulk: PineconeIndexContracts.API.Bulk { get }
            var describeIndexStats: PineconeIndexContracts.API.DescribeIndexStats { get }
            var query: PineconeIndexContracts.API.Query { get }
            var vectors: PineconeIndexContracts.API.Vectors { get }
            var namespaces: PineconeIndexContracts.API.Namespaces { get }
            var namespaceAliases: PineconeIndexContracts.API.NamespaceAliases { get }
            var records: PineconeIndexContracts.API.Records { get }
        }
    }
}

extension PineconeIndexContracts.API: HTTP.Interface {}
