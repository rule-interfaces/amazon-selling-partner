import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.VendorShipments {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegulationReferences: Hashable, Sendable, JSON.Coded {
        @Named("dueDiligenceReference")
        public var dueDiligenceReference: String?
        @Named("dueDiligenceVerification")
        public var dueDiligenceVerification: String?
        @Named("dueDiligenceInformation")
        public var dueDiligenceInformation: String?
        @Named("dueDiligenceExemptionCode")
        public var dueDiligenceExemptionCode: String?

        public init(dueDiligenceReference: String? = nil, dueDiligenceVerification: String? = nil, dueDiligenceInformation: String? = nil, dueDiligenceExemptionCode: String? = nil) {
            self.dueDiligenceReference = dueDiligenceReference
            self.dueDiligenceVerification = dueDiligenceVerification
            self.dueDiligenceInformation = dueDiligenceInformation
            self.dueDiligenceExemptionCode = dueDiligenceExemptionCode
        }
    }
}
