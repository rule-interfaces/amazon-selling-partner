import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.EasyShip {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatePackageDetails: Hashable, Sendable, JSON.Coded {
        @Named("scheduledPackageId")
        public var scheduledPackageId: Amazon.`Selling Partner`.EasyShip.ScheduledPackageId
        @Named("packageTimeSlot")
        public var packageTimeSlot: Amazon.`Selling Partner`.EasyShip.TimeSlot

        public init(scheduledPackageId: Amazon.`Selling Partner`.EasyShip.ScheduledPackageId, packageTimeSlot: Amazon.`Selling Partner`.EasyShip.TimeSlot) {
            self.scheduledPackageId = scheduledPackageId
            self.packageTimeSlot = packageTimeSlot
        }
    }
}
