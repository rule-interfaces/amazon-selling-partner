public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.ShipmentInvoicing {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentDetail: Hashable, Sendable, JSON.Coded {
        @Named("WarehouseId")
        public var warehouseId: String?
        @Named("AmazonOrderId")
        public var amazonOrderId: String?
        @Named("AmazonShipmentId")
        public var amazonShipmentId: String?
        @Named("PurchaseDate")
        public var purchaseDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("ShippingAddress")
        public var shippingAddress: Amazon.SellingPartner.ShipmentInvoicing.Address?
        @Named("PaymentMethodDetails")
        public var paymentMethodDetails: [String]?
        @Named("Payments")
        public var payments: [Amazon.SellingPartner.ShipmentInvoicing.PaymentInformation]?
        @Named("MarketplaceId")
        public var marketplaceId: String?
        @Named("SellerId")
        public var sellerId: String?
        @Named("BuyerName")
        public var buyerName: String?
        @Named("BuyerCounty")
        public var buyerCounty: String?
        @Named("BuyerTaxInfo")
        public var buyerTaxInfo: Amazon.SellingPartner.ShipmentInvoicing.BuyerTaxInfo?
        @Named("MarketplaceTaxInfo")
        public var marketplaceTaxInfo: Amazon.SellingPartner.ShipmentInvoicing.MarketplaceTaxInfo?
        @Named("SellerDisplayName")
        public var sellerDisplayName: String?
        @Named("ShipmentItems")
        public var shipmentItems: [Amazon.SellingPartner.ShipmentInvoicing.ShipmentItem]?

        public init(
            warehouseId: String? = nil,
            amazonOrderId: String? = nil,
            amazonShipmentId: String? = nil,
            purchaseDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            shippingAddress: Amazon.SellingPartner.ShipmentInvoicing.Address? = nil,
            paymentMethodDetails: [String]? = nil,
            payments: [Amazon.SellingPartner.ShipmentInvoicing.PaymentInformation]? = nil,
            marketplaceId: String? = nil,
            sellerId: String? = nil,
            buyerName: String? = nil,
            buyerCounty: String? = nil,
            buyerTaxInfo: Amazon.SellingPartner.ShipmentInvoicing.BuyerTaxInfo? = nil,
            marketplaceTaxInfo: Amazon.SellingPartner.ShipmentInvoicing.MarketplaceTaxInfo? = nil,
            sellerDisplayName: String? = nil,
            shipmentItems: [Amazon.SellingPartner.ShipmentInvoicing.ShipmentItem]? = nil
        ) {
            self.warehouseId = warehouseId
            self.amazonOrderId = amazonOrderId
            self.amazonShipmentId = amazonShipmentId
            self.purchaseDate = purchaseDate
            self.shippingAddress = shippingAddress
            self.paymentMethodDetails = paymentMethodDetails
            self.payments = payments
            self.marketplaceId = marketplaceId
            self.sellerId = sellerId
            self.buyerName = buyerName
            self.buyerCounty = buyerCounty
            self.buyerTaxInfo = buyerTaxInfo
            self.marketplaceTaxInfo = marketplaceTaxInfo
            self.sellerDisplayName = sellerDisplayName
            self.shipmentItems = shipmentItems
        }
    }
}
