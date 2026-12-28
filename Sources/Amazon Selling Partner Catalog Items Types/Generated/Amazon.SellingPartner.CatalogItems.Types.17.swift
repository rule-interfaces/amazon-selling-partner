public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.CatalogItems {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dimensions: Hashable, Sendable, JSON.Coded {
        public var height: Amazon.SellingPartner.CatalogItems.Dimension?
        public var length: Amazon.SellingPartner.CatalogItems.Dimension?
        public var weight: Amazon.SellingPartner.CatalogItems.Dimension?
        public var width: Amazon.SellingPartner.CatalogItems.Dimension?

        public init(
            height: Amazon.SellingPartner.CatalogItems.Dimension? = nil,
            length: Amazon.SellingPartner.CatalogItems.Dimension? = nil,
            weight: Amazon.SellingPartner.CatalogItems.Dimension? = nil,
            width: Amazon.SellingPartner.CatalogItems.Dimension? = nil
        ) {
            self.height = height
            self.length = length
            self.weight = weight
            self.width = width
        }
    }
}
