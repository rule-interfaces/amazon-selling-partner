public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectionDetails: Hashable, Sendable, JSON.Coded {
        public var rules: Amazon.SellingPartner.Promotions.SelectionRules?
        public var issues: [Amazon.SellingPartner.Promotions.ItemIssue]?
        public var items: [Amazon.SellingPartner.Promotions.Item]?
        public var pagination: Amazon.SellingPartner.Promotions.Pagination?

        public init(
            rules: Amazon.SellingPartner.Promotions.SelectionRules? = nil,
            issues: [Amazon.SellingPartner.Promotions.ItemIssue]? = nil,
            items: [Amazon.SellingPartner.Promotions.Item]? = nil,
            pagination: Amazon.SellingPartner.Promotions.Pagination? = nil
        ) {
            self.rules = rules
            self.issues = issues
            self.items = items
            self.pagination = pagination
        }
    }
}
