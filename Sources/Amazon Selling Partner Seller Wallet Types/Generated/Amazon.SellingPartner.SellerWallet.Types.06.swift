import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.SellerWallet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransactionInstrumentDetails: Hashable, Sendable, JSON.Coded {
        @Named("bankAccount")
        public var bankAccount: Amazon.SellingPartner.SellerWallet.BankAccount
        @Named("bankAccountNumber")
        public var bankAccountNumber: String
        @Named("accountHolderName")
        public var accountHolderName: String

        public init(bankAccount: Amazon.SellingPartner.SellerWallet.BankAccount, bankAccountNumber: String, accountHolderName: String) {
            self.bankAccount = bankAccount
            self.bankAccountNumber = bankAccountNumber
            self.accountHolderName = accountHolderName
        }
    }
}
