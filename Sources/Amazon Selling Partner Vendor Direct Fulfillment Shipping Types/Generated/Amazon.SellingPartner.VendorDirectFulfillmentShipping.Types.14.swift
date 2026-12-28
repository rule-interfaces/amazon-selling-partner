import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContainerLabelResponse: Hashable, Sendable, JSON.Coded {
        @Named("containerLabel")
        public var containerLabel: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ContainerLabel

        public init(containerLabel: Amazon.SellingPartner.VendorDirectFulfillmentShipping.ContainerLabel) {
            self.containerLabel = containerLabel
        }
    }
}
