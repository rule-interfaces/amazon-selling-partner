import Amazon
import Coder_Macros
import JSON
import JSON_Macros

extension Amazon.SellingPartner.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    struct Reasons: JSON.Coded, Hashable, Sendable {
        var errors: [Reason]?

        init(errors: [Reason]? = nil) {
            self.errors = errors
        }
    }
}
