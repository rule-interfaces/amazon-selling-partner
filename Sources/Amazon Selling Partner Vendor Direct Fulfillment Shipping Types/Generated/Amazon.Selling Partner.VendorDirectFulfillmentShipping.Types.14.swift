import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateContainerLabelResponse: Hashable, Sendable, JSON.Coded {
        @Named("containerLabel")
        public var containerLabel: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ContainerLabel

        public init(containerLabel: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ContainerLabel) {
            self.containerLabel = containerLabel
        }
    }
}
