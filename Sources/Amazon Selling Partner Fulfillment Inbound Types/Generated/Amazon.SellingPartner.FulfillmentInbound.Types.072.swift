import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FulfillmentInbound {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dates: Hashable, Sendable, JSON.Coded {
        @Named("readyToShipWindow")
        public var readyToShipWindow: Amazon.SellingPartner.FulfillmentInbound.Window?

        public init(readyToShipWindow: Amazon.SellingPartner.FulfillmentInbound.Window? = nil) {
            self.readyToShipWindow = readyToShipWindow
        }
    }
}
