public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSparseEmbedConfig: Hashable, Sendable, JSON.Coded {
        public var model: String?
        public var writeParameters: JSON?
        public var readParameters: JSON?

        public init(model: String? = nil, writeParameters: JSON? = nil, readParameters: JSON? = nil) {
            self.model = model
            self.writeParameters = writeParameters
            self.readParameters = readParameters
        }
    }
}
