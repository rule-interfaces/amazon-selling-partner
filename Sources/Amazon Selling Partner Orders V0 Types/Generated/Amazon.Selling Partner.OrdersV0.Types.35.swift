import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuyerInfo: Hashable, Sendable, JSON.Coded {
        @Named("BuyerEmail")
        public var buyerEmail: String?
        @Named("BuyerName")
        public var buyerName: String?
        @Named("BuyerCounty")
        public var buyerCounty: String?
        @Named("BuyerTaxInfo")
        public var buyerTaxInfo: Amazon.`Selling Partner`.OrdersV0.BuyerTaxInfo?
        @Named("PurchaseOrderNumber")
        public var purchaseOrderNumber: String?

        public init(
            buyerEmail: String? = nil,
            buyerName: String? = nil,
            buyerCounty: String? = nil,
            buyerTaxInfo: Amazon.`Selling Partner`.OrdersV0.BuyerTaxInfo? = nil,
            purchaseOrderNumber: String? = nil
        ) {
            self.buyerEmail = buyerEmail
            self.buyerName = buyerName
            self.buyerCounty = buyerCounty
            self.buyerTaxInfo = buyerTaxInfo
            self.purchaseOrderNumber = purchaseOrderNumber
        }
    }
}
