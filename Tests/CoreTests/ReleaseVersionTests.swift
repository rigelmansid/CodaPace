import Foundation
import CodaPaceCore

final class ReleaseVersionTests: XCTestCase {

    func testLeadingVIsStrippedForDisplay() {
        XCTAssertEqual(ReleaseVersion("v2.1")?.text, "2.1")
        XCTAssertEqual(ReleaseVersion(" V2.10 \n")?.text, "2.10")
        XCTAssertEqual(ReleaseVersion("2.0")?.text, "2.0")
    }

    /// 解析不了就是 nil,调用方据此不提醒 —— 不猜
    func testMalformedTagsAreRejected() {
        for tag in ["", "v", "2.x", "2..1", "2.1-beta", ".2", "2.", "latest", "２.1"] {
            XCTAssertNil(ReleaseVersion(tag), "不该解析:\(tag)")
        }
    }

    /// 字典序会得出 "2.10" < "2.9",那样发了 2.10 反而不提醒
    func testComponentsCompareAsIntegersNotText() {
        guard let v210 = ReleaseVersion("2.10"), let v29 = ReleaseVersion("2.9") else {
            return XCTFail("应能解析")
        }
        XCTAssertTrue(v210 > v29)
        XCTAssertFalse(v29 > v210)
    }

    /// 本机 2.0、Release 标 v2.0.0 —— 同一个版本,不该提醒
    func testMissingTrailingComponentsCountAsZero() {
        guard let short = ReleaseVersion("2.0"), let long = ReleaseVersion("v2.0.0") else {
            return XCTFail("应能解析")
        }
        XCTAssertEqual(short, long)
        XCTAssertFalse(long > short)
        XCTAssertFalse(short > long)
    }

    func testHigherMajorWinsRegardlessOfMinor() {
        guard let v3 = ReleaseVersion("3"), let v299 = ReleaseVersion("2.9.9"),
              let v201 = ReleaseVersion("2.0.1"), let v20 = ReleaseVersion("2.0") else {
            return XCTFail("应能解析")
        }
        XCTAssertTrue(v3 > v299)
        XCTAssertTrue(v201 > v20)
    }

    // MARK: - 本机构建标识(OPT-039)

    private let revisionKey = BuildIdentity.revisionInfoKey

    func testBuildLabelShowsVersionAndRevision() {
        let clean = BuildIdentity(infoDictionary: ["CFBundleShortVersionString": "2.4",
                                                   revisionKey: "28943ab"])
        XCTAssertEqual(clean?.label, "v2.4 (28943ab)")

        // 开发版的 -dirty 原样带上,不去掉也不改写
        let dirty = BuildIdentity(infoDictionary: ["CFBundleShortVersionString": "2.4",
                                                   revisionKey: "28943ab-dirty"])
        XCTAssertEqual(dirty?.label, "v2.4 (28943ab-dirty)")

        // 版本号自带 v 也不会写成 vv2.4;更新检查比的是同一个值
        let prefixed = BuildIdentity(infoDictionary: ["CFBundleShortVersionString": "v2.10"])
        XCTAssertEqual(prefixed?.label, "v2.10")
        XCTAssertEqual(prefixed?.version, ReleaseVersion("2.10"))
    }

    /// 没有提交号(源码包构建)只显示版本 —— 空串、空白、类型不对都当成没有,不显示成 `v2.4 ()`
    func testBuildLabelWithoutRevisionShowsVersionOnly() {
        let missing: [Any?] = [nil, "", "  \n", 28943]
        for value in missing {
            var info: [String: Any] = ["CFBundleShortVersionString": "2.4"]
            if let value { info[revisionKey] = value }
            let identity = BuildIdentity(infoDictionary: info)
            XCTAssertEqual(identity?.label, "v2.4", "提交号:\(String(describing: value))")
            XCTAssertNil(identity?.revision, "提交号:\(String(describing: value))")
        }
    }

    /// 版本号读不出就整个不显示,不拿猜的版本去比更新(不变量 3);光有提交号也不够
    func testBuildIdentityNeedsAReadableVersion() {
        XCTAssertNil(BuildIdentity(infoDictionary: [:]))
        XCTAssertNil(BuildIdentity(infoDictionary: [revisionKey: "28943ab"]))
        XCTAssertNil(BuildIdentity(infoDictionary: ["CFBundleShortVersionString": "dev",
                                                    revisionKey: "28943ab"]))
        XCTAssertNil(BuildIdentity(infoDictionary: ["CFBundleShortVersionString": 2.4]))
    }
}
