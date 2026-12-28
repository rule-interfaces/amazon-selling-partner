import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FBAInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResearchingQuantity: Hashable, Sendable, JSON.Coded {
        @Named("totalResearchingQuantity")
        public var totalResearchingQuantity: Int64?
        @Named("researchingQuantityBreakdown")
        public var researchingQuantityBreakdown: [Amazon.SellingPartner.FBAInventory.ResearchingQuantityEntry]?

        public init(totalResearchingQuantity: Int64? = nil, researchingQuantityBreakdown: [Amazon.SellingPartner.FBAInventory.ResearchingQuantityEntry]? = nil) {
            self.totalResearchingQuantity = totalResearchingQuantity
            self.researchingQuantityBreakdown = researchingQuantityBreakdown
        }
    }
}
