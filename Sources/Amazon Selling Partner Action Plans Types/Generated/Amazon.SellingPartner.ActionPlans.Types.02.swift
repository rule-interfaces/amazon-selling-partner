import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionPlans {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionPlansResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionPlans")
        public var actionPlans: [Amazon.SellingPartner.ActionPlans.ActionPlan]
        @Named("numberOfResults")
        public var numberOfResults: Int64
        public var refinements: [String: [Amazon.SellingPartner.ActionPlans.SearchRefinementValue]]?
        public var pagination: Amazon.SellingPartner.ActionPlans.Pagination?

        public init(
            actionPlans: [Amazon.SellingPartner.ActionPlans.ActionPlan],
            numberOfResults: Int64,
            refinements: [String: [Amazon.SellingPartner.ActionPlans.SearchRefinementValue]]? = nil,
            pagination: Amazon.SellingPartner.ActionPlans.Pagination? = nil
        ) {
            self.actionPlans = actionPlans
            self.numberOfResults = numberOfResults
            self.refinements = refinements
            self.pagination = pagination
        }
    }
}
