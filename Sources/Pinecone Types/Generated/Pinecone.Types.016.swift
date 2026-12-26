public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversionErrorMode: Hashable, Sendable, JSON.Coded {
        public var onError: String?

        public init(onError: String? = nil) {
            self.onError = onError
        }
    }
}
