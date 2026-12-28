import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorDetails: Hashable, Sendable, JSON.Coded {
        @Named("sellingParty")
        public var sellingParty: Amazon.SellingPartner.VendorShipments.PartyIdentification?
        @Named("vendorShipmentIdentifier")
        public var vendorShipmentIdentifier: String?

        public init(sellingParty: Amazon.SellingPartner.VendorShipments.PartyIdentification? = nil, vendorShipmentIdentifier: String? = nil) {
            self.sellingParty = sellingParty
            self.vendorShipmentIdentifier = vendorShipmentIdentifier
        }
    }
}
