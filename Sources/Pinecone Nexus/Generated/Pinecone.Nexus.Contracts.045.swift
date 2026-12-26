public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeNexusContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var auth: PineconeNexusContracts.API.Auth { get }
            var project: PineconeNexusContracts.API.Project { get }
            var connectors: PineconeNexusContracts.API.Connectors { get }
            var contexts: PineconeNexusContracts.API.Contexts { get }
            var query: PineconeNexusContracts.API.Query { get }
            var queries: PineconeNexusContracts.API.Queries { get }
            var models: PineconeNexusContracts.API.Models { get }
            var sessions: PineconeNexusContracts.API.Sessions { get }
            var stats: PineconeNexusContracts.API.Stats { get }
            var manifest: PineconeNexusContracts.API.Manifest { get }
            var tasks: PineconeNexusContracts.API.Tasks { get }
        }
    }
}

extension PineconeNexusContracts.API: HTTP.Interface {}
