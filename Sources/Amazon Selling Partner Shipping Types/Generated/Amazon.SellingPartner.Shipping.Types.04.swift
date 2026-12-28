import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Shipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Container: Hashable, Sendable, JSON.Coded {
        @Named("containerReferenceId")
        public var containerReferenceId: String
        public var value: Amazon.SellingPartner.Shipping.Currency
        public var dimensions: Amazon.SellingPartner.Shipping.Dimensions
        public var items: [Amazon.SellingPartner.Shipping.ContainerItem]
        public var weight: Amazon.SellingPartner.Shipping.Weight
        @Named("containerType")
        public var containerType: String?

        public init(
            containerReferenceId: String,
            value: Amazon.SellingPartner.Shipping.Currency,
            dimensions: Amazon.SellingPartner.Shipping.Dimensions,
            items: [Amazon.SellingPartner.Shipping.ContainerItem],
            weight: Amazon.SellingPartner.Shipping.Weight,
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
