import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemProduct: Hashable, Sendable, JSON.Coded {
        public var asin: String?
        public var title: String?
        @Named("sellerSku")
        public var sellerSku: String?
        @Named("harmonizedSystemCode")
        public var harmonizedSystemCode: String?
        @Named("countryOfOrigin")
        public var countryOfOrigin: String?
        public var condition: Amazon.SellingPartner.Orders.ItemCondition?
        public var price: Amazon.SellingPartner.Orders.ItemPrice?
        @Named("serialNumbers")
        public var serialNumbers: [String]?
        public var customization: Amazon.SellingPartner.Orders.ItemCustomization?
        @Named("itemIdentifiers")
        public var itemIdentifiers: [Amazon.SellingPartner.Orders.ItemIdentifier]?

        public init(
            asin: String? = nil,
            title: String? = nil,
            sellerSku: String? = nil,
            harmonizedSystemCode: String? = nil,
            countryOfOrigin: String? = nil,
            condition: Amazon.SellingPartner.Orders.ItemCondition? = nil,
            price: Amazon.SellingPartner.Orders.ItemPrice? = nil,
            serialNumbers: [String]? = nil,
            customization: Amazon.SellingPartner.Orders.ItemCustomization? = nil,
            itemIdentifiers: [Amazon.SellingPartner.Orders.ItemIdentifier]? = nil
        ) {
            self.asin = asin
            self.title = title
            self.sellerSku = sellerSku
            self.harmonizedSystemCode = harmonizedSystemCode
            self.countryOfOrigin = countryOfOrigin
            self.condition = condition
            self.price = price
            self.serialNumbers = serialNumbers
            self.customization = customization
            self.itemIdentifiers = itemIdentifiers
        }
    }
}
