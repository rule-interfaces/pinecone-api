import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FetchedDocumentRecord: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Rest
        public var additional: [String: JSON]

        public init(id: String, additional: [String: JSON] = [:]) {
            self.id = id
            self.additional = additional
        }
    }
}
