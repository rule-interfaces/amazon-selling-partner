import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentOutboundV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockerDetails: Hashable, Sendable, JSON.Coded {
        @Named("lockerNumber")
        public var lockerNumber: String?
        @Named("lockerAccessCode")
        public var lockerAccessCode: String?

        public init(lockerNumber: String? = nil, lockerAccessCode: String? = nil) {
            self.lockerNumber = lockerNumber
            self.lockerAccessCode = lockerAccessCode
        }
    }
}
