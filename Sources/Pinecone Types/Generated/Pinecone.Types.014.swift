public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchIndexSchema: Hashable, Sendable, JSON.Coded {
        public var fields: [String: Pinecone.PatchSemanticTextField]

        public init(fields: [String: Pinecone.PatchSemanticTextField]) {
            self.fields = fields
        }
    }
}
