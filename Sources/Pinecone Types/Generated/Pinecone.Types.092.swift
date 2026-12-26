public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseSparseEmbedConfig: Hashable, Sendable, JSON.Coded {
        public var model: String
        public var writeParameters: JSON
        public var readParameters: JSON

        public init(model: String, writeParameters: JSON, readParameters: JSON) {
            self.model = model
            self.writeParameters = writeParameters
            self.readParameters = readParameters
        }
    }
}
