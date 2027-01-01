import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.MerchantFulfillment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PackageDimensions: Hashable, Sendable, JSON.Coded {
        @Named("Length")
        public var length: Double?
        @Named("Width")
        public var width: Double?
        @Named("Height")
        public var height: Double?
        @Named("Unit")
        public var unit: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions.Unit?
        @Named("PredefinedPackageDimensions")
        public var predefinedPackageDimensions: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions.PredefinedPackageDimensions?

        public init(
            length: Double? = nil,
            width: Double? = nil,
            height: Double? = nil,
            unit: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions.Unit? = nil,
            predefinedPackageDimensions: Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions.PredefinedPackageDimensions? = nil
        ) {
            self.length = length
            self.width = width
            self.height = height
            self.unit = unit
            self.predefinedPackageDimensions = predefinedPackageDimensions
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions.Unit {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inches": .inches
            case "centimeters": .centimeters
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inches: "inches"
        case .centimeters: "centimeters"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions.PredefinedPackageDimensions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FedEx_Box_10kg": .fedExBox10Kg
            case "FedEx_Box_25kg": .fedExBox25Kg
            case "FedEx_Box_Extra_Large_1": .fedExBoxExtraLarge1
            case "FedEx_Box_Extra_Large_2": .fedExBoxExtraLarge2
            case "FedEx_Box_Large_1": .fedExBoxLarge1
            case "FedEx_Box_Large_2": .fedExBoxLarge2
            case "FedEx_Box_Medium_1": .fedExBoxMedium1
            case "FedEx_Box_Medium_2": .fedExBoxMedium2
            case "FedEx_Box_Small_1": .fedExBoxSmall1
            case "FedEx_Box_Small_2": .fedExBoxSmall2
            case "FedEx_Envelope": .fedExEnvelope
            case "FedEx_Padded_Pak": .fedExPaddedPak
            case "FedEx_Pak_1": .fedExPak1
            case "FedEx_Pak_2": .fedExPak2
            case "FedEx_Tube": .fedExTube
            case "FedEx_XL_Pak": .fedExXlPak
            case "UPS_Box_10kg": .upsBox10Kg
            case "UPS_Box_25kg": .upsBox25Kg
            case "UPS_Express_Box": .upsExpressBox
            case "UPS_Express_Box_Large": .upsExpressBoxLarge
            case "UPS_Express_Box_Medium": .upsExpressBoxMedium
            case "UPS_Express_Box_Small": .upsExpressBoxSmall
            case "UPS_Express_Envelope": .upsExpressEnvelope
            case "UPS_Express_Hard_Pak": .upsExpressHardPak
            case "UPS_Express_Legal_Envelope": .upsExpressLegalEnvelope
            case "UPS_Express_Pak": .upsExpressPak
            case "UPS_Express_Tube": .upsExpressTube
            case "UPS_Laboratory_Pak": .upsLaboratoryPak
            case "UPS_Pad_Pak": .upsPadPak
            case "UPS_Pallet": .upsPallet
            case "USPS_Card": .uspsCard
            case "USPS_Flat": .uspsFlat
            case "USPS_FlatRateCardboardEnvelope": .uspsFlatRateCardboardEnvelope
            case "USPS_FlatRateEnvelope": .uspsFlatRateEnvelope
            case "USPS_FlatRateGiftCardEnvelope": .uspsFlatRateGiftCardEnvelope
            case "USPS_FlatRateLegalEnvelope": .uspsFlatRateLegalEnvelope
            case "USPS_FlatRatePaddedEnvelope": .uspsFlatRatePaddedEnvelope
            case "USPS_FlatRateWindowEnvelope": .uspsFlatRateWindowEnvelope
            case "USPS_LargeFlatRateBoardGameBox": .uspsLargeFlatRateBoardGameBox
            case "USPS_LargeFlatRateBox": .uspsLargeFlatRateBox
            case "USPS_Letter": .uspsLetter
            case "USPS_MediumFlatRateBox1": .uspsMediumFlatRateBox1
            case "USPS_MediumFlatRateBox2": .uspsMediumFlatRateBox2
            case "USPS_RegionalRateBoxA1": .uspsRegionalRateBoxA1
            case "USPS_RegionalRateBoxA2": .uspsRegionalRateBoxA2
            case "USPS_RegionalRateBoxB1": .uspsRegionalRateBoxB1
            case "USPS_RegionalRateBoxB2": .uspsRegionalRateBoxB2
            case "USPS_RegionalRateBoxC": .uspsRegionalRateBoxC
            case "USPS_SmallFlatRateBox": .uspsSmallFlatRateBox
            case "USPS_SmallFlatRateEnvelope": .uspsSmallFlatRateEnvelope
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fedExBox10Kg: "FedEx_Box_10kg"
        case .fedExBox25Kg: "FedEx_Box_25kg"
        case .fedExBoxExtraLarge1: "FedEx_Box_Extra_Large_1"
        case .fedExBoxExtraLarge2: "FedEx_Box_Extra_Large_2"
        case .fedExBoxLarge1: "FedEx_Box_Large_1"
        case .fedExBoxLarge2: "FedEx_Box_Large_2"
        case .fedExBoxMedium1: "FedEx_Box_Medium_1"
        case .fedExBoxMedium2: "FedEx_Box_Medium_2"
        case .fedExBoxSmall1: "FedEx_Box_Small_1"
        case .fedExBoxSmall2: "FedEx_Box_Small_2"
        case .fedExEnvelope: "FedEx_Envelope"
        case .fedExPaddedPak: "FedEx_Padded_Pak"
        case .fedExPak1: "FedEx_Pak_1"
        case .fedExPak2: "FedEx_Pak_2"
        case .fedExTube: "FedEx_Tube"
        case .fedExXlPak: "FedEx_XL_Pak"
        case .upsBox10Kg: "UPS_Box_10kg"
        case .upsBox25Kg: "UPS_Box_25kg"
        case .upsExpressBox: "UPS_Express_Box"
        case .upsExpressBoxLarge: "UPS_Express_Box_Large"
        case .upsExpressBoxMedium: "UPS_Express_Box_Medium"
        case .upsExpressBoxSmall: "UPS_Express_Box_Small"
        case .upsExpressEnvelope: "UPS_Express_Envelope"
        case .upsExpressHardPak: "UPS_Express_Hard_Pak"
        case .upsExpressLegalEnvelope: "UPS_Express_Legal_Envelope"
        case .upsExpressPak: "UPS_Express_Pak"
        case .upsExpressTube: "UPS_Express_Tube"
        case .upsLaboratoryPak: "UPS_Laboratory_Pak"
        case .upsPadPak: "UPS_Pad_Pak"
        case .upsPallet: "UPS_Pallet"
        case .uspsCard: "USPS_Card"
        case .uspsFlat: "USPS_Flat"
        case .uspsFlatRateCardboardEnvelope: "USPS_FlatRateCardboardEnvelope"
        case .uspsFlatRateEnvelope: "USPS_FlatRateEnvelope"
        case .uspsFlatRateGiftCardEnvelope: "USPS_FlatRateGiftCardEnvelope"
        case .uspsFlatRateLegalEnvelope: "USPS_FlatRateLegalEnvelope"
        case .uspsFlatRatePaddedEnvelope: "USPS_FlatRatePaddedEnvelope"
        case .uspsFlatRateWindowEnvelope: "USPS_FlatRateWindowEnvelope"
        case .uspsLargeFlatRateBoardGameBox: "USPS_LargeFlatRateBoardGameBox"
        case .uspsLargeFlatRateBox: "USPS_LargeFlatRateBox"
        case .uspsLetter: "USPS_Letter"
        case .uspsMediumFlatRateBox1: "USPS_MediumFlatRateBox1"
        case .uspsMediumFlatRateBox2: "USPS_MediumFlatRateBox2"
        case .uspsRegionalRateBoxA1: "USPS_RegionalRateBoxA1"
        case .uspsRegionalRateBoxA2: "USPS_RegionalRateBoxA2"
        case .uspsRegionalRateBoxB1: "USPS_RegionalRateBoxB1"
        case .uspsRegionalRateBoxB2: "USPS_RegionalRateBoxB2"
        case .uspsRegionalRateBoxC: "USPS_RegionalRateBoxC"
        case .uspsSmallFlatRateBox: "USPS_SmallFlatRateBox"
        case .uspsSmallFlatRateEnvelope: "USPS_SmallFlatRateEnvelope"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions {
    public enum Unit: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inches
        case centimeters
        case other(String)
    }
}

extension Amazon.`Selling Partner`.MerchantFulfillment.PackageDimensions {
    public enum PredefinedPackageDimensions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fedExBox10Kg
        case fedExBox25Kg
        case fedExBoxExtraLarge1
        case fedExBoxExtraLarge2
        case fedExBoxLarge1
        case fedExBoxLarge2
        case fedExBoxMedium1
        case fedExBoxMedium2
        case fedExBoxSmall1
        case fedExBoxSmall2
        case fedExEnvelope
        case fedExPaddedPak
        case fedExPak1
        case fedExPak2
        case fedExTube
        case fedExXlPak
        case upsBox10Kg
        case upsBox25Kg
        case upsExpressBox
        case upsExpressBoxLarge
        case upsExpressBoxMedium
        case upsExpressBoxSmall
        case upsExpressEnvelope
        case upsExpressHardPak
        case upsExpressLegalEnvelope
        case upsExpressPak
        case upsExpressTube
        case upsLaboratoryPak
        case upsPadPak
        case upsPallet
        case uspsCard
        case uspsFlat
        case uspsFlatRateCardboardEnvelope
        case uspsFlatRateEnvelope
        case uspsFlatRateGiftCardEnvelope
        case uspsFlatRateLegalEnvelope
        case uspsFlatRatePaddedEnvelope
        case uspsFlatRateWindowEnvelope
        case uspsLargeFlatRateBoardGameBox
        case uspsLargeFlatRateBox
        case uspsLetter
        case uspsMediumFlatRateBox1
        case uspsMediumFlatRateBox2
        case uspsRegionalRateBoxA1
        case uspsRegionalRateBoxA2
        case uspsRegionalRateBoxB1
        case uspsRegionalRateBoxB2
        case uspsRegionalRateBoxC
        case uspsSmallFlatRateBox
        case uspsSmallFlatRateEnvelope
        case other(String)
    }
}
