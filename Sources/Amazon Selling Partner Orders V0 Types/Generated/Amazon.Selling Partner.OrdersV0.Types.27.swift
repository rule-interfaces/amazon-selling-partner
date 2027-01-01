public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Amazon.`Selling Partner`.OrdersV0 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrescriptionDetail: Hashable, Sendable, JSON.Coded {
        @Named("prescriptionId")
        public var prescriptionId: String
        @Named("expirationDate")
        public var expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("writtenQuantity")
        public var writtenQuantity: Int64
        @Named("totalRefillsAuthorized")
        public var totalRefillsAuthorized: Int64
        @Named("refillsRemaining")
        public var refillsRemaining: Int64
        @Named("clinicId")
        public var clinicId: String
        @Named("usageInstructions")
        public var usageInstructions: String

        public init(
            prescriptionId: String,
            expirationDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            writtenQuantity: Int64,
            totalRefillsAuthorized: Int64,
            refillsRemaining: Int64,
            clinicId: String,
            usageInstructions: String
        ) {
            self.prescriptionId = prescriptionId
            self.expirationDate = expirationDate
            self.writtenQuantity = writtenQuantity
            self.totalRefillsAuthorized = totalRefillsAuthorized
            self.refillsRemaining = refillsRemaining
            self.clinicId = clinicId
            self.usageInstructions = usageInstructions
        }
    }
}
