import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var catalogs: [Amazon.SellingPartner.ActionItems.CatalogReference]?
        @Named("actionPlans")
        public var actionPlans: [Amazon.SellingPartner.ActionItems.ActionPlanReference]?

        public init(catalogs: [Amazon.SellingPartner.ActionItems.CatalogReference]? = nil, actionPlans: [Amazon.SellingPartner.ActionItems.ActionPlanReference]? = nil) {
            self.catalogs = catalogs
            self.actionPlans = actionPlans
        }
    }
}
