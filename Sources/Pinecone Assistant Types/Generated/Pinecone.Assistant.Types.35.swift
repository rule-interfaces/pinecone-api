public import JSON
public import JSON_Macros

extension Pinecone.Assistant {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MultiModalContentImageBlockModel: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var caption: String
        public var image: Pinecone.Assistant.ImageModel?

        public init(type: String, caption: String, image: Pinecone.Assistant.ImageModel? = nil) {
            self.type = type
            self.caption = caption
            self.image = image
        }
    }
}
