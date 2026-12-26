public import JSON
public import JSON_Macros

extension Pinecone.Nexus {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProfileEstimateOutput: Hashable, Sendable, JSON.Coded {
        public var state: String
        public var g: Pinecone.Nexus.ProfileEstimateOutput.G
        public var density: Pinecone.Nexus.ProfileEstimateOutput.Density
        public var cost: Pinecone.Nexus.ProfileEstimateOutput.Cost
        public var sampling: Pinecone.Nexus.ProfileEstimateOutput.Sampling

        public init(
            state: String,
            g: Pinecone.Nexus.ProfileEstimateOutput.G,
            density: Pinecone.Nexus.ProfileEstimateOutput.Density,
            cost: Pinecone.Nexus.ProfileEstimateOutput.Cost,
            sampling: Pinecone.Nexus.ProfileEstimateOutput.Sampling
        ) {
            self.state = state
            self.g = g
            self.density = density
            self.cost = cost
            self.sampling = sampling
        }
    }
}

extension Pinecone.Nexus.ProfileEstimateOutput.Cost {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ByTier: Hashable, Sendable, JSON.Coded {
        public var lite: Pinecone.Nexus.ProfileTierCost
        public var standard: Pinecone.Nexus.ProfileTierCost
        public var pro: Pinecone.Nexus.ProfileTierCost

        public init(lite: Pinecone.Nexus.ProfileTierCost, standard: Pinecone.Nexus.ProfileTierCost, pro: Pinecone.Nexus.ProfileTierCost) {
            self.lite = lite
            self.standard = standard
            self.pro = pro
        }
    }
}

extension Pinecone.Nexus.ProfileEstimateOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct G: Hashable, Sendable, JSON.Coded {
        public var value: Int64
        public var lo: Int64
        public var hi: Int64
        public var method: String
        public var recurrence: Double
        public var confidence: String
        public var note: String

        public init(value: Int64, lo: Int64, hi: Int64, method: String, recurrence: Double, confidence: String, note: String) {
            self.value = value
            self.lo = lo
            self.hi = hi
            self.method = method
            self.recurrence = recurrence
            self.confidence = confidence
            self.note = note
        }
    }
}

extension Pinecone.Nexus.ProfileEstimateOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Density: Hashable, Sendable, JSON.Coded {
        public var entitiesPerDoc: Double
        public var avgDocChars: Int64

        public init(entitiesPerDoc: Double, avgDocChars: Int64) {
            self.entitiesPerDoc = entitiesPerDoc
            self.avgDocChars = avgDocChars
        }
    }
}

extension Pinecone.Nexus.ProfileEstimateOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cost: Hashable, Sendable, JSON.Coded {
        public var byTier: Pinecone.Nexus.ProfileEstimateOutput.Cost.ByTier
        public var defaultTier: String

        public init(byTier: Pinecone.Nexus.ProfileEstimateOutput.Cost.ByTier, defaultTier: String) {
            self.byTier = byTier
            self.defaultTier = defaultTier
        }
    }
}

extension Pinecone.Nexus.ProfileEstimateOutput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sampling: Hashable, Sendable, JSON.Coded {
        public var nTotal: Int64
        public var nSampled: Int64
        public var fraction: Double
        public var wallS: Double

        public init(nTotal: Int64, nSampled: Int64, fraction: Double, wallS: Double) {
            self.nTotal = nTotal
            self.nSampled = nSampled
            self.fraction = fraction
            self.wallS = wallS
        }
    }
}
