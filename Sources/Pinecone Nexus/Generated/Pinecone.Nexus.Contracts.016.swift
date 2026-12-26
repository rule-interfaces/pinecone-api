public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Pinecone_Nexus_Types

extension PineconeNexusContracts.API.Contexts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            var upload: PineconeNexusContracts.API.Contexts.Import.Upload { get }
            func callAsFunction(
                slug: String,
                _ request: PineconeNexusContracts.API.Contexts.Import.RequestValues.CallAsFunction
            ) async throws(Pinecone.Nexus.Failure) -> Pinecone.Nexus.WorkflowTriggerResponse
        }
    }
}

extension PineconeNexusContracts.API.Contexts.Import: HTTP.Interface {}

extension PineconeNexusContracts.API.Contexts.Import.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/contexts"
        \.slug
        "import"
        HTTP.Body.json(PineconeNexusContracts.API.Contexts.Import.RequestValues.CallAsFunction.self)
    }
}

extension PineconeNexusContracts.API.Contexts.Import {
    public enum RequestValues {}
}

extension PineconeNexusContracts.API.Contexts.Import.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var connectorId: String
        public var folder: String?
        public var files: [String]?
        public var itemType: String?
        public var path: String?

        public init(connectorId: String, folder: String? = nil, files: [String]? = nil, itemType: String? = nil, path: String? = nil) {
            self.connectorId = connectorId
            self.folder = folder
            self.files = files
            self.itemType = itemType
            self.path = path
        }
    }
}
