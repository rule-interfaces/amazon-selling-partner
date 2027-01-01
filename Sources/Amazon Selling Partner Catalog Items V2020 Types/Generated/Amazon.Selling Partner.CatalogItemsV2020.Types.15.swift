public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.CatalogItemsV2020 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemImage: Hashable, Sendable, JSON.Coded {
        public var variant: Amazon.`Selling Partner`.CatalogItemsV2020.ItemImage.Variant
        public var link: String
        public var height: Int64
        public var width: Int64

        public init(variant: Amazon.`Selling Partner`.CatalogItemsV2020.ItemImage.Variant, link: String, height: Int64, width: Int64) {
            self.variant = variant
            self.link = link
            self.height = height
            self.width = width
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.ItemImage.Variant {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MAIN": .main
            case "PT01": .pt01
            case "PT02": .pt02
            case "PT03": .pt03
            case "PT04": .pt04
            case "PT05": .pt05
            case "PT06": .pt06
            case "PT07": .pt07
            case "PT08": .pt08
            case "SWCH": .swch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .main: "MAIN"
        case .pt01: "PT01"
        case .pt02: "PT02"
        case .pt03: "PT03"
        case .pt04: "PT04"
        case .pt05: "PT05"
        case .pt06: "PT06"
        case .pt07: "PT07"
        case .pt08: "PT08"
        case .swch: "SWCH"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.CatalogItemsV2020.ItemImage {
    public enum Variant: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case main
        case pt01
        case pt02
        case pt03
        case pt04
        case pt05
        case pt06
        case pt07
        case pt08
        case swch
        case other(String)
    }
}
