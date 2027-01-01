public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var height: Amazon.`Selling Partner`.CatalogItems.Dimension?
        public var length: Amazon.`Selling Partner`.CatalogItems.Dimension?
        public var weight: Amazon.`Selling Partner`.CatalogItems.Dimension?
        public var width: Amazon.`Selling Partner`.CatalogItems.Dimension?

        public init(
            height: Amazon.`Selling Partner`.CatalogItems.Dimension? = nil,
            length: Amazon.`Selling Partner`.CatalogItems.Dimension? = nil,
            weight: Amazon.`Selling Partner`.CatalogItems.Dimension? = nil,
            width: Amazon.`Selling Partner`.CatalogItems.Dimension? = nil
        ) {
            self.height = height
            self.length = length
            self.weight = weight
            self.width = width
        }
    }
}
