import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SupplySources {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OperationalConfiguration: Hashable, Sendable, JSON.Coded {
        @Named("contactDetails")
        public var contactDetails: Amazon.SellingPartner.SupplySources.ContactDetails?
        @Named("throughputConfig")
        public var throughputConfig: Amazon.SellingPartner.SupplySources.ThroughputConfig?
        @Named("operatingHoursByDay")
        public var operatingHoursByDay: Amazon.SellingPartner.SupplySources.OperatingHoursByDay?
        @Named("handlingTime")
        public var handlingTime: Amazon.SellingPartner.SupplySources.Duration?

        public init(
            contactDetails: Amazon.SellingPartner.SupplySources.ContactDetails? = nil,
            throughputConfig: Amazon.SellingPartner.SupplySources.ThroughputConfig? = nil,
            operatingHoursByDay: Amazon.SellingPartner.SupplySources.OperatingHoursByDay? = nil,
            handlingTime: Amazon.SellingPartner.SupplySources.Duration? = nil
        ) {
            self.contactDetails = contactDetails
            self.throughputConfig = throughputConfig
            self.operatingHoursByDay = operatingHoursByDay
            self.handlingTime = handlingTime
        }
    }
}
