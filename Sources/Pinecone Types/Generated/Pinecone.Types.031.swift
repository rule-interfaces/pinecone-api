public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationList: Hashable, Sendable, JSON.Coded {
        public var data: [Pinecone.Organization]

        public init(data: [Pinecone.Organization]) {
            self.data = data
        }
    }
}
