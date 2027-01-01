public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Route: Hashable, Sendable, JSON.Coded {
        public var stops: [Amazon.`Selling Partner`.VendorShipments.Stop]

        public init(stops: [Amazon.`Selling Partner`.VendorShipments.Stop]) {
            self.stops = stops
        }
    }
}
