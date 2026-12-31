#if Generator
    import OpenAPI_Interface_Command
#endif

@main enum Entry {
}

#if Generator
    extension Entry {
        static func main() async throws(OpenAPI.Generator.Command.Error) {
            guard Array(CommandLine.arguments.dropFirst()) == ["generate"] else { await OpenAPI.Generator.Command.main() }
            for (description, profile) in [
                ("db_control", ""), ("db_data", "-index"), ("assistant_data", "-assistant"),
                ("assistant_evaluation", "-evaluation"), ("nexus_data", "-nexus"),
            ] {
                var command = OpenAPI.Generator.Command.Generate()
                command.places = .init(
                    description: "Tests/Fixtures/\(description).oas.yaml",
                    profile: "Tests/Fixtures/profile\(profile).json"
                )
                command.record = "Tests/Fixtures/record\(profile).json"
                try await command.run()
            }
        }
    }
#else
    extension Entry {
        static func main() {
            print("Run with --traits Generator.")
        }
    }
#endif
