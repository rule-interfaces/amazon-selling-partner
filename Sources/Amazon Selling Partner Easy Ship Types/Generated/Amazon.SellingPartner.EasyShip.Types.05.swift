import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDetails: Hashable, Sendable, JSON.Coded {
        @Named("packageTimeSlot")
        public var packageTimeSlot: Amazon.SellingPartner.EasyShip.TimeSlot
        @Named("packageItems")
        public var packageItems: [Amazon.SellingPartner.EasyShip.Item]?
        @Named("packageIdentifier")
        public var packageIdentifier: String?

        public init(packageTimeSlot: Amazon.SellingPartner.EasyShip.TimeSlot, packageItems: [Amazon.SellingPartner.EasyShip.Item]? = nil, packageIdentifier: String? = nil) {
            self.packageTimeSlot = packageTimeSlot
            self.packageItems = packageItems
            self.packageIdentifier = packageIdentifier
        }
    }
}
