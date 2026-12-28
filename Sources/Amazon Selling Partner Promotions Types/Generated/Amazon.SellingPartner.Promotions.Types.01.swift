public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Promotions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetSelectionResponse: Hashable, Sendable, JSON.Coded {
        public var selection: Amazon.SellingPartner.Promotions.Selection

        public init(selection: Amazon.SellingPartner.Promotions.Selection) {
            self.selection = selection
        }
    }
}
