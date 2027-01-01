import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DebtRecoveryEvent: Hashable, Sendable, JSON.Coded {
        @Named("DebtRecoveryType")
        public var debtRecoveryType: String?
        @Named("RecoveryAmount")
        public var recoveryAmount: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("OverPaymentCredit")
        public var overPaymentCredit: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("DebtRecoveryItemList")
        public var debtRecoveryItemList: [Amazon.`Selling Partner`.FinancesV0.DebtRecoveryItem]?
        @Named("ChargeInstrumentList")
        public var chargeInstrumentList: [Amazon.`Selling Partner`.FinancesV0.ChargeInstrument]?

        public init(
            debtRecoveryType: String? = nil,
            recoveryAmount: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            overPaymentCredit: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            debtRecoveryItemList: [Amazon.`Selling Partner`.FinancesV0.DebtRecoveryItem]? = nil,
            chargeInstrumentList: [Amazon.`Selling Partner`.FinancesV0.ChargeInstrument]? = nil
        ) {
            self.debtRecoveryType = debtRecoveryType
            self.recoveryAmount = recoveryAmount
            self.overPaymentCredit = overPaymentCredit
            self.debtRecoveryItemList = debtRecoveryItemList
            self.chargeInstrumentList = chargeInstrumentList
        }
    }
}
