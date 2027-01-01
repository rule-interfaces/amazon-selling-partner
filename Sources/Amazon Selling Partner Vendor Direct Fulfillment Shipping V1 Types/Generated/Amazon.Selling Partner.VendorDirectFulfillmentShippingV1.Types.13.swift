import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabelList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Pagination?
        @Named("shippingLabels")
        public var shippingLabels: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabel]?

        public init(
            pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Pagination? = nil,
            shippingLabels: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.ShippingLabel]? = nil
        ) {
            self.pagination = pagination
            self.shippingLabels = shippingLabels
        }
    }
}
