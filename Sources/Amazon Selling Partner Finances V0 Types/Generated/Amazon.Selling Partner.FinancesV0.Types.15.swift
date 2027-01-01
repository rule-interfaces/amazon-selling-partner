import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceFeeEvent: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String?
        @Named("FeeReason")
        public var feeReason: String?
        @Named("FeeList")
        public var feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?
        @Named("SellerSKU")
        public var sellerSku: String?
        @Named("FnSKU")
        public var fnSku: String?
        @Named("FeeDescription")
        public var feeDescription: String?
        @Named("ASIN")
        public var asin: String?
        @Named("StoreName")
        public var storeName: String?

        public init(
            amazonOrderId: String? = nil,
            feeReason: String? = nil,
            feeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil,
            sellerSku: String? = nil,
            fnSku: String? = nil,
            feeDescription: String? = nil,
            asin: String? = nil,
            storeName: String? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.feeReason = feeReason
            self.feeList = feeList
            self.sellerSku = sellerSku
            self.fnSku = fnSku
            self.feeDescription = feeDescription
            self.asin = asin
            self.storeName = storeName
        }
    }
}
