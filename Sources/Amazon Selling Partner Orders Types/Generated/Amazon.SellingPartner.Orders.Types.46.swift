import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemPrice: Hashable, Sendable, JSON.Coded {
        @Named("unitPrice")
        public var unitPrice: Amazon.SellingPartner.Orders.Money?
        @Named("priceDesignation")
        public var priceDesignation: String?

        public init(unitPrice: Amazon.SellingPartner.Orders.Money? = nil, priceDesignation: String? = nil) {
            self.unitPrice = unitPrice
            self.priceDesignation = priceDesignation
        }
    }
}
