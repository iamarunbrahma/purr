import XCTest

@testable import Purr

final class PostProcessorTests: XCTestCase {
    private func makeProcessor(
        trimFillers: Bool = true,
        customFillerWords: [FillerWordEntry] = [],
        voiceCommandsEnabled: Bool = true,
        customVoiceCommands: [VoiceCommandEntry] = [],
        dictionary: [DictionaryEntry] = []
    ) -> PostProcessor {
        PostProcessor(
            trimFillers: trimFillers,
            customFillerWords: customFillerWords,
            voiceCommandsEnabled: voiceCommandsEnabled,
            customVoiceCommands: customVoiceCommands,
            dictionary: dictionary
        )
    }

    func testTrimsBuiltInFillersAndRestoresLeadingCapital() {
        let processor = makeProcessor()
        let result = processor.apply("Um, so I think, uh, it works.")
        XCTAssertEqual(result.text, "So I think, it works.")
        XCTAssertEqual(result.dropPreviousChunks, 0)
    }

    func testKeepsDiscourseMarkersUnlessAddedAsCustomFillers() {
        let defaultProcessor = makeProcessor()
        XCTAssertEqual(defaultProcessor.apply("I like apples, basically.").text, "I like apples, basically.")

        let customProcessor = makeProcessor(customFillerWords: [FillerWordEntry(word: "basically")])
        XCTAssertEqual(customProcessor.apply("I like apples, basically.").text, "I like apples,")
    }

    func testVoiceCommandsPunctuationAndBreaks() {
        let processor = makeProcessor()
        XCTAssertEqual(processor.apply("Hello there, comma. Does it work?").text, "Hello there, does it work?")
        XCTAssertEqual(processor.apply("Eggs, new line, milk.").text, "Eggs\nmilk.")
        XCTAssertEqual(processor.apply("Ready. New paragraph, please.").text, "Ready.\n\nPlease.")
        XCTAssertEqual(processor.apply("Any questions, question mark.").text, "Any questions?")
    }

    func testScratchThatUndoesPreviousSentenceAndTracksCrossChunkDrop() {
        let processor = makeProcessor()

        let inlineUndo = processor.apply("First sentence. Wrong sentence. Scratch that.")
        XCTAssertEqual(inlineUndo.text, "First sentence.")
        XCTAssertEqual(inlineUndo.dropPreviousChunks, 0)

        let crossChunk = processor.apply("Scratch that.")
        XCTAssertEqual(crossChunk.text, "")
        XCTAssertEqual(crossChunk.dropPreviousChunks, 1)

        let normalPhrase = processor.apply("Let's scratch that idea.")
        XCTAssertEqual(normalPhrase.text, "Let's scratch that idea.")
        XCTAssertEqual(normalPhrase.dropPreviousChunks, 0)
    }

    func testCustomVoiceCommandsExpandEscapesAndKeepDollarLiteral() {
        let processor = makeProcessor(customVoiceCommands: [
            VoiceCommandEntry(phrase: "sig", replacement: #"Regards,\n$1"#)
        ])
        let result = processor.apply("Thanks sig.")
        XCTAssertEqual(result.text, "Thanks Regards,\n$1")
    }

    func testDictionaryMatchesLongestEntryAndRespectsWordAndContractionBoundaries() {
        let processor = makeProcessor(dictionary: [
            DictionaryEntry(from: "Jo", to: "Joe"),
            DictionaryEntry(from: "Jo Ann", to: "JoAnn"),
            DictionaryEntry(from: "Don", to: "Donald"),
            DictionaryEntry(from: "C++", to: "C++20"),
        ])
        let result = processor.apply("Jo Ann and Jo don't use C++ yet.")
        XCTAssertEqual(result.text, "JoAnn and Joe don't use C++20 yet.")
    }

    func testDisabledPassesLeaveInputUntouched() {
        let processor = makeProcessor(trimFillers: false, voiceCommandsEnabled: false)
        let result = processor.apply("Um, hello comma world.")
        XCTAssertEqual(result.text, "Um, hello comma world.")
    }
}
