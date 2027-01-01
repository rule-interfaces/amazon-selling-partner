import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TradeInProduct: Hashable, Sendable, JSON.Coded {
        @Named("itemIdentifiers")
        public var itemIdentifiers: [Amazon.`Selling Partner`.Orders.ItemIdentifier]?
        public var brand: String?
        @Named("modelName")
        public var modelName: String?
        @Named("modelYear")
        public var modelYear: String?
        @Named("modelVariant")
        public var modelVariant: String?

        public init(itemIdentifiers: [Amazon.`Selling Partner`.Orders.ItemIdentifier]? = nil, brand: String? = nil, modelName: String? = nil, modelYear: String? = nil, modelVariant: String? = nil) {
            self.itemIdentifiers = itemIdentifiers
            self.brand = brand
            self.modelName = modelName
            self.modelYear = modelYear
            self.modelVariant = modelVariant
        }
    }
}
