import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarrierDetails: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var code: String?
        public var phone: String?
        public var email: String?
        @Named("shipmentReferenceNumber")
        public var shipmentReferenceNumber: String?

        public init(name: String? = nil, code: String? = nil, phone: String? = nil, email: String? = nil, shipmentReferenceNumber: String? = nil) {
            self.name = name
            self.code = code
            self.phone = phone
            self.email = email
            self.shipmentReferenceNumber = shipmentReferenceNumber
        }
    }
}
