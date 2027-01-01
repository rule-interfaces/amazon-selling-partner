import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomerInvoice: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        public var content: String

        public init(purchaseOrderNumber: String, content: String) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.content = content
        }
    }
}
