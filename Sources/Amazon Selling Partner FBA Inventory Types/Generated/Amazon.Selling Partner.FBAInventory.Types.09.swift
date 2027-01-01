import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Granularity: Hashable, Sendable, JSON.Coded {
        @Named("granularityType")
        public var granularityType: String?
        @Named("granularityId")
        public var granularityId: String?

        public init(granularityType: String? = nil, granularityId: String? = nil) {
            self.granularityType = granularityType
            self.granularityId = granularityId
        }
    }
}
