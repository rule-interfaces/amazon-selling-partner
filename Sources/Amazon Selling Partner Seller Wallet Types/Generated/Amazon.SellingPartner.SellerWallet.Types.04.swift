import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferRatePreview: Hashable, Sendable, JSON.Coded {
        @Named("baseAmount")
        public var baseAmount: Amazon.SellingPartner.SellerWallet.Currency
        @Named("fxRateDetails")
        public var fxRateDetails: Amazon.SellingPartner.SellerWallet.FxRateDetails
        @Named("transferAmount")
        public var transferAmount: Amazon.SellingPartner.SellerWallet.Currency
        public var fees: [Amazon.SellingPartner.SellerWallet.Fee]

        public init(
            baseAmount: Amazon.SellingPartner.SellerWallet.Currency,
            fxRateDetails: Amazon.SellingPartner.SellerWallet.FxRateDetails,
            transferAmount: Amazon.SellingPartner.SellerWallet.Currency,
            fees: [Amazon.SellingPartner.SellerWallet.Fee]
        ) {
            self.baseAmount = baseAmount
            self.fxRateDetails = fxRateDetails
            self.transferAmount = transferAmount
            self.fees = fees
        }
    }
}
