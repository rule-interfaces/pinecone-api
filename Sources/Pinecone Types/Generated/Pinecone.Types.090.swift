public import JSON
public import JSON_Macros

extension Pinecone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResponseFullTextSearchConfig: Hashable, Sendable, JSON.Coded {
        public var stemming: Bool
        public var stopWords: Bool
        public var language: String?
        public var ngram: Pinecone.ResponseNgramConfig?

        public init(stemming: Bool, stopWords: Bool, language: String? = nil, ngram: Pinecone.ResponseNgramConfig? = nil) {
            self.stemming = stemming
            self.stopWords = stopWords
            self.language = language
            self.ngram = ngram
        }
    }
}
