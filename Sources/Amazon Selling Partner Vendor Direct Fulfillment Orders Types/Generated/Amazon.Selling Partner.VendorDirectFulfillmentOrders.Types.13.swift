import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.ItemQuantity
        @Named("netPrice")
        public var netPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Money
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        public var title: String?
        @Named("scheduledDeliveryShipment")
        public var scheduledDeliveryShipment: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.ScheduledDeliveryShipment?
        @Named("giftDetails")
        public var giftDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.GiftDetails?
        @Named("taxDetails")
        public var taxDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.TaxItemDetails?
        @Named("totalPrice")
        public var totalPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Money?
        @Named("buyerCustomizedInfo")
        public var buyerCustomizedInfo: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.BuyerCustomizedInfoDetail?

        public init(
            itemSequenceNumber: String,
            orderedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.ItemQuantity,
            netPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Money,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            title: String? = nil,
            scheduledDeliveryShipment: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.ScheduledDeliveryShipment? = nil,
            giftDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.GiftDetails? = nil,
            taxDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.TaxItemDetails? = nil,
            totalPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.Money? = nil,
            buyerCustomizedInfo: Amazon.`Selling Partner`.VendorDirectFulfillmentOrders.BuyerCustomizedInfoDetail? = nil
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
