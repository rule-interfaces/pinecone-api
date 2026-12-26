public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeIndexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vectors: Vectors.Interface, Sendable {
        public protocol Interface {
            var delete: PineconeIndexContracts.API.Vectors.Delete { get }
            var fetch: PineconeIndexContracts.API.Vectors.Fetch { get }
            var fetchByMetadata: PineconeIndexContracts.API.Vectors.FetchByMetadata { get }
            var list: PineconeIndexContracts.API.Vectors.List { get }
            var update: PineconeIndexContracts.API.Vectors.Update { get }
            var upsert: PineconeIndexContracts.API.Vectors.Upsert { get }
        }
    }
}

extension PineconeIndexContracts.API.Vectors: HTTP.Interface {}
