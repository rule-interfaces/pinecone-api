import Coder_Macros
public import JSON
public import JSON_Macros

extension Pinecone.Index {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImportErrorMode: Hashable, Sendable, JSON.Coded {
        @Named("onError")
        public var onError: String?

        public init(onError: String? = nil) {
            self.onError = onError
        }
    }
}
