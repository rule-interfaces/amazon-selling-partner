import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScheduledPackageId: Hashable, Sendable, JSON.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String
        @Named("packageId")
        public var packageId: String?

        public init(amazonOrderId: String, packageId: String? = nil) {
            self.amazonOrderId = amazonOrderId
            self.packageId = packageId
        }
    }
}
