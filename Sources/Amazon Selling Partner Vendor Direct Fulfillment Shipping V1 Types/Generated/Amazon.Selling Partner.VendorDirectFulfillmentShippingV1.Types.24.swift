import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingSlipList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Pagination?
        @Named("packingSlips")
        public var packingSlips: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PackingSlip]?

        public init(
            pagination: Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.Pagination? = nil,
            packingSlips: [Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1.PackingSlip]? = nil
        ) {
            self.pagination = pagination
            self.packingSlips = packingSlips
        }
    }
}
