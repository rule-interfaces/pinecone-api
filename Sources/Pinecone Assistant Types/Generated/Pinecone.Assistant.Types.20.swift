public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CitationChunkModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var id: String
        public var model: String
        public var citation: Pinecone.Assistant.CitationModel

        public init(type: String, id: String, model: String, citation: Pinecone.Assistant.CitationModel) {
            self.type = type
            self.id = id
            self.model = model
            self.citation = citation
        }
    }
}
