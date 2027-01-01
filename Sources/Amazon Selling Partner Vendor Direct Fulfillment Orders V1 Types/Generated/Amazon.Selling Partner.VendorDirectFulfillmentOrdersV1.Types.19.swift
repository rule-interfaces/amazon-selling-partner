import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ItemQuantity
        @Named("netPrice")
        public var netPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        public var title: String?
        @Named("scheduledDeliveryShipment")
        public var scheduledDeliveryShipment: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ScheduledDeliveryShipment?
        @Named("giftDetails")
        public var giftDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.GiftDetails?
        @Named("taxDetails")
        public var taxDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderItem.TaxDetails?
        @Named("totalPrice")
        public var totalPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money?

        public init(
            itemSequenceNumber: String,
            orderedQuantity: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ItemQuantity,
            netPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            title: String? = nil,
            scheduledDeliveryShipment: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.ScheduledDeliveryShipment? = nil,
            giftDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.GiftDetails? = nil,
            taxDetails: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderItem.TaxDetails? = nil,
            totalPrice: Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.Money? = nil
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
        }
    }
}

extension Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.OrderItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxLineItem")
        public var taxLineItem: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails]?

        public init(taxLineItem: [Amazon.`Selling Partner`.VendorDirectFulfillmentOrdersV1.TaxDetails]? = nil) {
            self.taxLineItem = taxLineItem
        }
    }
}
