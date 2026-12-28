public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var stops: [Amazon.SellingPartner.VendorShipments.Stop]

        public init(stops: [Amazon.SellingPartner.VendorShipments.Stop]) {
            self.stops = stops
        }
    }
}
