import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dates: Hashable, Sendable, JSON.Coded {
        @Named("readyToShipWindow")
        public var readyToShipWindow: Amazon.`Selling Partner`.FulfillmentInbound.Window?

        public init(readyToShipWindow: Amazon.`Selling Partner`.FulfillmentInbound.Window? = nil) {
            self.readyToShipWindow = readyToShipWindow
        }
    }
}
