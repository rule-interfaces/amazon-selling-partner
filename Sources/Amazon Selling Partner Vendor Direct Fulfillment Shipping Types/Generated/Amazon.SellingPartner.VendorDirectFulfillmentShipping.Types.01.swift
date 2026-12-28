import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingLabelList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Pagination?
        @Named("shippingLabels")
        public var shippingLabels: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShippingLabel]?

        public init(pagination: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Pagination? = nil, shippingLabels: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.ShippingLabel]? = nil) {
            self.pagination = pagination
            self.shippingLabels = shippingLabels
        }
    }
}
