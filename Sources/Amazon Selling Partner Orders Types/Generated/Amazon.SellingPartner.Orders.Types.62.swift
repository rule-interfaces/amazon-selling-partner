import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SellingPartner.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentPreferences: Hashable, Sendable, JSON.Coded {
        @Named("paymentType")
        public var paymentType: String
        @Named("financeAmount")
        public var financeAmount: Amazon.SellingPartner.Orders.Money?
        @Named("financingFeeAmount")
        public var financingFeeAmount: Amazon.SellingPartner.Orders.Money?
        @Named("totalFinanceCost")
        public var totalFinanceCost: Amazon.SellingPartner.Orders.Money?
        @Named("totalPayableAmount")
        public var totalPayableAmount: Amazon.SellingPartner.Orders.Money?
        @Named("initialPaymentAmount")
        public var initialPaymentAmount: Amazon.SellingPartner.Orders.Money?
        @Named("monthlyPaymentAmount")
        public var monthlyPaymentAmount: Amazon.SellingPartner.Orders.Money?
        @Named("customerAnnualPercentRate")
        public var customerAnnualPercentRate: String?
        @Named("representativeAnnualPercentRate")
        public var representativeAnnualPercentRate: String?
        @Named("financeDuration")
        public var financeDuration: Int64?
        @Named("annualAllowedUsage")
        public var annualAllowedUsage: Amazon.SellingPartner.Orders.UsageMeasurement?
        @Named("excessUsageRate")
        public var excessUsageRate: Amazon.SellingPartner.Orders.Money?
        @Named("endOfTermValue")
        public var endOfTermValue: Amazon.SellingPartner.Orders.Money?
        @Named("lenderCode")
        public var lenderCode: String?

        public init(
            paymentType: String,
            financeAmount: Amazon.SellingPartner.Orders.Money? = nil,
            financingFeeAmount: Amazon.SellingPartner.Orders.Money? = nil,
            totalFinanceCost: Amazon.SellingPartner.Orders.Money? = nil,
            totalPayableAmount: Amazon.SellingPartner.Orders.Money? = nil,
            initialPaymentAmount: Amazon.SellingPartner.Orders.Money? = nil,
            monthlyPaymentAmount: Amazon.SellingPartner.Orders.Money? = nil,
            customerAnnualPercentRate: String? = nil,
            representativeAnnualPercentRate: String? = nil,
            financeDuration: Int64? = nil,
            annualAllowedUsage: Amazon.SellingPartner.Orders.UsageMeasurement? = nil,
            excessUsageRate: Amazon.SellingPartner.Orders.Money? = nil,
            endOfTermValue: Amazon.SellingPartner.Orders.Money? = nil,
            lenderCode: String? = nil
        ) {
            self.paymentType = paymentType
            self.financeAmount = financeAmount
            self.financingFeeAmount = financingFeeAmount
            self.totalFinanceCost = totalFinanceCost
            self.totalPayableAmount = totalPayableAmount
            self.initialPaymentAmount = initialPaymentAmount
            self.monthlyPaymentAmount = monthlyPaymentAmount
            self.customerAnnualPercentRate = customerAnnualPercentRate
            self.representativeAnnualPercentRate = representativeAnnualPercentRate
            self.financeDuration = financeDuration
            self.annualAllowedUsage = annualAllowedUsage
            self.excessUsageRate = excessUsageRate
            self.endOfTermValue = endOfTermValue
            self.lenderCode = lenderCode
        }
    }
}
