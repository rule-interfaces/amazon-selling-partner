import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrderScheduleDetails: Hashable, Sendable, JSON.Coded {
        @Named("amazonOrderId")
        public var amazonOrderId: String
        @Named("packageDetails")
        public var packageDetails: Amazon.`Selling Partner`.EasyShip.PackageDetails?

        public init(amazonOrderId: String, packageDetails: Amazon.`Selling Partner`.EasyShip.PackageDetails? = nil) {
            self.amazonOrderId = amazonOrderId
            self.packageDetails = packageDetails
        }
    }
}
