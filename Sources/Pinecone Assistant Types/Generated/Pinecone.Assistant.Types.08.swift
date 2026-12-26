public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContextOptionsModel: Hashable, Sendable, JSON.Coded {
        public var topK: Int64?
        public var snippetSize: Int64?
        public var multimodal: Bool?
        public var includeBinaryContent: Bool?

        public init(topK: Int64? = nil, snippetSize: Int64? = nil, multimodal: Bool? = nil, includeBinaryContent: Bool? = nil) {
            self.topK = topK
            self.snippetSize = snippetSize
            self.multimodal = multimodal
            self.includeBinaryContent = includeBinaryContent
        }
    }
}
