import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RateItem: Hashable, Sendable, JSON.Coded {
        @Named("RateItemID")
        public var rateItemId: String
        @Named("RateItemType")
        public var rateItemType: String?
        @Named("RateItemCharge")
        public var rateItemCharge: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount?
        @Named("RateItemNameLocalization")
        public var rateItemNameLocalization: String?

        public init(rateItemId: String, rateItemType: String? = nil, rateItemCharge: Amazon.`Selling Partner`.MerchantFulfillment.CurrencyAmount? = nil, rateItemNameLocalization: String? = nil) {
            self.rateItemId = rateItemId
            self.rateItemType = rateItemType
            self.rateItemCharge = rateItemCharge
            self.rateItemNameLocalization = rateItemNameLocalization
        }
    }
}
