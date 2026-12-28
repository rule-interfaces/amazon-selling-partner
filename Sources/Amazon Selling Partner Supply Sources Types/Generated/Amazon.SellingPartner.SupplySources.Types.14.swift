public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperatingHoursByDay: Hashable, Sendable, JSON.Coded {
        public var monday: [Amazon.SellingPartner.SupplySources.OperatingHour]?
        public var tuesday: [Amazon.SellingPartner.SupplySources.OperatingHour]?
        public var wednesday: [Amazon.SellingPartner.SupplySources.OperatingHour]?
        public var thursday: [Amazon.SellingPartner.SupplySources.OperatingHour]?
        public var friday: [Amazon.SellingPartner.SupplySources.OperatingHour]?
        public var saturday: [Amazon.SellingPartner.SupplySources.OperatingHour]?
        public var sunday: [Amazon.SellingPartner.SupplySources.OperatingHour]?

        public init(
            monday: [Amazon.SellingPartner.SupplySources.OperatingHour]? = nil,
            tuesday: [Amazon.SellingPartner.SupplySources.OperatingHour]? = nil,
            wednesday: [Amazon.SellingPartner.SupplySources.OperatingHour]? = nil,
            thursday: [Amazon.SellingPartner.SupplySources.OperatingHour]? = nil,
            friday: [Amazon.SellingPartner.SupplySources.OperatingHour]? = nil,
            saturday: [Amazon.SellingPartner.SupplySources.OperatingHour]? = nil,
            sunday: [Amazon.SellingPartner.SupplySources.OperatingHour]? = nil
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
