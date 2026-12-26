public import JSON

extension Pinecone {
    public enum ReadCapacity: Hashable, Sendable, JSON.Coded {
        indirect case readCapacityOnDemandSpec(Pinecone.ReadCapacityOnDemandSpec)
        indirect case readCapacityDedicatedSpec(Pinecone.ReadCapacityDedicatedSpec)
        case other(JSON)
    }
}

extension Pinecone.ReadCapacity {
    public static var coder: Pinecone.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("Dedicated") { return .readCapacityDedicatedSpec(try Pinecone.ReadCapacityDedicatedSpec.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("OnDemand") { return .readCapacityOnDemandSpec(try Pinecone.ReadCapacityOnDemandSpec.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .readCapacityOnDemandSpec(let value): try Pinecone.ReadCapacityOnDemandSpec.coder.json(value)
                case .readCapacityDedicatedSpec(let value): try Pinecone.ReadCapacityDedicatedSpec.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
