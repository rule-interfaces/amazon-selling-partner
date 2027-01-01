import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionPlansResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionPlans")
        public var actionPlans: [Amazon.`Selling Partner`.ActionPlans.ActionPlan]
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var refinements: [String: [Amazon.`Selling Partner`.ActionPlans.SearchRefinementValue]]?
        public var pagination: Amazon.`Selling Partner`.ActionPlans.Pagination?

        public init(
            actionPlans: [Amazon.`Selling Partner`.ActionPlans.ActionPlan],
            numberOfResults: Int64,
            refinements: [String: [Amazon.`Selling Partner`.ActionPlans.SearchRefinementValue]]? = nil,
            pagination: Amazon.`Selling Partner`.ActionPlans.Pagination? = nil
        ) {
            self.actionPlans = actionPlans
            self.numberOfResults = numberOfResults
            self.refinements = refinements
            self.pagination = pagination
        }
    }
}
