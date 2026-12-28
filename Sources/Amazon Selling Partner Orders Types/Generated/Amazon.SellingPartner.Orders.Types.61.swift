import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeInValuation: Hashable, Sendable, JSON.Coded {
        @Named("valuationAmount")
        public var valuationAmount: Amazon.SellingPartner.Orders.Money?
        @Named("loanPayoffAmount")
        public var loanPayoffAmount: Amazon.SellingPartner.Orders.Money?
        @Named("valuationUrl")
        public var valuationUrl: String?
        @Named("lienholderName")
        public var lienholderName: String?

        public init(
            valuationAmount: Amazon.SellingPartner.Orders.Money? = nil,
            loanPayoffAmount: Amazon.SellingPartner.Orders.Money? = nil,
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
