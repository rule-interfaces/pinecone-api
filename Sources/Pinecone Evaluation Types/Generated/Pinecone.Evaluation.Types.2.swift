public import JSON
public import JSON_Macros

extension Pinecone.Evaluation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metrics: Hashable, Sendable, JSON.Coded {
        public var correctness: Double
        public var completeness: Double
        public var alignment: Double

        public init(correctness: Double, completeness: Double, alignment: Double) {
            self.correctness = correctness
            self.completeness = completeness
            self.alignment = alignment
        }
    }
}
