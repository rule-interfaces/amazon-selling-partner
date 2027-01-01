import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.Orders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItemShippingConstraints: Hashable, Sendable, JSON.Coded {
        @Named("palletDelivery")
        public var palletDelivery: String?
        @Named("cashOnDelivery")
        public var cashOnDelivery: String?
        @Named("signatureConfirmation")
        public var signatureConfirmation: String?
        @Named("recipientIdentityVerification")
        public var recipientIdentityVerification: String?
        @Named("recipientAgeVerification")
        public var recipientAgeVerification: String?

        public init(
            palletDelivery: String? = nil,
            cashOnDelivery: String? = nil,
            signatureConfirmation: String? = nil,
            recipientIdentityVerification: String? = nil,
            recipientAgeVerification: String? = nil
        ) {
            self.palletDelivery = palletDelivery
            self.cashOnDelivery = cashOnDelivery
            self.signatureConfirmation = signatureConfirmation
            self.recipientIdentityVerification = recipientIdentityVerification
            self.recipientAgeVerification = recipientAgeVerification
        }
    }
}
