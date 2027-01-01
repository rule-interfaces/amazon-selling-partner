import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Container: Hashable, Sendable, JSON.Coded {
        @Named("containerReferenceId")
        public var containerReferenceId: String
        public var value: Amazon.`Selling Partner`.Shipping.Currency
        public var dimensions: Amazon.`Selling Partner`.Shipping.Dimensions
        public var items: [Amazon.`Selling Partner`.Shipping.ContainerItem]
        public var weight: Amazon.`Selling Partner`.Shipping.Weight
        @Named("containerType")
        public var containerType: String?

        public init(
            containerReferenceId: String,
            value: Amazon.`Selling Partner`.Shipping.Currency,
            dimensions: Amazon.`Selling Partner`.Shipping.Dimensions,
            items: [Amazon.`Selling Partner`.Shipping.ContainerItem],
            weight: Amazon.`Selling Partner`.Shipping.Weight,
            containerType: String? = nil
        ) {
            self.containerReferenceId = containerReferenceId
            self.value = value
            self.dimensions = dimensions
            self.items = items
            self.weight = weight
            self.containerType = containerType
        }
    }
}
