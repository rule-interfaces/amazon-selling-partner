import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeInValuation: Hashable, Sendable, JSON.Coded {
        @Named("valuationAmount")
        public var valuationAmount: Amazon.`Selling Partner`.Orders.Money?
        @Named("loanPayoffAmount")
        public var loanPayoffAmount: Amazon.`Selling Partner`.Orders.Money?
        @Named("valuationUrl")
        public var valuationUrl: String?
        @Named("lienholderName")
        public var lienholderName: String?

        public init(
            valuationAmount: Amazon.`Selling Partner`.Orders.Money? = nil,
            loanPayoffAmount: Amazon.`Selling Partner`.Orders.Money? = nil,
            valuationUrl: String? = nil,
            lienholderName: String? = nil
        ) {
            self.valuationAmount = valuationAmount
            self.loanPayoffAmount = loanPayoffAmount
            self.valuationUrl = valuationUrl
            self.lienholderName = lienholderName
        }
    }
}
