public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SelectionDetails: Hashable, Sendable, JSON.Coded {
        public var rules: Amazon.`Selling Partner`.Promotions.SelectionRules?
        public var issues: [Amazon.`Selling Partner`.Promotions.ItemIssue]?
        public var items: [Amazon.`Selling Partner`.Promotions.Item]?
        public var pagination: Amazon.`Selling Partner`.Promotions.Pagination?

        public init(
            rules: Amazon.`Selling Partner`.Promotions.SelectionRules? = nil,
            issues: [Amazon.`Selling Partner`.Promotions.ItemIssue]? = nil,
            items: [Amazon.`Selling Partner`.Promotions.Item]? = nil,
            pagination: Amazon.`Selling Partner`.Promotions.Pagination? = nil
        ) {
            self.rules = rules
            self.issues = issues
            self.items = items
            self.pagination = pagination
        }
    }
}
