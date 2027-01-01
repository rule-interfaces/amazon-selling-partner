import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageItemDetails: Hashable, Sendable, JSON.Coded {
        @Named("purchaseOrderNumber")
        public var purchaseOrderNumber: String?
        @Named("lotNumber")
        public var lotNumber: String?
        public var expiry: Amazon.`Selling Partner`.VendorShipments.Expiry?

        public init(purchaseOrderNumber: String? = nil, lotNumber: String? = nil, expiry: Amazon.`Selling Partner`.VendorShipments.Expiry? = nil) {
            self.purchaseOrderNumber = purchaseOrderNumber
            self.lotNumber = lotNumber
            self.expiry = expiry
        }
    }
}
