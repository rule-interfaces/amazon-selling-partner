import Amazon_Selling_Partner
import Byte
import File_System
import JSON
import Testing

@Suite struct `Amazon.SellingPartner.Failure Tests` {}

extension `Amazon.SellingPartner.Failure Tests` {
    static let many = IETF.RFC.`9110`.Status(429)

    static func answer(_ body: String) -> HTTP.Router.Response {
        var response = HTTP.Router.Response(status: Self.many, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
        response.headers.append(.init(name: .init(unchecked: "x-amzn-ratelimit-limit"), value: .init(unchecked: "0.0167")))
        response.headers.append(.init(name: .init(unchecked: "x-amzn-RequestId"), value: .init(unchecked: "f1a2")))
        return response
    }

    @Test
    func `a refusal gives Amazon's reasons, the limit of the call and the number of the request`() throws {
        var response = Self.answer(#"{"errors":[{"code":"QuotaExceeded","message":"You exceeded your quota.","details":""}]}"#)
        let failure = try Amazon.SellingPartner.Failure.refusal.parse(&response)
        guard case .refused(let status, let reasons, let limit, let request) = failure else {
            Issue.record("not refused")
            return
        }

        #expect(status == Self.many)
        #expect(reasons == [.init(code: "QuotaExceeded", message: "You exceeded your quota.", details: "")])
        #expect(limit?.text == "0.0167")
        #expect(limit?.value != nil)
        #expect(request == "f1a2")
    }

    @Test
    func `a refusal without the header or without JSON is still a refusal`() throws {
        var response = HTTP.Router.Response(status: .badGateway, headers: [], content: "Bad Gateway".utf8.map(Byte.init(bitPattern:)))

        #expect(try Amazon.SellingPartner.Failure.refusal.parse(&response) == .refused(.badGateway, reasons: [], limit: nil, request: nil))
    }

    @Test
    func `a refusal is written as it is read`() throws {
        var response = Self.answer(#"{"errors":[{"code":"InvalidInput","message":"No order"}]}"#)
        let failure = try Amazon.SellingPartner.Failure.refusal.parse(&response)
        var written = HTTP.Router.Response(status: .ok)
        try Amazon.SellingPartner.Failure.refusal.serialize(failure, into: &written)

        #expect(try Amazon.SellingPartner.Failure.refusal.parse(&written) == failure)
    }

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
                            guard case .refused(_, let reasons, _, _) = try Amazon.SellingPartner.Failure.refusal.parse(&answer) else { continue }
                            #expect(reasons.map(\.code) == errors.map { $0["code"].value.string }, "\(example.place)")
                        }
                    }
                }
            }
        }
        #expect(count == 517)
    }
}
