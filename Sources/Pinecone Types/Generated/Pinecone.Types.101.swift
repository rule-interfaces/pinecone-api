public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseNgramConfig: Hashable, Sendable, JSON.Coded {
        public var minGram: Int64
        public var maxGram: Int64
        public var prefixOnly: Bool

        public init(minGram: Int64, maxGram: Int64, prefixOnly: Bool) {
            self.minGram = minGram
            self.maxGram = maxGram
            self.prefixOnly = prefixOnly
        }
    }
}
