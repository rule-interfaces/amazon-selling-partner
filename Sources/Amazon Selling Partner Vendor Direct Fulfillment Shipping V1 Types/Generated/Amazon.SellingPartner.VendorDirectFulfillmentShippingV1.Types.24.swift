import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingSlipList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Pagination?
        @Named("packingSlips")
        public var packingSlips: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.PackingSlip]?

        public init(pagination: Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.Pagination? = nil, packingSlips: [Amazon.SellingPartner.VendorDirectFulfillmentShippingV1.PackingSlip]? = nil) {
            self.pagination = pagination
            self.packingSlips = packingSlips
        }
    }
}
