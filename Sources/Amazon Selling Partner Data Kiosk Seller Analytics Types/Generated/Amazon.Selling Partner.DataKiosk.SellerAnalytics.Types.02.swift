public import JSON

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics {
    public enum AmazonAccountTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case merchant
        case partnerAccount
        case vendorGroup
        case other(String)
    }
}

extension Amazon.`Selling Partner`.DataKiosk.SellerAnalytics.AmazonAccountTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MERCHANT": .merchant
            case "PARTNER_ACCOUNT": .partnerAccount
            case "VENDOR_GROUP": .vendorGroup
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .merchant: "MERCHANT"
        case .partnerAccount: "PARTNER_ACCOUNT"
        case .vendorGroup: "VENDOR_GROUP"
        case .other(let value): value
        }
    }
}
