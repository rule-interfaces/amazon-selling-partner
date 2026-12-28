import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fee: Hashable, Sendable, JSON.Coded {
        @Named("feeId")
        public var feeId: String
        @Named("feeType")
        public var feeType: Amazon.SellingPartner.SellerWallet.Fee.FeeType
        @Named("feeRateValue")
        public var feeRateValue: String
        @Named("feeAmount")
        public var feeAmount: Amazon.SellingPartner.SellerWallet.Currency

        public init(feeId: String, feeType: Amazon.SellingPartner.SellerWallet.Fee.FeeType, feeRateValue: String, feeAmount: Amazon.SellingPartner.SellerWallet.Currency) {
            self.feeId = feeId
            self.feeType = feeType
            self.feeRateValue = feeRateValue
            self.feeAmount = feeAmount
        }
    }
}

extension Amazon.SellingPartner.SellerWallet.Fee.FeeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MISCELLANEOUS_FEE": .miscellaneousFee
            case "TAX": .tax
            case "TRANSACTION_FEE": .transactionFee
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .miscellaneousFee: "MISCELLANEOUS_FEE"
        case .tax: "TAX"
        case .transactionFee: "TRANSACTION_FEE"
        case .other(let value): value
        }
    }
}

extension Amazon.SellingPartner.SellerWallet.Fee {
    public enum FeeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case miscellaneousFee
        case tax
        case transactionFee
        case other(String)
    }
}
