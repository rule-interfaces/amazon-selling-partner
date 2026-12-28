import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentOrders.ItemQuantity
        @Named("netPrice")
        public var netPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Money
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        public var title: String?
        @Named("scheduledDeliveryShipment")
        public var scheduledDeliveryShipment: Amazon.SellingPartner.VendorDirectFulfillmentOrders.ScheduledDeliveryShipment?
        @Named("giftDetails")
        public var giftDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.GiftDetails?
        @Named("taxDetails")
        public var taxDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxItemDetails?
        @Named("totalPrice")
        public var totalPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Money?
        @Named("buyerCustomizedInfo")
        public var buyerCustomizedInfo: Amazon.SellingPartner.VendorDirectFulfillmentOrders.BuyerCustomizedInfoDetail?

        public init(
            itemSequenceNumber: String,
            orderedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentOrders.ItemQuantity,
            netPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Money,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            title: String? = nil,
            scheduledDeliveryShipment: Amazon.SellingPartner.VendorDirectFulfillmentOrders.ScheduledDeliveryShipment? = nil,
            giftDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.GiftDetails? = nil,
            taxDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrders.TaxItemDetails? = nil,
            totalPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrders.Money? = nil,
            buyerCustomizedInfo: Amazon.SellingPartner.VendorDirectFulfillmentOrders.BuyerCustomizedInfoDetail? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.orderedQuantity = orderedQuantity
            self.netPrice = netPrice
            self.buyerProductIdentifier = buyerProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.title = title
            self.scheduledDeliveryShipment = scheduledDeliveryShipment
            self.giftDetails = giftDetails
            self.taxDetails = taxDetails
            self.totalPrice = totalPrice
            self.buyerCustomizedInfo = buyerCustomizedInfo
        }
    }
}
