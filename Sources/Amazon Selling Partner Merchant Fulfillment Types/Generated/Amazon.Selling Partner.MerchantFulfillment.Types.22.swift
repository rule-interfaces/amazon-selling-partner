import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DangerousGoodsDetails: Hashable, Sendable, JSON.Coded {
        @Named("UnitedNationsRegulatoryId")
        public var unitedNationsRegulatoryId: String?
        @Named("TransportationRegulatoryClass")
        public var transportationRegulatoryClass: String?
        @Named("PackingGroup")
        public var packingGroup: Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails.PackingGroup?
        @Named("PackingInstruction")
        public var packingInstruction: Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails.PackingInstruction?

        public init(
            unitedNationsRegulatoryId: String? = nil,
            transportationRegulatoryClass: String? = nil,
            packingGroup: Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails.PackingGroup? = nil,
            packingInstruction: Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails.PackingInstruction? = nil
        ) {
            self.unitedNationsRegulatoryId = unitedNationsRegulatoryId
            self.transportationRegulatoryClass = transportationRegulatoryClass
            self.packingGroup = packingGroup
            self.packingInstruction = packingInstruction
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails.PackingGroup {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "I": .i
            case "II": .ii
            case "III": .iii
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .i: "I"
        case .ii: "II"
        case .iii: "III"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails.PackingInstruction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PI965_SECTION_IA": .pi965SectionIa
            case "PI965_SECTION_IB": .pi965SectionIb
            case "PI965_SECTION_II": .pi965SectionIi
            case "PI966_SECTION_I": .pi966SectionI
            case "PI966_SECTION_II": .pi966SectionIi
            case "PI967_SECTION_I": .pi967SectionI
            case "PI967_SECTION_II": .pi967SectionIi
            case "PI968_SECTION_IA": .pi968SectionIa
            case "PI968_SECTION_IB": .pi968SectionIb
            case "PI969_SECTION_I": .pi969SectionI
            case "PI969_SECTION_II": .pi969SectionIi
            case "PI970_SECTION_I": .pi970SectionI
            case "PI970_SECTION_II": .pi970SectionIi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pi965SectionIa: "PI965_SECTION_IA"
        case .pi965SectionIb: "PI965_SECTION_IB"
        case .pi965SectionIi: "PI965_SECTION_II"
        case .pi966SectionI: "PI966_SECTION_I"
        case .pi966SectionIi: "PI966_SECTION_II"
        case .pi967SectionI: "PI967_SECTION_I"
        case .pi967SectionIi: "PI967_SECTION_II"
        case .pi968SectionIa: "PI968_SECTION_IA"
        case .pi968SectionIb: "PI968_SECTION_IB"
        case .pi969SectionI: "PI969_SECTION_I"
        case .pi969SectionIi: "PI969_SECTION_II"
        case .pi970SectionI: "PI970_SECTION_I"
        case .pi970SectionIi: "PI970_SECTION_II"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails {
    public enum PackingGroup: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case i
        case ii
        case iii
        case other(String)
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.DangerousGoodsDetails {
    public enum PackingInstruction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pi965SectionIa
        case pi965SectionIb
        case pi965SectionIi
        case pi966SectionI
        case pi966SectionIi
        case pi967SectionI
        case pi967SectionIi
        case pi968SectionIa
        case pi968SectionIb
        case pi969SectionI
        case pi969SectionIi
        case pi970SectionI
        case pi970SectionIi
        case other(String)
    }
}
