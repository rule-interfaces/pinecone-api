public import HTTP
public import HTTP_Router_Interface
public import Interface

extension PineconeContracts.API {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Admin: Admin.Interface, Sendable {
        public protocol Interface {
            var projects: PineconeContracts.API.Admin.Projects { get }
            var organizations: PineconeContracts.API.Admin.Organizations { get }
            var apiKeys: PineconeContracts.API.Admin.ApiKeys { get }
            var users: PineconeContracts.API.Admin.Users { get }
            var invites: PineconeContracts.API.Admin.Invites { get }
            var serviceAccounts: PineconeContracts.API.Admin.ServiceAccounts { get }
            var roleBindings: PineconeContracts.API.Admin.RoleBindings { get }
            var costUsageExports: PineconeContracts.API.Admin.CostUsageExports { get }
        }
    }
}

extension PineconeContracts.API.Admin: HTTP.Interface {}
