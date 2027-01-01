import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChargeInstrument: Hashable, Sendable, JSON.Coded {
        @Named("Description")
        public var description: String?
        @Named("Tail")
        public var tail: String?
        @Named("Amount")
        public var amount: Amazon.`Selling Partner`.FinancesV0.Currency?

        public init(description: String? = nil, tail: String? = nil, amount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil) {
            self.description = description
            self.tail = tail
            self.amount = amount
        }
    }
}
