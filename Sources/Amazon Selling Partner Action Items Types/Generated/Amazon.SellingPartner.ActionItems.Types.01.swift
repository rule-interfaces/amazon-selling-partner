import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.ActionItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListActionItemsResponse: Hashable, Sendable, JSON.Coded {
        @Named("actionItems")
        public var actionItems: [Amazon.SellingPartner.ActionItems.ActionItem]
        public var pagination: Amazon.SellingPartner.ActionItems.Pagination?
        public var refinements: [String: [Amazon.SellingPartner.ActionItems.SearchRefinementValue]]?

        public init(
            actionItems: [Amazon.SellingPartner.ActionItems.ActionItem],
            pagination: Amazon.SellingPartner.ActionItems.Pagination? = nil,
            refinements: [String: [Amazon.SellingPartner.ActionItems.SearchRefinementValue]]? = nil
        ) {
            self.actionItems = actionItems
            self.pagination = pagination
            self.refinements = refinements
        }
    }
}
