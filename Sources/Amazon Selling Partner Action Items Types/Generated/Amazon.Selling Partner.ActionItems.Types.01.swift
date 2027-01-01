import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionItemsResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionItems")
        public var actionItems: [Amazon.`Selling Partner`.ActionItems.ActionItem]
        public var pagination: Amazon.`Selling Partner`.ActionItems.Pagination?
        public var refinements: [String: [Amazon.`Selling Partner`.ActionItems.SearchRefinementValue]]?

        public init(
            actionItems: [Amazon.`Selling Partner`.ActionItems.ActionItem],
            pagination: Amazon.`Selling Partner`.ActionItems.Pagination? = nil,
            refinements: [String: [Amazon.`Selling Partner`.ActionItems.SearchRefinementValue]]? = nil
        ) {
            self.actionItems = actionItems
            self.pagination = pagination
            self.refinements = refinements
        }
    }
}
