import XCTest
@testable import Rivulet

final class AudioTrackQualityLabelTests: XCTestCase {
    private func dts(_ profile: String?) -> AudioTrack {
        AudioTrack(id: "1", index: 1, codec: "dca", profile: profile, channels: 8, channelLayout: "7.1",
                   language: "en", title: nil, extendedTitle: nil, bitrate: nil, samplingRate: nil,
                   isDefault: true, isForced: false, isSelected: false)
    }

    func test_dtsX_isNotReadAsMA() {
        XCTAssertEqual(dts("ma + dts:x").qualityLabel, "DTS-X 7.1")
        XCTAssertEqual(dts("dts:x").qualityLabel, "DTS-X 7.1")
    }

    func test_dtsHDMAAndPlainDTS_areUnchanged() {
        XCTAssertEqual(dts("ma").qualityLabel, "DTS-HD MA 7.1")
        XCTAssertEqual(dts("dts").qualityLabel, "DTS 7.1")
    }

    func test_ac4_isNamedAC4() {
        let track = AudioTrack(id: "1", index: 1, codec: "ac4", profile: nil, channels: 6,
                               channelLayout: "5.1", language: "en", title: nil, extendedTitle: nil,
                               bitrate: nil, samplingRate: 48000, isDefault: true, isForced: false,
                               isSelected: false)
        XCTAssertEqual(track.qualityLabel, "AC-4 5.1")

        let hyphenated = AudioTrack(id: "2", index: 2, codec: "ac-4", profile: nil, channels: 2,
                                    channelLayout: "stereo", language: "en", title: nil,
                                    extendedTitle: nil, bitrate: nil, samplingRate: 48000,
                                    isDefault: false, isForced: false, isSelected: false)
        XCTAssertEqual(hyphenated.qualityLabel, "AC-4 2.0")
    }
}
