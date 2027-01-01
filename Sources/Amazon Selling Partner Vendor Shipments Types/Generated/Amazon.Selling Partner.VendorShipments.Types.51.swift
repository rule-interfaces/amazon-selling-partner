import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorDetails: Hashable, Sendable, JSON.Coded {
        @Named("sellingParty")
        public var sellingParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification?
        @Named("vendorShipmentIdentifier")
        public var vendorShipmentIdentifier: String?

        public init(sellingParty: Amazon.`Selling Partner`.VendorShipments.PartyIdentification? = nil, vendorShipmentIdentifier: String? = nil) {
            self.sellingParty = sellingParty
            self.vendorShipmentIdentifier = vendorShipmentIdentifier
        }
    }
}
