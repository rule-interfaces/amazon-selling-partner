public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatingHoursByDay: Hashable, Sendable, JSON.Coded {
        public var monday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]?
        public var tuesday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]?
        public var wednesday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]?
        public var thursday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]?
        public var friday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]?
        public var saturday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]?
        public var sunday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]?

        public init(
            monday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]? = nil,
            tuesday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]? = nil,
            wednesday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]? = nil,
            thursday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]? = nil,
            friday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]? = nil,
            saturday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]? = nil,
            sunday: [Amazon.`Selling Partner`.SupplySources.OperatingHour]? = nil
        ) {
            self.monday = monday
            self.tuesday = tuesday
            self.wednesday = wednesday
            self.thursday = thursday
            self.friday = friday
            self.saturday = saturday
            self.sunday = sunday
        }
    }
}
