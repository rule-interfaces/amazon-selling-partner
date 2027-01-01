import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.WarehousingAndDistribution {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShipmentLabels: Hashable, Sendable, JSON.Coded {
        @Named("labelStatus")
        public var labelStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels.LabelStatus
        @Named("labelDownloadURL")
        public var labelDownloadUrl: String?

        public init(labelStatus: Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels.LabelStatus, labelDownloadUrl: String? = nil) {
            self.labelStatus = labelStatus
            self.labelDownloadUrl = labelDownloadUrl
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels.LabelStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERATING": .generating
            case "GENERATED": .generated
            case "GENERATION_FAILED": .generationFailed
            case "NOT_READY": .notReady
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generating: "GENERATING"
        case .generated: "GENERATED"
        case .generationFailed: "GENERATION_FAILED"
        case .notReady: "NOT_READY"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.WarehousingAndDistribution.ShipmentLabels {
    public enum LabelStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generating
        case generated
        case generationFailed
        case notReady
        case other(String)
    }
}
