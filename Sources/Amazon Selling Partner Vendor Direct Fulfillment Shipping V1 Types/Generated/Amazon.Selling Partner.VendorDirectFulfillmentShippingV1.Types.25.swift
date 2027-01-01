import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackingSlip: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String
        public var content: String
        @Named("contentType")
        public var contentType: String?

        public init(purchaseOrderNumber: String, content: String, contentType: String? = nil) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.content = content
            self.contentType = contentType
        }
    }
}
