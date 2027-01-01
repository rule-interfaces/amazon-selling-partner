import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorDirectFulfillmentShipping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Package: Hashable, Sendable, JSON.Coded {
        @Named("packageTrackingNumber")
        public var packageTrackingNumber: String

        public init(packageTrackingNumber: String) {
            self.packageTrackingNumber = packageTrackingNumber
        }
    }
}
