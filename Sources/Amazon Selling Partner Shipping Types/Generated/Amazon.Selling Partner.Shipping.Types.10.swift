public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ContainerSpecification: Hashable, Sendable, JSON.Coded {
        public var dimensions: Amazon.`Selling Partner`.Shipping.Dimensions
        public var weight: Amazon.`Selling Partner`.Shipping.Weight

        public init(dimensions: Amazon.`Selling Partner`.Shipping.Dimensions, weight: Amazon.`Selling Partner`.Shipping.Weight) {
            self.dimensions = dimensions
            self.weight = weight
        }
    }
}
