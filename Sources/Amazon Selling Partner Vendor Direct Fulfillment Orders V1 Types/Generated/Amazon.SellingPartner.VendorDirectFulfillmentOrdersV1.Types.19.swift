import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.ItemQuantity
        @Named("netPrice")
        public var netPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Money
        @Named("buyerProductIdentifier")
        public var buyerProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        public var title: String?
        @Named("scheduledDeliveryShipment")
        public var scheduledDeliveryShipment: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.ScheduledDeliveryShipment?
        @Named("giftDetails")
        public var giftDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.GiftDetails?
        @Named("taxDetails")
        public var taxDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderItem.TaxDetails?
        @Named("totalPrice")
        public var totalPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Money?

        public init(
            itemSequenceNumber: String,
            orderedQuantity: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.ItemQuantity,
            netPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Money,
            buyerProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            title: String? = nil,
            scheduledDeliveryShipment: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.ScheduledDeliveryShipment? = nil,
            giftDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.GiftDetails? = nil,
            taxDetails: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderItem.TaxDetails? = nil,
            totalPrice: Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.Money? = nil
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

extension Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.OrderItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxDetails: Hashable, Sendable, JSON.Coded {
        @Named("taxLineItem")
        public var taxLineItem: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.TaxDetails]?

        public init(taxLineItem: [Amazon.SellingPartner.VendorDirectFulfillmentOrdersV1.TaxDetails]? = nil) {
            self.taxLineItem = taxLineItem
        }
    }
}
