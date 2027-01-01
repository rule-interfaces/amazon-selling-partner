import Amazon_Login_Selling_Partner_Failure
import Byte
import File_System
import JSON
import Testing

@Suite struct `Amazon.Selling Partner.Failure Tests` {}

extension `Amazon.Selling Partner.Failure Tests` {
    @Test
    func `every refusal the descriptions show as errors is read with its reasons`() throws {
        var count = 0
        for file in Example.files {
            for (path, item) in try Example.description(file)["paths"].object ?? [] {
                for (method, operation) in item.object ?? [] {
                    for (status, response) in operation["responses"].object ?? [] where status >= "400" {
                        for example in Example.replies(response, at: "\(method) \(path) \(status)") {
                            guard let errors = example.value["errors"].array, !errors.isEmpty else { continue }
                            count += 1
                            let content = Array(example.value.serialize().utf8.map(Byte.init(bitPattern:)))
                            var answer = HTTP.Router.Response(status: .badRequest, headers: [], content: content)
                            guard case .refused(_, let reasons, _, _) = try Amazon.`Selling Partner`.Failure.refusal.parse(&answer) else { continue }
                            #expect(reasons.map(\.code) == errors.map { $0["code"].value.string }, "\(example.place)")
                        }
                    }
                }
            }
        }
        #expect(count == 517)
    }
}
