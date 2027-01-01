import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDetails: Hashable, Sendable, JSON.Coded {
        @Named("packageTimeSlot")
        public var packageTimeSlot: Amazon.`Selling Partner`.EasyShip.TimeSlot
        @Named("packageItems")
        public var packageItems: [Amazon.`Selling Partner`.EasyShip.Item]?
        @Named("packageIdentifier")
        public var packageIdentifier: String?

        public init(packageTimeSlot: Amazon.`Selling Partner`.EasyShip.TimeSlot, packageItems: [Amazon.`Selling Partner`.EasyShip.Item]? = nil, packageIdentifier: String? = nil) {
            self.packageTimeSlot = packageTimeSlot
            self.packageItems = packageItems
            self.packageIdentifier = packageIdentifier
        }
    }
}
