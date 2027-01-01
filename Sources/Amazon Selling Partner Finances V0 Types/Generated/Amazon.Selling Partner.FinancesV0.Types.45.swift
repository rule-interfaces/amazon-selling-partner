import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdjustmentItem: Hashable, Sendable, JSON.Coded {
        @Named("Quantity")
        public var quantity: String?
        @Named("PerUnitAmount")
        public var perUnitAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("TotalAmount")
        public var totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("FnSKU")
        public var fnSku: String?
        @Named("ProductDescription")
        public var productDescription: String?
        @Named("ASIN")
        public var asin: String?
        @Named("TransactionNumber")
        public var transactionNumber: String?

        public init(
            quantity: String? = nil,
            perUnitAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            totalAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            sellerSku: String? = nil,
            fnSku: String? = nil,
            productDescription: String? = nil,
            asin: String? = nil,
            transactionNumber: String? = nil
        ) {
            self.quantity = quantity
            self.perUnitAmount = perUnitAmount
            self.totalAmount = totalAmount
            self.sellerSku = sellerSku
            self.fnSku = fnSku
            self.productDescription = productDescription
            self.asin = asin
            self.transactionNumber = transactionNumber
        }
    }
}
