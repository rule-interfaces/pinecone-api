public import JSON

extension Pinecone {
    public enum RestoreDeploymentRequest: Hashable, Sendable, JSON.Coded {
        indirect case managedDeployment(Pinecone.ManagedDeployment)
        indirect case byocDeployment(Pinecone.ByocDeployment)
        case other(JSON)
    }
}

extension Pinecone.RestoreDeploymentRequest {
    public static var coder: Pinecone.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["deployment_type"] == .string("managed") { return .managedDeployment(try Pinecone.ManagedDeployment.coder.parse(json: json)) }
                if json.isObject && json["deployment_type"] == .string("byoc") { return .byocDeployment(try Pinecone.ByocDeployment.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .managedDeployment(let value): try Pinecone.ManagedDeployment.coder.json(value)
                case .byocDeployment(let value): try Pinecone.ByocDeployment.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
