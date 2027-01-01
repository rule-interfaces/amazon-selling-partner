import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShippingV1 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LabelData: Hashable, Sendable, JSON.Coded {
        public var content: String
        @Named("packageIdentifier")
        public var packageIdentifier: String?
        @Named("trackingNumber")
        public var trackingNumber: String?
        @Named("shipMethod")
        public var shipMethod: String?
        @Named("shipMethodName")
        public var shipMethodName: String?

        public init(content: String, packageIdentifier: String? = nil, trackingNumber: String? = nil, shipMethod: String? = nil, shipMethodName: String? = nil) {
            self.content = content
            self.packageIdentifier = packageIdentifier
            self.trackingNumber = trackingNumber
            self.shipMethod = shipMethod
            self.shipMethodName = shipMethodName
        }
    }
}
