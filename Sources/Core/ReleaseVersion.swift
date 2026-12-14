//
//  ReleaseVersion.swift — 发布版本号的解析与比较
//
//  面板底部的「有新版本」提醒靠它判断：GitHub 上最新 Release 的 tag（`v2.1`）
//  比本机 `CFBundleShortVersionString`（`2.0`）新，才显示那一行。
//
//  不能按字符串比：`"2.10" < "2.9"` 在字典序里成立，于是发了 2.10 反而不提醒。
//  也不能按 Double 比：`2.10` 和 `2.1` 是同一个数。只能逐段按整数比。
//
//  解析不了的一律返回 nil，调用方据此**不显示提醒**，而不是猜一个版本号出来
//  （不变量 3）—— 提醒漏一次无害，误报一次用户会白跑一趟 Release 页面。
//
//  本机版本也从这里读（`BuildIdentity`，OPT-039）：面板底部显示的 `v2.4 (28943ab)` 和
//  更新提醒比较用的是同一个值，Info.plist 只读一处（不变量 5）。
//

import Foundation

public struct ReleaseVersion: Comparable, CustomStringConvertible {

    /// 去掉前缀 v 之后的原文，用来显示（`2.10` 不该被写回成别的样子）
    public let text: String
    private let components: [Int]

    public init?(_ raw: String) {
        var text = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        if text.first == "v" || text.first == "V" { text.removeFirst() }

        let parts = text.split(separator: ".", omittingEmptySubsequences: false)
        let numbers = parts.compactMap { part -> Int? in
            // 只收纯数字段：`2.1-beta` 这类预发布号不在提醒范围内
            // （GitHub 的 releases/latest 本就跳过预发布版）
            guard !part.isEmpty, part.allSatisfy(\.isASCII), part.allSatisfy(\.isNumber) else { return nil }
            return Int(part)
        }
        guard !parts.isEmpty, numbers.count == parts.count else { return nil }

        self.text = text
        self.components = numbers
    }

    public var description: String { text }

    /// 短的一方补 0 再逐段比：`2.0` 与 `2.0.0` 相等
    private static func padded(_ lhs: ReleaseVersion, _ rhs: ReleaseVersion) -> ([Int], [Int]) {
        let length = max(lhs.components.count, rhs.components.count)
        func pad(_ c: [Int]) -> [Int] { c + Array(repeating: 0, count: length - c.count) }
        return (pad(lhs.components), pad(rhs.components))
    }

    public static func == (lhs: ReleaseVersion, rhs: ReleaseVersion) -> Bool {
        let (l, r) = padded(lhs, rhs)
        return l == r
    }

    public static func < (lhs: ReleaseVersion, rhs: ReleaseVersion) -> Bool {
        let (l, r) = padded(lhs, rhs)
        return l.lexicographicallyPrecedes(r)
    }
}

// MARK: - 本机这一份构建

/// 正在运行的这一份 app 是哪个版本、从哪个提交构建的（OPT-039、D-12）。
///
/// 本机常同时有两份：`/Applications` 里的正式版和 `build/` 里的开发版，`open` 还可能只是激活了
/// 旧实例（坑 10）。光看版本号分不出来，所以带上构建所在的提交。
///
/// 提交号由 `build.sh` 写进构建出的那份 Info.plist（`revisionInfoKey`），仓库里的 Info.plist
/// 不带它；有未提交的改动时后缀 `-dirty`。不写进 `CFBundleVersion`：苹果要求那是点分整数。
public struct BuildIdentity {

    /// build.sh 写入的键名。改名要和 build.sh 一起改
    public static let revisionInfoKey = "CodaPaceBuildRevision"

    public let version: ReleaseVersion

    /// 不是 git 仓库里构建的（比如从源码包）就没有，界面只显示版本号，不编一个出来（不变量 3）
    public let revision: String?

    /// 版本号读不出或解析不了就是 nil：不显示，更新检查也不做 —— 不拿一个猜的版本去比
    public init?(infoDictionary: [String: Any]) {
        guard let versionText = infoDictionary["CFBundleShortVersionString"] as? String,
              let version = ReleaseVersion(versionText) else { return nil }
        self.version = version

        // 空串当成没有：显示成 `v2.4 ()` 比不显示更让人困惑
        let revisionText = (infoDictionary[Self.revisionInfoKey] as? String)?
            .trimmingCharacters(in: .whitespacesAndNewlines)
        self.revision = (revisionText?.isEmpty ?? true) ? nil : revisionText
    }

    /// 面板底部那一段：`v2.4 (28943ab)`，没有提交号时只有 `v2.4`。
    /// 三种语言写法一样，不进本地化表
    public var label: String {
        let base = "v\(version.text)"
        guard let revision else { return base }
        return "\(base) (\(revision))"
    }
}
