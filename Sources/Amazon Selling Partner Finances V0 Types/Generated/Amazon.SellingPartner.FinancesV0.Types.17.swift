import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DebtRecoveryEvent: Hashable, Sendable, JSON.Coded {
        @Named("DebtRecoveryType")
        public var debtRecoveryType: String?
        @Named("RecoveryAmount")
        public var recoveryAmount: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("OverPaymentCredit")
        public var overPaymentCredit: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("DebtRecoveryItemList")
        public var debtRecoveryItemList: [Amazon.SellingPartner.FinancesV0.DebtRecoveryItem]?
        @Named("ChargeInstrumentList")
        public var chargeInstrumentList: [Amazon.SellingPartner.FinancesV0.ChargeInstrument]?

        public init(
            debtRecoveryType: String? = nil,
            recoveryAmount: Amazon.SellingPartner.FinancesV0.Currency? = nil,
            overPaymentCredit: Amazon.SellingPartner.FinancesV0.Currency? = nil,
            debtRecoveryItemList: [Amazon.SellingPartner.FinancesV0.DebtRecoveryItem]? = nil,
            chargeInstrumentList: [Amazon.SellingPartner.FinancesV0.ChargeInstrument]? = nil
        ) {
            self.debtRecoveryType = debtRecoveryType
            self.recoveryAmount = recoveryAmount
            self.overPaymentCredit = overPaymentCredit
            self.debtRecoveryItemList = debtRecoveryItemList
            self.chargeInstrumentList = chargeInstrumentList
        }
    }
}
