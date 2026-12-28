import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePackageDetails: Hashable, Sendable, JSON.Coded {
        @Named("scheduledPackageId")
        public var scheduledPackageId: Amazon.SellingPartner.EasyShip.ScheduledPackageId
        @Named("packageTimeSlot")
        public var packageTimeSlot: Amazon.SellingPartner.EasyShip.TimeSlot

        public init(scheduledPackageId: Amazon.SellingPartner.EasyShip.ScheduledPackageId, packageTimeSlot: Amazon.SellingPartner.EasyShip.TimeSlot) {
            self.scheduledPackageId = scheduledPackageId
            self.packageTimeSlot = packageTimeSlot
        }
    }
}
