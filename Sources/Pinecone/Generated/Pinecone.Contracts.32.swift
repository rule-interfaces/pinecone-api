public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var indexes: PineconeContracts.API.Indexes { get }
            var backups: PineconeContracts.API.Backups { get }
            var backupSchedules: PineconeContracts.API.BackupSchedules { get }
            var restoreJobs: PineconeContracts.API.RestoreJobs { get }
            var conversionJobs: PineconeContracts.API.ConversionJobs { get }
            var collections: PineconeContracts.API.Collections { get }
            var admin: PineconeContracts.API.Admin { get }
            var assistants: PineconeContracts.API.Assistants { get }
            var prometheus: PineconeContracts.API.Prometheus { get }
            var embedValue: PineconeContracts.API.EmbedValue { get }
            var rerank: PineconeContracts.API.Rerank { get }
            var models: PineconeContracts.API.Models { get }
            var workspaces: PineconeContracts.API.Workspaces { get }
            var oauth: PineconeContracts.API.Oauth { get }
        }
    }
}

extension PineconeContracts.API: HTTP.Interface {}
