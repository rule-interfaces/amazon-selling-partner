public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Services {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payment: Hashable, Sendable, JSON.Coded {
        public var amount: Amazon.`Selling Partner`.Services.MoneyAmount?
        public var instrument: String?

        public init(amount: Amazon.`Selling Partner`.Services.MoneyAmount? = nil, instrument: String? = nil) {
            self.amount = amount
            self.instrument = instrument
        }
    }
}
