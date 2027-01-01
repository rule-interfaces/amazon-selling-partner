import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabelList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Pagination?
        @Named("shippingLabels")
        public var shippingLabels: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel]?

        public init(
            pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.Pagination? = nil,
            shippingLabels: [Amazon.`Selling Partner`.VendorDirectFulfillmentShipping.ShippingLabel]? = nil
        ) {
            self.pagination = pagination
            self.shippingLabels = shippingLabels
        }
    }
}
