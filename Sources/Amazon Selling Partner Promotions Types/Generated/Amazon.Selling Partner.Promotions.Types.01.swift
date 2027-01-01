public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSelectionResponse: Hashable, Sendable, JSON.Coded {
        public var selection: Amazon.`Selling Partner`.Promotions.Selection

        public init(selection: Amazon.`Selling Partner`.Promotions.Selection) {
            self.selection = selection
        }
    }
}
