import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransferScheduleListing: Hashable, Sendable, JSON.Coded {
        @Named("transferSchedules")
        public var transferSchedules: [Amazon.SellingPartner.SellerWallet.TransferSchedule]
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(transferSchedules: [Amazon.SellingPartner.SellerWallet.TransferSchedule], nextPageToken: String? = nil) {
            self.transferSchedules = transferSchedules
            self.nextPageToken = nextPageToken
        }
    }
}
