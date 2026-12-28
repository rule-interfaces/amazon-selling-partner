import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransportationLabels: Hashable, Sendable, JSON.Coded {
        public var pagination: Amazon.SellingPartner.VendorShipments.Pagination?
        @Named("transportLabels")
        public var transportLabels: [Amazon.SellingPartner.VendorShipments.TransportLabel]?

        public init(pagination: Amazon.SellingPartner.VendorShipments.Pagination? = nil, transportLabels: [Amazon.SellingPartner.VendorShipments.TransportLabel]? = nil) {
            self.pagination = pagination
            self.transportLabels = transportLabels
        }
    }
}
