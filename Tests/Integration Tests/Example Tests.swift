import JSON
import Testing

@Suite struct `Example Tests` {}

extension `Example Tests` {
    @Test(arguments: Example.files)
    func `the description names the licence under which it is copied`(_ file: String) throws {
        let licence = try Example.description(file)["info"]["license"]["name"]
        #expect(licence.value.string.map { "\($0)" } == "Apache License 2.0")
    }
}
