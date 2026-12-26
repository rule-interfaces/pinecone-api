import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateDocumentRecord: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String
        @Named("_remove_fields")
        public var removeFields: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(id: String, removeFields: [String]? = nil, additional: [String: JSON] = [:]) {
            self.id = id
            self.removeFields = removeFields
            self.additional = additional
        }
    }
}
