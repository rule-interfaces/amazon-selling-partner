import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResearchingQuantity: Hashable, Sendable, JSON.Coded {
        @Named("totalResearchingQuantity")
        public var totalResearchingQuantity: Int64?
        @Named("researchingQuantityBreakdown")
        public var researchingQuantityBreakdown: [Amazon.`Selling Partner`.FBAInventory.ResearchingQuantityEntry]?

        public init(totalResearchingQuantity: Int64? = nil, researchingQuantityBreakdown: [Amazon.`Selling Partner`.FBAInventory.ResearchingQuantityEntry]? = nil) {
            self.totalResearchingQuantity = totalResearchingQuantity
            self.researchingQuantityBreakdown = researchingQuantityBreakdown
        }
    }
}
