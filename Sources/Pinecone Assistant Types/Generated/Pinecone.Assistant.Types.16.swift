public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CitationModel: Hashable, Sendable, JSON.Coded {
        public var position: Int64?
        public var references: [Pinecone.Assistant.ReferenceModel]?

        public init(position: Int64? = nil, references: [Pinecone.Assistant.ReferenceModel]? = nil) {
            self.position = position
            self.references = references
        }
    }
}
