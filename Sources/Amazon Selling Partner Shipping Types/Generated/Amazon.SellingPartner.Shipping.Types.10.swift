public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerSpecification: Hashable, Sendable, JSON.Coded {
        public var dimensions: Amazon.SellingPartner.Shipping.Dimensions
        public var weight: Amazon.SellingPartner.Shipping.Weight

        public init(dimensions: Amazon.SellingPartner.Shipping.Dimensions, weight: Amazon.SellingPartner.Shipping.Weight) {
            self.dimensions = dimensions
            self.weight = weight
        }
    }
}
