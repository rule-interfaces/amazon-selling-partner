public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.SellingPartner.FinancesV0 {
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
        public var rentalChargeList: [Amazon.SellingPartner.FinancesV0.ChargeComponent]?
        @Named("RentalFeeList")
        public var rentalFeeList: [Amazon.SellingPartner.FinancesV0.FeeComponent]?
        @Named("MarketplaceName")
        public var marketplaceName: String?
        @Named("RentalInitialValue")
        public var rentalInitialValue: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("RentalReimbursement")
        public var rentalReimbursement: Amazon.SellingPartner.FinancesV0.Currency?
        @Named("RentalTaxWithheldList")
        public var rentalTaxWithheldList: [Amazon.SellingPartner.FinancesV0.TaxWithheldComponent]?

        public init(
            amazonOrderId: String? = nil,
            rentalEventType: String? = nil,
            extensionLength: Int32? = nil,
            postedDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rentalChargeList: [Amazon.SellingPartner.FinancesV0.ChargeComponent]? = nil,
            rentalFeeList: [Amazon.SellingPartner.FinancesV0.FeeComponent]? = nil,
            marketplaceName: String? = nil,
            rentalInitialValue: Amazon.SellingPartner.FinancesV0.Currency? = nil,
            rentalReimbursement: Amazon.SellingPartner.FinancesV0.Currency? = nil,
            rentalTaxWithheldList: [Amazon.SellingPartner.FinancesV0.TaxWithheldComponent]? = nil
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
