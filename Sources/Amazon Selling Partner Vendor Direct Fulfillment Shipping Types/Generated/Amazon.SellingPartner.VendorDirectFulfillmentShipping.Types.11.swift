import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingSlipList: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Pagination?
        @Named("packingSlips")
        public var packingSlips: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.PackingSlip]?

        public init(pagination: Amazon.SellingPartner.VendorDirectFulfillmentShipping.Pagination? = nil, packingSlips: [Amazon.SellingPartner.VendorDirectFulfillmentShipping.PackingSlip]? = nil) {
            self.pagination = pagination
            self.packingSlips = packingSlips
        }
    }
}
