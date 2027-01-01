import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorOrders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderItem: Hashable, Sendable, JSON.Coded {
        @Named("itemSequenceNumber")
        public var itemSequenceNumber: String
        @Named("orderedQuantity")
        public var orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity
        @Named("isBackOrderAllowed")
        public var isBackOrderAllowed: Bool
        @Named("amazonProductIdentifier")
        public var amazonProductIdentifier: String?
        @Named("vendorProductIdentifier")
        public var vendorProductIdentifier: String?
        @Named("netCost")
        public var netCost: Amazon.`Selling Partner`.VendorOrders.Money?
        @Named("listPrice")
        public var listPrice: Amazon.`Selling Partner`.VendorOrders.Money?

        public init(
            itemSequenceNumber: String,
            orderedQuantity: Amazon.`Selling Partner`.VendorOrders.ItemQuantity,
            isBackOrderAllowed: Bool,
            amazonProductIdentifier: String? = nil,
            vendorProductIdentifier: String? = nil,
            netCost: Amazon.`Selling Partner`.VendorOrders.Money? = nil,
            listPrice: Amazon.`Selling Partner`.VendorOrders.Money? = nil
        ) {
            self.itemSequenceNumber = itemSequenceNumber
            self.orderedQuantity = orderedQuantity
            self.isBackOrderAllowed = isBackOrderAllowed
            self.amazonProductIdentifier = amazonProductIdentifier
            self.vendorProductIdentifier = vendorProductIdentifier
            self.netCost = netCost
            self.listPrice = listPrice
        }
    }
}
