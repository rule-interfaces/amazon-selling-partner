public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorDirectFulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInventoryUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.SellingPartner.VendorDirectFulfillmentInventory.TransactionReference?
        public var errors: [Amazon.SellingPartner.VendorDirectFulfillmentInventory.Error]?

        public init(payload: Amazon.SellingPartner.VendorDirectFulfillmentInventory.TransactionReference? = nil, errors: [Amazon.SellingPartner.VendorDirectFulfillmentInventory.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
