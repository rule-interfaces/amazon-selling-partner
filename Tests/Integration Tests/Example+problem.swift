import JSON
import Testing

extension Example {
    static func problem<Value: JSON.Coded>(of example: Example, as type: Value.Type) -> String? {
        do throws(JSON.Error) {
            let written = Set(Example.flat(try Value.coder.json(try Value.coder.parse(json: example.value))))
            let lost = Example.flat(example.value).filter { !written.contains($0) }
            return lost.isEmpty ? nil : "lost \(lost)"
        } catch {
            return "\(error)"
        }
    }

    static func holds<Value: JSON.Coded>(_ examples: [Example], as type: Value.Type) -> Int {
        for example in examples {
            let problem = problem(of: example, as: type)
            #expect((problem != nil) == other.contains(example.place), "\(example.place): \(problem ?? "fits")")
        }
        return examples.count
    }
}
