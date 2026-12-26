public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Index_Types

extension PineconeIndexContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DescribeIndexStats: DescribeIndexStats.Interface, Sendable {
        public protocol Interface {
            func get(_ request: PineconeIndexContracts.API.DescribeIndexStats.Request.Get) async throws(Pinecone.Index.Failure) -> Pinecone.Index.IndexDescription
        }
    }
}

extension PineconeIndexContracts.API.DescribeIndexStats: HTTP.Interface {}

extension PineconeIndexContracts.API.DescribeIndexStats.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "describe_index_stats"
        HTTP.Body.json(PineconeIndexContracts.API.DescribeIndexStats.Request.Get.self)
    }
}

extension PineconeIndexContracts.API.DescribeIndexStats {
    public enum Request {}
}

extension PineconeIndexContracts.API.DescribeIndexStats.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var filter: JSON?

        public init(filter: JSON? = nil) {
            self.filter = filter
        }
    }
}
