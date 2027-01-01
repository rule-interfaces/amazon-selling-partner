import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRatePreview: Hashable, Sendable, JSON.Coded {
        @Named("baseAmount")
        public var baseAmount: Amazon.`Selling Partner`.SellerWallet.Currency
        @Named("fxRateDetails")
        public var fxRateDetails: Amazon.`Selling Partner`.SellerWallet.FxRateDetails
        @Named("transferAmount")
        public var transferAmount: Amazon.`Selling Partner`.SellerWallet.Currency
        public var fees: [Amazon.`Selling Partner`.SellerWallet.Fee]

        public init(
            baseAmount: Amazon.`Selling Partner`.SellerWallet.Currency,
            fxRateDetails: Amazon.`Selling Partner`.SellerWallet.FxRateDetails,
            transferAmount: Amazon.`Selling Partner`.SellerWallet.Currency,
            fees: [Amazon.`Selling Partner`.SellerWallet.Fee]
        ) {
            self.baseAmount = baseAmount
            self.fxRateDetails = fxRateDetails
            self.transferAmount = transferAmount
            self.fees = fees
        }
    }
}
