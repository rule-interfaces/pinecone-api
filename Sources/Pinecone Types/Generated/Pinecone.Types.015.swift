public import JSON

extension Pinecone {
    public enum ReadCapacityPatch: Hashable, Sendable, JSON.Coded {
        indirect case readCapacityOnDemandSpec(Pinecone.ReadCapacityOnDemandSpec)
        indirect case readCapacityDedicatedPatchSpec(Pinecone.ReadCapacityDedicatedPatchSpec)
        case other(JSON)
    }
}

extension Pinecone.ReadCapacityPatch {
    public static var coder: Pinecone.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("Dedicated") { return .readCapacityDedicatedPatchSpec(try Pinecone.ReadCapacityDedicatedPatchSpec.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("OnDemand") { return .readCapacityOnDemandSpec(try Pinecone.ReadCapacityOnDemandSpec.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .readCapacityOnDemandSpec(let value): try Pinecone.ReadCapacityOnDemandSpec.coder.json(value)
                case .readCapacityDedicatedPatchSpec(let value): try Pinecone.ReadCapacityDedicatedPatchSpec.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
