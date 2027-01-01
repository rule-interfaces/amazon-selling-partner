import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct References: Hashable, Sendable, JSON.Coded {
        public var catalogs: [Amazon.`Selling Partner`.ActionItems.CatalogReference]?
        @Named("actionPlans")
        public var actionPlans: [Amazon.`Selling Partner`.ActionItems.ActionPlanReference]?

        public init(catalogs: [Amazon.`Selling Partner`.ActionItems.CatalogReference]? = nil, actionPlans: [Amazon.`Selling Partner`.ActionItems.ActionPlanReference]? = nil) {
            self.catalogs = catalogs
            self.actionPlans = actionPlans
        }
    }
}
