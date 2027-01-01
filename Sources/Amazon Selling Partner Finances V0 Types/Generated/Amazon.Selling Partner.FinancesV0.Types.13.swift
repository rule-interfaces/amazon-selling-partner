public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.FinancesV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RentalTransactionEvent: Hashable, Sendable, JSON.Coded {
        @Named("AmazonOrderId")
        public var amazonOrderId: String?
        @Named("RentalEventType")
        public var rentalEventType: String?
        @Named("ExtensionLength")
        public var extensionLength: Int32?
        @Named("PostedDate")
        public var postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("RentalChargeList")
        public var rentalChargeList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]?
        @Named("RentalFeeList")
        public var rentalFeeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]?
        @Named("MarketplaceName")
        public var marketplaceName: String?
        @Named("RentalInitialValue")
        public var rentalInitialValue: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("RentalReimbursement")
        public var rentalReimbursement: Amazon.`Selling Partner`.FinancesV0.Currency?
        @Named("RentalTaxWithheldList")
        public var rentalTaxWithheldList: [Amazon.`Selling Partner`.FinancesV0.TaxWithheldComponent]?

        public init(
            amazonOrderId: String? = nil,
            rentalEventType: String? = nil,
            extensionLength: Int32? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rentalChargeList: [Amazon.`Selling Partner`.FinancesV0.ChargeComponent]? = nil,
            rentalFeeList: [Amazon.`Selling Partner`.FinancesV0.FeeComponent]? = nil,
            marketplaceName: String? = nil,
            rentalInitialValue: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            rentalReimbursement: Amazon.`Selling Partner`.FinancesV0.Currency? = nil,
            rentalTaxWithheldList: [Amazon.`Selling Partner`.FinancesV0.TaxWithheldComponent]? = nil
        ) {
            self.amazonOrderId = amazonOrderId
            self.rentalEventType = rentalEventType
            self.extensionLength = extensionLength
            self.postedDate = postedDate
            self.rentalChargeList = rentalChargeList
            self.rentalFeeList = rentalFeeList
            self.marketplaceName = marketplaceName
            self.rentalInitialValue = rentalInitialValue
            self.rentalReimbursement = rentalReimbursement
            self.rentalTaxWithheldList = rentalTaxWithheldList
        }
    }
}
