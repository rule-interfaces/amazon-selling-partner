import Coder_Macros
public import JSON
public import JSON_Decimal
public import JSON_Macros

extension Amazon.`Selling Partner`.NotificationContents {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeePromotion: Hashable, Sendable, JSON.Coded {
        @Named("NotificationVersion")
        public var notificationVersion: String
        @Named("NotificationType")
        public var notificationType: String
        @Named("PayloadVersion")
        public var payloadVersion: String
        @Named("EventTime")
        public var eventTime: String
        @Named("NotificationMetadata")
        public var notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FeePromotion.NotificationMetadata
        @Named("Payload")
        public var payload: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload
        @Rest
        public var additional: [String: JSON]

        public init(
            notificationVersion: String,
            notificationType: String,
            payloadVersion: String,
            eventTime: String,
            notificationMetadata: Amazon.`Selling Partner`.NotificationContents.FeePromotion.NotificationMetadata,
            payload: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload,
            additional: [String: JSON] = [:]
        ) {
            self.notificationVersion = notificationVersion
            self.notificationType = notificationType
            self.payloadVersion = payloadVersion
            self.eventTime = eventTime
            self.notificationMetadata = notificationMetadata
            self.payload = payload
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.Identifiers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentifierValues: Hashable, Sendable, JSON.Coded {
        @Named("IdentifierValueId")
        public var identifierValueId: String
        @Named("IdentifierValueFriendlyName")
        public var identifierValueFriendlyName: String
        @Rest
        public var additional: [String: JSON]

        public init(identifierValueId: String, identifierValueFriendlyName: String, additional: [String: JSON] = [:]) {
            self.identifierValueId = identifierValueId
            self.identifierValueFriendlyName = identifierValueFriendlyName
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeeAmount: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxAmount: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeePromotion: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinalFee: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeeAmount: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TaxAmount: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeePromotion: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FinalFee: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncludedFees: Hashable, Sendable, JSON.Coded {
        @Named("FeeType")
        public var feeType: String
        @Named("FeeAmount")
        public var feeAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.FeeAmount
        @Named("TaxAmount")
        public var taxAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.TaxAmount
        @Named("FeePromotion")
        public var feePromotion: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.FeePromotion
        @Named("FinalFee")
        public var finalFee: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.FinalFee
        @Rest
        public var additional: [String: JSON]

        public init(
            feeType: String,
            feeAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.FeeAmount,
            taxAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.TaxAmount,
            feePromotion: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.FeePromotion,
            finalFee: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees.FinalFee,
            additional: [String: JSON] = [:]
        ) {
            self.feeType = feeType
            self.feeAmount = feeAmount
            self.taxAmount = taxAmount
            self.feePromotion = feePromotion
            self.finalFee = finalFee
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TotalFeesEstimate: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeeDetails: Hashable, Sendable, JSON.Coded {
        @Named("FeeType")
        public var feeType: String
        @Named("FeeAmount")
        public var feeAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.FeeAmount
        @Named("TaxAmount")
        public var taxAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.TaxAmount
        @Named("FeePromotion")
        public var feePromotion: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.FeePromotion
        @Named("FinalFee")
        public var finalFee: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.FinalFee
        @Named("IncludedFees")
        public var includedFees: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees]
        @Rest
        public var additional: [String: JSON]

        public init(
            feeType: String,
            feeAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.FeeAmount,
            taxAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.TaxAmount,
            feePromotion: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.FeePromotion,
            finalFee: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.FinalFee,
            includedFees: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails.IncludedFees],
            additional: [String: JSON] = [:]
        ) {
            self.feeType = feeType
            self.feeAmount = feeAmount
            self.taxAmount = taxAmount
            self.feePromotion = feePromotion
            self.finalFee = finalFee
            self.includedFees = includedFees
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceThreshold: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeeDiscountMonetaryAmount: Hashable, Sendable, JSON.Coded {
        @Named("Amount")
        public var amount: Int64
        @Named("CurrencyCode")
        public var currencyCode: String
        @Rest
        public var additional: [String: JSON]

        public init(amount: Int64, currencyCode: String, additional: [String: JSON] = [:]) {
            self.amount = amount
            self.currencyCode = currencyCode
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeesEstimate: Hashable, Sendable, JSON.Coded {
        @Named("TimeOfFeesEstimated")
        public var timeOfFeesEstimated: String
        @Named("TotalFeesEstimate")
        public var totalFeesEstimate: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.TotalFeesEstimate
        @Named("FeeDetails")
        public var feeDetails: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails]
        @Rest
        public var additional: [String: JSON]

        public init(
            timeOfFeesEstimated: String,
            totalFeesEstimate: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.TotalFeesEstimate,
            feeDetails: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate.FeeDetails],
            additional: [String: JSON] = [:]
        ) {
            self.timeOfFeesEstimated = timeOfFeesEstimated
            self.totalFeesEstimate = totalFeesEstimate
            self.feeDetails = feeDetails
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionActiveTimeRange: Hashable, Sendable, JSON.Coded {
        @Named("EffectiveFromDate")
        public var effectiveFromDate: String
        @Named("EffectiveThroughDate")
        public var effectiveThroughDate: String
        @Rest
        public var additional: [String: JSON]

        public init(effectiveFromDate: String, effectiveThroughDate: String, additional: [String: JSON] = [:]) {
            self.effectiveFromDate = effectiveFromDate
            self.effectiveThroughDate = effectiveThroughDate
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Identifiers: Hashable, Sendable, JSON.Coded {
        @Named("IdentifierType")
        public var identifierType: String
        @Named("IdentifierValues")
        public var identifierValues: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.Identifiers.IdentifierValues]
        @Rest
        public var additional: [String: JSON]

        public init(
            identifierType: String,
            identifierValues: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.Identifiers.IdentifierValues],
            additional: [String: JSON] = [:]
        ) {
            self.identifierType = identifierType
            self.identifierValues = identifierValues
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PromotionInformation: Hashable, Sendable, JSON.Coded {
        @Named("FeeType")
        public var feeType: String
        @Named("FeeDiscountType")
        public var feeDiscountType: String
        @Named("FeeDiscountValue")
        public var feeDiscountValue: JSON.Decimal
        @Named("PriceThreshold")
        public var priceThreshold: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.PriceThreshold
        @Named("FeeDiscountMonetaryAmount")
        public var feeDiscountMonetaryAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeeDiscountMonetaryAmount
        @Named("FeesEstimate")
        public var feesEstimate: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate
        @Rest
        public var additional: [String: JSON]

        public init(
            feeType: String,
            feeDiscountType: String,
            feeDiscountValue: JSON.Decimal,
            priceThreshold: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.PriceThreshold,
            feeDiscountMonetaryAmount: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeeDiscountMonetaryAmount,
            feesEstimate: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation.FeesEstimate,
            additional: [String: JSON] = [:]
        ) {
            self.feeType = feeType
            self.feeDiscountType = feeDiscountType
            self.feeDiscountValue = feeDiscountValue
            self.priceThreshold = priceThreshold
            self.feeDiscountMonetaryAmount = feeDiscountMonetaryAmount
            self.feesEstimate = feesEstimate
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeePromotionNotification: Hashable, Sendable, JSON.Coded {
        @Named("MerchantId")
        public var merchantId: String
        @Named("MarketplaceId")
        public var marketplaceId: String
        @Named("FeePromotionType")
        public var feePromotionType: String
        @Named("FeePromotionTypeDescription")
        public var feePromotionTypeDescription: String
        @Named("PromotionActiveTimeRange")
        public var promotionActiveTimeRange: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionActiveTimeRange
        @Named("Identifiers")
        public var identifiers: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.Identifiers]
        @Named("PromotionInformation")
        public var promotionInformation: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation]
        @Rest
        public var additional: [String: JSON]

        public init(
            merchantId: String,
            marketplaceId: String,
            feePromotionType: String,
            feePromotionTypeDescription: String,
            promotionActiveTimeRange: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionActiveTimeRange,
            identifiers: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.Identifiers],
            promotionInformation: [Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification.PromotionInformation],
            additional: [String: JSON] = [:]
        ) {
            self.merchantId = merchantId
            self.marketplaceId = marketplaceId
            self.feePromotionType = feePromotionType
            self.feePromotionTypeDescription = feePromotionTypeDescription
            self.promotionActiveTimeRange = promotionActiveTimeRange
            self.identifiers = identifiers
            self.promotionInformation = promotionInformation
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NotificationMetadata: Hashable, Sendable, JSON.Coded {
        @Named("ApplicationId")
        public var applicationId: String
        @Named("SubscriptionId")
        public var subscriptionId: String
        @Named("PublishTime")
        public var publishTime: String
        @Named("NotificationId")
        public var notificationId: String
        @Rest
        public var additional: [String: JSON]

        public init(applicationId: String, subscriptionId: String, publishTime: String, notificationId: String, additional: [String: JSON] = [:]) {
            self.applicationId = applicationId
            self.subscriptionId = subscriptionId
            self.publishTime = publishTime
            self.notificationId = notificationId
            self.additional = additional
        }
    }
}

extension Amazon.`Selling Partner`.NotificationContents.FeePromotion {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payload: Hashable, Sendable, JSON.Coded {
        @Named("FeePromotionNotification")
        public var feePromotionNotification: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification
        @Rest
        public var additional: [String: JSON]

        public init(feePromotionNotification: Amazon.`Selling Partner`.NotificationContents.FeePromotion.Payload.FeePromotionNotification, additional: [String: JSON] = [:]) {
            self.feePromotionNotification = feePromotionNotification
            self.additional = additional
        }
    }
}
