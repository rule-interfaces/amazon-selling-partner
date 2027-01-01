import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FxRateDetails: Hashable, Sendable, JSON.Coded {
        @Named("fxRateId")
        public var fxRateId: String
        @Named("baseRate")
        public var baseRate: JSON.Decimal
        @Named("effectiveFxRate")
        public var effectiveFxRate: JSON.Decimal
        @Named("rateDirection")
        public var rateDirection: Amazon.`Selling Partner`.SellerWallet.FxRateDetails.RateDirection

        public init(fxRateId: String, baseRate: JSON.Decimal, effectiveFxRate: JSON.Decimal, rateDirection: Amazon.`Selling Partner`.SellerWallet.FxRateDetails.RateDirection) {
            self.fxRateId = fxRateId
            self.baseRate = baseRate
            self.effectiveFxRate = effectiveFxRate
            self.rateDirection = rateDirection
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.FxRateDetails.RateDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BUY": .buy
            case "SELL": .sell
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .buy: "BUY"
        case .sell: "SELL"
        case .other(let value): value
        }
    }
}

extension Amazon.`Selling Partner`.SellerWallet.FxRateDetails {
    public enum RateDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case buy
        case sell
        case other(String)
    }
}
