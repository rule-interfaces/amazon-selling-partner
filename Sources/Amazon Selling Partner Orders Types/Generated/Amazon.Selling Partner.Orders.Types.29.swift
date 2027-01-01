import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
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
        public var condition: Amazon.`Selling Partner`.Orders.ItemCondition?
        public var price: Amazon.`Selling Partner`.Orders.ItemPrice?
        @Named("serialNumbers")
        public var serialNumbers: [String]?
        public var customization: Amazon.`Selling Partner`.Orders.ItemCustomization?
        @Named("itemIdentifiers")
        public var itemIdentifiers: [Amazon.`Selling Partner`.Orders.ItemIdentifier]?

        public init(
            asin: String? = nil,
            title: String? = nil,
            sellerSku: String? = nil,
            harmonizedSystemCode: String? = nil,
            countryOfOrigin: String? = nil,
            condition: Amazon.`Selling Partner`.Orders.ItemCondition? = nil,
            price: Amazon.`Selling Partner`.Orders.ItemPrice? = nil,
            serialNumbers: [String]? = nil,
            customization: Amazon.`Selling Partner`.Orders.ItemCustomization? = nil,
            itemIdentifiers: [Amazon.`Selling Partner`.Orders.ItemIdentifier]? = nil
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
