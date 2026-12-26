public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConvertIndexResult: Hashable, Sendable, JSON.Coded {
        public var conversionJobId: String
        public var indexId: String

        public init(conversionJobId: String, indexId: String) {
            self.conversionJobId = conversionJobId
            self.indexId = indexId
        }
    }
}
