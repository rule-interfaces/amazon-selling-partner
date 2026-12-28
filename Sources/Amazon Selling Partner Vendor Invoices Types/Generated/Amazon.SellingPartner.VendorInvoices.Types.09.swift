import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.VendorInvoices {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AllowanceDetails: Hashable, Sendable, JSON.Coded {
        public var type: Amazon.SellingPartner.VendorInvoices.AllowanceDetails.TypeValue
        @Named("allowanceAmount")
        public var allowanceAmount: Amazon.SellingPartner.VendorInvoices.Money
        public var description: String?
        @Named("taxDetails")
        public var taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]?

        public init(
            type: Amazon.SellingPartner.VendorInvoices.AllowanceDetails.TypeValue,
            allowanceAmount: Amazon.SellingPartner.VendorInvoices.Money,
            description: String? = nil,
            taxDetails: [Amazon.SellingPartner.VendorInvoices.TaxDetails]? = nil
        ) {
            self.type = type
            self.allowanceAmount = allowanceAmount
            self.description = description
            self.taxDetails = taxDetails
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.AllowanceDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Discount": .discount
            case "DiscountIncentive": .discountIncentive
            case "Defective": .defective
            case "Promotional": .promotional
            case "UnsaleableMerchandise": .unsaleableMerchandise
            case "Special": .special
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .discount: "Discount"
        case .discountIncentive: "DiscountIncentive"
        case .defective: "Defective"
        case .promotional: "Promotional"
        case .unsaleableMerchandise: "UnsaleableMerchandise"
        case .special: "Special"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.VendorInvoices.AllowanceDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case discount
        case discountIncentive
        case defective
        case promotional
        case unsaleableMerchandise
        case special
        case other(String)
    }
}
