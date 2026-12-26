import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListedDocumentRecord: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}
