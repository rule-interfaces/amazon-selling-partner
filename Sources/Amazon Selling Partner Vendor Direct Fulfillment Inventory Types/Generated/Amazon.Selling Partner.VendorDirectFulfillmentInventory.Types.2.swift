public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentInventory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubmitInventoryUpdateResponse: Hashable, Sendable, JSON.Coded {
        public var payload: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.TransactionReference?
        public var errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Error]?

        public init(payload: Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.TransactionReference? = nil, errors: [Amazon.`Selling Partner`.VendorDirectFulfillmentInventory.Error]? = nil) {
            self.payload = payload
            self.errors = errors
        }
    }
}
