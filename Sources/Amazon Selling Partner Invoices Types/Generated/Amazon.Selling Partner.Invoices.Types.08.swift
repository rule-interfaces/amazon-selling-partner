import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Invoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CarrierDetailsContext: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var address: String?
        @Named("contextType")
        public var contextType: String?
        @Named("federalTaxId")
        public var federalTaxId: String?
        @Named("regionCode")
        public var regionCode: String?
        @Named("regionTaxId")
        public var regionTaxId: String?
        @Named("vehicleLicensePlate")
        public var vehicleLicensePlate: String?
        @Named("vehicleRegistrationRegionCode")
        public var vehicleRegistrationRegionCode: String?

        public init(
            name: String? = nil,
            address: String? = nil,
            contextType: String? = nil,
            federalTaxId: String? = nil,
            regionCode: String? = nil,
            regionTaxId: String? = nil,
            vehicleLicensePlate: String? = nil,
            vehicleRegistrationRegionCode: String? = nil
        ) {
            self.name = name
            self.address = address
            self.contextType = contextType
            self.federalTaxId = federalTaxId
            self.regionCode = regionCode
            self.regionTaxId = regionTaxId
            self.vehicleLicensePlate = vehicleLicensePlate
            self.vehicleRegistrationRegionCode = vehicleRegistrationRegionCode
        }
    }
}
