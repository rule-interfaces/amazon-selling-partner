import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShippingConstraints: Hashable, Sendable, JSON.Coded {
        @Named("PalletDelivery")
        public var palletDelivery: String?
        @Named("SignatureConfirmation")
        public var signatureConfirmation: String?
        @Named("RecipientIdentityVerification")
        public var recipientIdentityVerification: String?
        @Named("RecipientAgeVerification")
        public var recipientAgeVerification: String?

        public init(palletDelivery: String? = nil, signatureConfirmation: String? = nil, recipientIdentityVerification: String? = nil, recipientAgeVerification: String? = nil) {
            self.palletDelivery = palletDelivery
            self.signatureConfirmation = signatureConfirmation
            self.recipientIdentityVerification = recipientIdentityVerification
            self.recipientAgeVerification = recipientAgeVerification
        }
    }
}
