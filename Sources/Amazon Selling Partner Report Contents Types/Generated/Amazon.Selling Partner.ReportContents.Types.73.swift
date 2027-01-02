import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.ReportContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VendorCouponAsinDetails: Hashable, Sendable, JSON.Coded {
        public var asin: String
        @Named("discountType")
        public var discountType: Amazon.`Selling Partner`.ReportContents.VendorCouponAsinDetails.DiscountType
        @Named("discountAmount")
        public var discountAmount: JSON.Decimal

        public init(asin: String, discountType: Amazon.`Selling Partner`.ReportContents.VendorCouponAsinDetails.DiscountType, discountAmount: JSON.Decimal) {
            self.asin = asin
            self.discountType = discountType
            self.discountAmount = discountAmount
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorCouponAsinDetails.DiscountType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENT_OFF_LIST_PRICE": .percentOffListPrice
            case "AMOUNT_OFF_LIST_PRICE": .amountOffListPrice
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentOffListPrice: "PERCENT_OFF_LIST_PRICE"
        case .amountOffListPrice: "AMOUNT_OFF_LIST_PRICE"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.ReportContents.VendorCouponAsinDetails {
    public enum DiscountType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentOffListPrice
        case amountOffListPrice
        case other(String)
    }
}
