import XCTest

@testable import Purr

final class LanguageAndCleanerTests: XCTestCase {
    func testParakeetLanguagesHaveUniqueCodesAndRoundTripToFluidAudio() {
        let codes = ParakeetLanguage.all.map(\.code)
        XCTAssertEqual(codes.count, 28)
        XCTAssertEqual(Set(codes).count, codes.count)

        XCTAssertNil(ParakeetLanguage.english.fluidAudioLanguage)
        for language in ParakeetLanguage.all where !language.code.isEmpty {
            XCTAssertNotNil(
                language.fluidAudioLanguage,
                "Expected FluidAudio Language mapping for \(language.code)"
            )
        }

        XCTAssertEqual(ParakeetLanguage.named("fr").name, "French")
        XCTAssertEqual(ParakeetLanguage.named("unknown"), ParakeetLanguage.english)

        let allMatches = ParakeetLanguage.matching("")
        XCTAssertFalse(allMatches.contains { $0.code.isEmpty })
        XCTAssertEqual(ParakeetLanguage.matching("de").first?.code, "de")
    }

    func testWhisperLanguagesHaveUniqueCodesAndRankedSearch() {
        let codes = WhisperLanguage.all.map(\.code)
        XCTAssertEqual(codes.count, 101)
        XCTAssertEqual(Set(codes).count, codes.count)

        XCTAssertEqual(WhisperLanguage.named("hi").name, "Hindi")
        XCTAssertEqual(WhisperLanguage.named("nonexistent"), WhisperLanguage.autoDetect)

        let allMatches = WhisperLanguage.matching("")
        XCTAssertFalse(allMatches.contains { $0.code.isEmpty })
        XCTAssertEqual(WhisperLanguage.matching("ja").first?.code, "ja")
        XCTAssertEqual(WhisperLanguage.matching("span").first?.code, "es")
    }

    func testTranscriptCleanerRemovesNoiseTagsAndPreservesNormalText() {
        let cleaned = TranscriptCleaner.clean("[Music] Hello (silence) world <|endoftext|> (draft)")
        XCTAssertEqual(cleaned, "Hello world (draft)")
        XCTAssertEqual(TranscriptCleaner.clean("   [Applause] (laughter)  "), "")
    }

    func testDefaultHotkeyDisplayNames() {
        XCTAssertEqual(Hotkey.defaultRightOption.displayName, "Right ⌥")
        XCTAssertEqual(Hotkey.defaultMeeting.displayName, "⌃⌥M")
        XCTAssertEqual(Hotkey.defaultVoiceEdit.displayName, "⌃⌥E")
    }

    func testWithTimeoutReturnsFastResult() async throws {
        let value = try await withTimeout(.seconds(1)) {
            42
        }
        XCTAssertEqual(value, 42)
    }

    func testWithTimeoutThrowsTimedOutErrorWhenDeadlineExpires() async {
        do {
            _ = try await withTimeout(.milliseconds(30)) {
                try await Task.sleep(for: .seconds(5))
                return 1
            }
            XCTFail("Expected TimedOutError")
        } catch is TimedOutError {
            // Expected timeout.
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }

    func testWithTimeoutPropagatesOperationError() async {
        struct SampleError: Error, Equatable {}
        do {
            _ = try await withTimeout(.seconds(1)) { () -> Int in
                throw SampleError()
            }
            XCTFail("Expected SampleError")
        } catch is SampleError {
            // Expected propagation.
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
}
