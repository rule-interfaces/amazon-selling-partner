import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderAcknowledgementItem: Hashable, Sendable, JSON.Coded {
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity
        @Named("itemAcknowledgements")
        public var itemAcknowledgements: [Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement]
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String?
        @Named("amazonProductIdentifier")
        public var amazonProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("netCost")
        public var netCost: Amazon.`Selling Partner`.VendorOrders.Money?
        @Named("listPrice")
        public var listPrice: Amazon.`Selling Partner`.VendorOrders.Money?
        @Named("discountMultiplier")
        public var discountMultiplier: String?

        public init(
            orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity,
            itemAcknowledgements: [Amazon.`Selling Partner`.VendorOrders.OrderItemAcknowledgement],
            itemSequenceNumber: String? = nil,
            amazonProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            netCost: Amazon.`Selling Partner`.VendorOrders.Money? = nil,
            listPrice: Amazon.`Selling Partner`.VendorOrders.Money? = nil,
            discountMultiplier: String? = nil
        ) {
            self.orderedQuantity = orderedQuantity
            self.itemAcknowledgements = itemAcknowledgements
            self.itemSequenceNumber = itemSequenceNumber
            self.amazonProductIdentifier = amazonProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.netCost = netCost
            self.listPrice = listPrice
            self.discountMultiplier = discountMultiplier
        }
    }
}
