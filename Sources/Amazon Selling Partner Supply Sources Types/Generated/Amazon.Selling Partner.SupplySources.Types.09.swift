import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationalConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("contactDetails")
        public var contactDetails: Amazon.`Selling Partner`.SupplySources.ContactDetails?
        @Named("throughputConfig")
        public var throughputConfig: Amazon.`Selling Partner`.SupplySources.ThroughputConfig?
        @Named("operatingHoursByDay")
        public var operatingHoursByDay: Amazon.`Selling Partner`.SupplySources.OperatingHoursByDay?
        @Named("handlingTime")
        public var handlingTime: Amazon.`Selling Partner`.SupplySources.Duration?

        public init(
            contactDetails: Amazon.`Selling Partner`.SupplySources.ContactDetails? = nil,
            throughputConfig: Amazon.`Selling Partner`.SupplySources.ThroughputConfig? = nil,
            operatingHoursByDay: Amazon.`Selling Partner`.SupplySources.OperatingHoursByDay? = nil,
            handlingTime: Amazon.`Selling Partner`.SupplySources.Duration? = nil
        ) {
            self.contactDetails = contactDetails
            self.throughputConfig = throughputConfig
            self.operatingHoursByDay = operatingHoursByDay
            self.handlingTime = handlingTime
        }
    }
}
