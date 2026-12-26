public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileTierCost: Hashable, Sendable, JSON.Coded {
        public var tokens: Pinecone.Nexus.ProfileTierCost.Tokens
        public var timeS: Pinecone.Nexus.ProfileTierCost.TimeS

        public init(tokens: Pinecone.Nexus.ProfileTierCost.Tokens, timeS: Pinecone.Nexus.ProfileTierCost.TimeS) {
            self.tokens = tokens
            self.timeS = timeS
        }
    }
}

extension Pinecone.Nexus.ProfileTierCost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tokens: Hashable, Sendable, JSON.Coded {
        public var point: Int64
        public var lo: Int64
        public var hi: Int64
        public var input: Int64
        public var output: Int64

        public init(point: Int64, lo: Int64, hi: Int64, input: Int64, output: Int64) {
            self.point = point
            self.lo = lo
            self.hi = hi
            self.input = input
            self.output = output
        }
    }
}

extension Pinecone.Nexus.ProfileTierCost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimeS: Hashable, Sendable, JSON.Coded {
        public var lo: Int64
        public var hi: Int64

        public init(lo: Int64, hi: Int64) {
            self.lo = lo
            self.hi = hi
        }
    }
}
