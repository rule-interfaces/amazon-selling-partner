public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DistributionPackage: Hashable, Sendable, JSON.Coded {
        public var contents: Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageContents
        public var measurements: Amazon.SellingPartner.WarehousingAndDistribution.MeasurementData
        public var type: Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackage.TypeValue

        public init(
            contents: Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackageContents,
            measurements: Amazon.SellingPartner.WarehousingAndDistribution.MeasurementData,
            type: Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackage.TypeValue
        ) {
            self.contents = contents
            self.measurements = measurements
            self.type = type
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackage.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CASE": .`case`
            case "PALLET": .pallet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`case`: "CASE"
        case .pallet: "PALLET"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.WarehousingAndDistribution.DistributionPackage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `case`
        case pallet
        case other(String)
    }
}
