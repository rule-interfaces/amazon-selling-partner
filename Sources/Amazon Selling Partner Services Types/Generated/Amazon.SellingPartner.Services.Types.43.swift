public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        public var amount: Amazon.SellingPartner.Services.MoneyAmount?
        public var instrument: String?

        public init(amount: Amazon.SellingPartner.Services.MoneyAmount? = nil, instrument: String? = nil) {
            self.amount = amount
            self.instrument = instrument
        }
    }
}
