import Combine
import AVFoundation
import SwiftUI
import UIKit

enum AppLanguage: String, CaseIterable, Identifiable {
    case system
    case simplifiedChinese
    case traditionalChinese
    case english
    case spanish
    case arabic
    case portuguese
    case russian
    case japanese
    case german
    case french

    static let storageKey = "appLanguage"

    var id: String { rawValue }

    var localeIdentifier: String {
        switch resolvedLanguage {
        case .system:
            return "zh-Hans"
        case .simplifiedChinese:
            return "zh-Hans"
        case .traditionalChinese:
            return "zh-Hant"
        case .english:
            return "en"
        case .spanish:
            return "es"
        case .arabic:
            return "ar"
        case .portuguese:
            return "pt"
        case .russian:
            return "ru"
        case .japanese:
            return "ja"
        case .german:
            return "de"
        case .french:
            return "fr"
        }
    }

    var title: String {
        title(displayLanguage: self)
    }

    func title(displayLanguage: AppLanguage) -> String {
        switch self {
        case .system:
            return displayLanguage.text(.followSystem)
        case .simplifiedChinese:
            return "简体中文"
        case .traditionalChinese:
            return "繁體中文"
        case .english:
            return "English"
        case .spanish:
            return "Español"
        case .arabic:
            return "العربية"
        case .portuguese:
            return "Português"
        case .russian:
            return "Русский"
        case .japanese:
            return "日本語"
        case .german:
            return "Deutsch"
        case .french:
            return "Français"
        }
    }

    var subtitle: String {
        subtitle(displayLanguage: self)
    }

    func subtitle(displayLanguage: AppLanguage) -> String {
        switch self {
        case .system:
            return displayLanguage.text(.followSystemSubtitle)
        case .simplifiedChinese:
            return "Simplified Chinese"
        case .traditionalChinese:
            return "Traditional Chinese"
        case .english:
            return "English"
        case .spanish:
            return "Spanish"
        case .arabic:
            return "Arabic"
        case .portuguese:
            return "Portuguese"
        case .russian:
            return "Russian"
        case .japanese:
            return "Japanese"
        case .german:
            return "German"
        case .french:
            return "French"
        }
    }

    var resolvedLanguage: AppLanguage {
        guard self == .system else {
            return self
        }

        let preferred = Locale.preferredLanguages.first?.lowercased() ?? "zh"

        if preferred.hasPrefix("zh-hant") || preferred.hasPrefix("zh-tw") || preferred.hasPrefix("zh-hk") {
            return .traditionalChinese
        }

        if preferred.hasPrefix("zh") {
            return .simplifiedChinese
        }

        if preferred.hasPrefix("es") { return .spanish }
        if preferred.hasPrefix("ar") { return .arabic }
        if preferred.hasPrefix("pt") { return .portuguese }
        if preferred.hasPrefix("ru") { return .russian }
        if preferred.hasPrefix("ja") { return .japanese }
        if preferred.hasPrefix("de") { return .german }
        if preferred.hasPrefix("fr") { return .french }

        return .english
    }

    func text(_ copy: AppCopy) -> String {
        switch resolvedLanguage {
        case .system, .simplifiedChinese:
            return copy.zhHans
        case .traditionalChinese:
            return copy.zhHant
        case .english:
            return copy.english
        case .spanish:
            return copy.spanish
        case .arabic:
            return copy.arabic
        case .portuguese:
            return copy.portuguese
        case .russian:
            return copy.russian
        case .japanese:
            return copy.japanese
        case .german:
            return copy.german
        case .french:
            return copy.french
        }
    }

    var layoutDirection: LayoutDirection {
        resolvedLanguage == .arabic ? .rightToLeft : .leftToRight
    }

    func format(_ copy: AppCopy, _ arguments: CVarArg...) -> String {
        String(format: text(copy), locale: Locale(identifier: localeIdentifier), arguments: arguments)
    }

    static func value(for rawValue: String) -> AppLanguage {
        AppLanguage(rawValue: rawValue) ?? .system
    }
}

enum InterfaceRetroFont: String, CaseIterable, Identifiable {
    case system
    case vt323
    case pressStart2P
    case silkscreen
    case specialElite
    case bitcountSingle
    case doto
    case sixtyfour
    case pixelifySans
    case fusionPixelSimplified
    case fusionPixelTraditional
    case fusionPixelJapanese
    case dotGothic16
    case changa
    case notoKufiArabic
    case russoOne
    case jura

    static let storageKey = "interfaceRetroFont"

    var id: String { rawValue }

    static func value(for rawValue: String) -> InterfaceRetroFont {
        InterfaceRetroFont(rawValue: rawValue) ?? .system
    }

    static func availableOptions(for language: AppLanguage) -> [InterfaceRetroFont] {
        switch language.resolvedLanguage {
        case .simplifiedChinese:
            return [.system, .fusionPixelSimplified, .dotGothic16]
        case .traditionalChinese:
            return [.system, .fusionPixelTraditional, .dotGothic16]
        case .japanese:
            return [.system, .fusionPixelJapanese, .dotGothic16]
        case .arabic:
            return [.system, .changa, .notoKufiArabic]
        case .russian:
            return [.system, .russoOne, .jura]
        case .system, .english, .spanish, .portuguese, .german, .french:
            return [.system, .pixelifySans, .vt323, .pressStart2P, .silkscreen, .specialElite, .bitcountSingle, .doto, .sixtyfour]
        }
    }

    func supports(_ language: AppLanguage) -> Bool {
        Self.availableOptions(for: language).contains(self)
    }

    var title: String {
        switch self {
        case .system:
            return "System Mono"
        case .vt323:
            return "VT323"
        case .pressStart2P:
            return "Press Start 2P"
        case .silkscreen:
            return "Silkscreen"
        case .specialElite:
            return "Special Elite"
        case .bitcountSingle:
            return "Bitcount Single"
        case .doto:
            return "Doto"
        case .sixtyfour:
            return "Sixtyfour"
        case .pixelifySans:
            return "Pixelify Sans"
        case .fusionPixelSimplified:
            return "Fusion Pixel CN"
        case .fusionPixelTraditional:
            return "Fusion Pixel TC"
        case .fusionPixelJapanese:
            return "Fusion Pixel JP"
        case .dotGothic16:
            return "DotGothic16"
        case .changa:
            return "Changa"
        case .notoKufiArabic:
            return "Noto Kufi Arabic"
        case .russoOne:
            return "Russo One"
        case .jura:
            return "Jura"
        }
    }

    var subtitle: String {
        switch self {
        case .system:
            return "Default pixel UI"
        case .vt323:
            return "CRT terminal"
        case .pressStart2P:
            return "8-bit arcade"
        case .silkscreen:
            return "Early web pixel"
        case .specialElite:
            return "Vintage typewriter"
        case .bitcountSingle:
            return "Variable pixel display"
        case .doto:
            return "Dot matrix"
        case .sixtyfour:
            return "Home computer pixel"
        case .pixelifySans:
            return "Modern pixel grid"
        case .fusionPixelSimplified, .fusionPixelTraditional, .fusionPixelJapanese:
            return "CJK pixel display"
        case .dotGothic16:
            return "16-dot terminal"
        case .changa:
            return "Arabic display"
        case .notoKufiArabic:
            return "Arabic Kufi"
        case .russoOne:
            return "Cyrillic display"
        case .jura:
            return "Retro sci-fi"
        }
    }

    func sampleText(for language: AppLanguage) -> String {
        switch language.resolvedLanguage {
        case .simplifiedChinese:
            return "复古录音"
        case .traditionalChinese:
            return "復古錄音"
        case .japanese:
            return "レトロ録音"
        case .arabic:
            return "تسجيل صوتي"
        case .russian:
            return "РЕТРО REC"
        case .system, .english, .spanish, .portuguese, .german, .french:
            switch self {
            case .system:
                return "RETRO REC"
            case .vt323:
                return "TAPE READY"
            case .pressStart2P:
                return "PRESS REC"
            case .silkscreen:
                return "INPUT WAVE"
            case .specialElite:
                return "New Recording"
            case .bitcountSingle:
                return "BITCOUNT"
            case .doto:
                return "DOTO 64"
            case .sixtyfour:
                return "SIXTYFOUR"
            default:
                return "RETRO REC"
            }
        }
    }

    private var postScriptName: String? {
        switch self {
        case .system:
            return nil
        case .vt323:
            return "VT323-Regular"
        case .pressStart2P:
            return "PressStart2P-Regular"
        case .silkscreen:
            return "Silkscreen-Regular"
        case .specialElite:
            return "SpecialElite-Regular"
        case .bitcountSingle:
            return "Bitcount-Regular"
        case .doto:
            return "Doto-Black"
        case .sixtyfour:
            return "Sixtyfour-Regular"
        case .pixelifySans:
            return "PixelifySans-Regular"
        case .fusionPixelSimplified:
            return "Fusion-Pixel-8px-Prop-zh_hans-Regular"
        case .fusionPixelTraditional:
            return "Fusion-Pixel-8px-Prop-zh_hant-Regular"
        case .fusionPixelJapanese:
            return "Fusion-Pixel-8px-Prop-ja-Regular"
        case .dotGothic16:
            return "DotGothic16-Regular"
        case .changa:
            return "Changa-Regular"
        case .notoKufiArabic:
            return "NotoKufiArabic-Regular"
        case .russoOne:
            return "RussoOne-Regular"
        case .jura:
            return "Jura-Regular"
        }
    }

    func font(size: CGFloat, weight: Font.Weight = .regular, design: Font.Design = .default) -> Font {
        guard let postScriptName else {
            return .system(size: size, weight: weight, design: design)
        }

        return .custom(postScriptName, size: adjustedSize(size), relativeTo: .body)
    }

    func uiFont(size: CGFloat, weight: UIFont.Weight = .regular) -> UIFont {
        let adjusted = adjustedSize(size)

        guard let postScriptName else {
            return .systemFont(ofSize: adjusted, weight: weight)
        }

        return UIFont(name: postScriptName, size: adjusted)
            ?? .systemFont(ofSize: adjusted, weight: weight)
    }

    private func adjustedSize(_ size: CGFloat) -> CGFloat {
        switch self {
        case .system:
            return size
        case .vt323:
            return size * 1.18
        case .pressStart2P:
            return size * 0.72
        case .silkscreen:
            return size * 0.92
        case .specialElite:
            return size * 1.05
        case .bitcountSingle:
            return size * 0.92
        case .doto:
            return size * 0.94
        case .sixtyfour:
            return size * 0.88
        case .pixelifySans:
            return size
        case .fusionPixelSimplified, .fusionPixelTraditional, .fusionPixelJapanese:
            return size * 0.98
        case .dotGothic16:
            return size * 0.94
        case .changa:
            return size * 0.96
        case .notoKufiArabic:
            return size * 0.92
        case .russoOne:
            return size * 0.96
        case .jura:
            return size
        }
    }
}

private struct InterfaceRetroFontEnvironmentKey: EnvironmentKey {
    static let defaultValue = InterfaceRetroFont.system
}

extension EnvironmentValues {
    var interfaceRetroFont: InterfaceRetroFont {
        get { self[InterfaceRetroFontEnvironmentKey.self] }
        set { self[InterfaceRetroFontEnvironmentKey.self] = newValue }
    }
}

private struct RetroUIFontModifier: ViewModifier {
    @Environment(\.interfaceRetroFont) private var interfaceRetroFont

    let size: CGFloat
    let weight: Font.Weight
    let design: Font.Design

    func body(content: Content) -> some View {
        content.font(interfaceRetroFont.font(size: size, weight: weight, design: design))
    }
}

extension View {
    func retroFont(size: CGFloat, weight: Font.Weight = .regular, design: Font.Design = .default) -> some View {
        modifier(RetroUIFontModifier(size: size, weight: weight, design: design))
    }

    func recordingTagToast(_ toast: Binding<RecordingTagToast?>) -> some View {
        modifier(RecordingTagToastModifier(toast: toast))
    }
}

enum AppCopy: Hashable {
    case alertTitle
    case ok
    case settings
    case done
    case source
    case currentSource
    case sourcePickerTitle
    case sourcePickerMessage
    case sourceUnavailable
    case refreshSource
    case noSource
    case noInputs
    case recentRecordings
    case all
    case noRecordings
    case viewHistoryFormat
    case transcribe
    case transcript
    case copyText
    case delete
    case select
    case selectedCountFormat
    case history
    case characterCountFormat
    case noTranscript
    case appLanguage
    case transcriptionModel
    case followSystem
    case followSystemSubtitle
    case cassetteStyle
    case current
    case manualInput
    case use
    case availableLanguages
    case searchLanguage
    case recognitionLanguage
    case interfaceTheme
    case interfaceFont
    case audioRecordingSettings
    case audioFileFormat
    case audioSampleRate
    case audioBitDepth
    case cancel
    case noiseReduction
    case noiseReductionMode
    case noiseReductionOff
    case noiseReductionOffSubtitle
    case rnnoiseTitle
    case rnnoiseSubtitle
    case deepFilterNetV3Title
    case deepFilterNetV3Subtitle
    case dtlnTitle
    case dtlnSubtitle
    case requiresRuntime
    case share
    case liveText
    case liveTextPlaceholder
    case startRec
    case recordingInProgress
    case recordingPaused
    case removeSilence
    case removingSilence
    case removeSilenceProcessingDetail
    case silenceReducedDuration
    case silenceSegmentsDetected
    case silenceProcessedDuration
    case saveAsFilename
    case discard
    case confirmSaveAs
    case retranscribingTranscript
    case retranscriptionReviewDetail
    case originalTranscriptEmpty
    case updatedTranscriptEmpty
    case originalTranscriptDifferences
    case updatedTranscriptDifferences
    case beforeRecognition
    case afterRecognition
    case confirmReplaceTranscript
    case confirmOverwrite
    case retranscribe
}

extension AppCopy {
    var zhHans: String {
        switch self {
        case .alertTitle:
            return "提示"
        case .ok:
            return "好"
        case .settings:
            return "设置"
        case .done:
            return "完成"
        case .source:
            return "音源"
        case .currentSource:
            return "当前音源"
        case .sourcePickerTitle:
            return "切换音源"
        case .sourcePickerMessage:
            return "默认会自动切换到最新检测到的音源。"
        case .sourceUnavailable:
            return "音源不可用"
        case .refreshSource:
            return "刷新音源"
        case .noSource:
            return "无音源"
        case .noInputs:
            return "未检测到可用输入"
        case .recentRecordings:
            return "最近录音"
        case .all:
            return "全部"
        case .noRecordings:
            return "暂无录音"
        case .viewHistoryFormat:
            return "查看 %d 条历史录音"
        case .transcribe:
            return "转文本"
        case .transcript:
            return "转写文本"
        case .copyText:
            return "复制文本"
        case .delete:
            return "删除"
        case .select:
            return "选择"
        case .selectedCountFormat:
            return "已选择 %d 条"
        case .history:
            return "历史录音"
        case .characterCountFormat:
            return "%d 字"
        case .noTranscript:
            return "暂无转写文本"
        case .appLanguage:
            return "APP 语言"
        case .transcriptionModel:
            return "语音识别模型"
        case .followSystem:
            return "跟随系统"
        case .followSystemSubtitle:
            return "使用 iPhone 当前语言"
        case .cassetteStyle:
            return "磁带样式"
        case .current:
            return "当前"
        case .manualInput:
            return "手动输入"
        case .use:
            return "使用"
        case .availableLanguages:
            return "可选语言"
        case .searchLanguage:
            return "搜索语言或代码"
        case .recognitionLanguage:
            return "识别语言"
        case .interfaceTheme:
            return "界面主题"
        case .interfaceFont:
            return "界面字体"
        case .audioRecordingSettings:
            return "音频录制"
        case .audioFileFormat:
            return "文件格式"
        case .audioSampleRate:
            return "采样率"
        case .audioBitDepth:
            return "位数深度"
        case .cancel:
            return "取消"
        case .noiseReduction:
            return "降噪"
        case .noiseReductionMode:
            return "RNNoise"
        case .noiseReductionOff:
            return "关闭"
        case .noiseReductionOffSubtitle:
            return "原始录音"
        case .rnnoiseTitle:
            return "RNNoise"
        case .rnnoiseSubtitle:
            return "已内置，低延迟"
        case .deepFilterNetV3Title:
            return "DeepFilterNet V3"
        case .deepFilterNetV3Subtitle:
            return "高质量神经网络降噪"
        case .dtlnTitle:
            return "DTLN"
        case .dtlnSubtitle:
            return "ONNX 本地实时模型"
        case .requiresRuntime:
            return "需运行时"
        case .share:
            return "分享"
        case .liveText:
            return "实时文本"
        case .liveTextPlaceholder:
            return "正在识别语音输入..."
        case .startRec:
            return "开始录制"
        case .recordingInProgress:
            return "录音中"
        case .recordingPaused:
            return "录音已暂停"
        case .removeSilence:
            return "删除空白"
        case .removingSilence:
            return "正在删除空白"
        case .removeSilenceProcessingDetail:
            return "正在分析并拼接有效音频"
        case .silenceReducedDuration:
            return "缩减空白时长"
        case .silenceSegmentsDetected:
            return "检测到空白段"
        case .silenceProcessedDuration:
            return "处理后时长"
        case .saveAsFilename:
            return "另存为文件名"
        case .discard:
            return "放弃"
        case .confirmSaveAs:
            return "确认另存"
        case .retranscribingTranscript:
            return "正在重新识别文字"
        case .retranscriptionReviewDetail:
            return "处理完成后会显示差异确认"
        case .originalTranscriptEmpty:
            return "识别前为空"
        case .updatedTranscriptEmpty:
            return "识别后为空"
        case .originalTranscriptDifferences:
            return "旧文本差异"
        case .updatedTranscriptDifferences:
            return "新文本差异"
        case .beforeRecognition:
            return "识别前"
        case .afterRecognition:
            return "识别后"
        case .confirmReplaceTranscript:
            return "确认覆盖文本"
        case .confirmOverwrite:
            return "确认覆盖"
        case .retranscribe:
            return "重新识别"
        }
    }

    var english: String {
        switch self {
        case .alertTitle:
            return "Notice"
        case .ok:
            return "OK"
        case .settings:
            return "Settings"
        case .done:
            return "Done"
        case .source:
            return "Input"
        case .currentSource:
            return "Current Input"
        case .sourcePickerTitle:
            return "Switch Input"
        case .sourcePickerMessage:
            return "The latest detected input is selected automatically by default."
        case .sourceUnavailable:
            return "No Input"
        case .refreshSource:
            return "Refresh Inputs"
        case .noSource:
            return "No Input"
        case .noInputs:
            return "No input detected"
        case .recentRecordings:
            return "Recent Recordings"
        case .all:
            return "All"
        case .noRecordings:
            return "No recordings yet"
        case .viewHistoryFormat:
            return "View %d recordings"
        case .transcribe:
            return "Transcribe"
        case .transcript:
            return "Transcript"
        case .copyText:
            return "Copy Text"
        case .delete:
            return "Delete"
        case .select:
            return "Select"
        case .selectedCountFormat:
            return "%d selected"
        case .history:
            return "History"
        case .characterCountFormat:
            return "%d chars"
        case .noTranscript:
            return "No transcript available"
        case .appLanguage:
            return "App Language"
        case .transcriptionModel:
            return "Speech Model"
        case .followSystem:
            return "Follow System"
        case .followSystemSubtitle:
            return "Use the current iPhone language"
        case .cassetteStyle:
            return "Cassette Style"
        case .current:
            return "Current"
        case .manualInput:
            return "Manual Entry"
        case .use:
            return "Use"
        case .availableLanguages:
            return "Available Languages"
        case .searchLanguage:
            return "Search language or code"
        case .recognitionLanguage:
            return "Recognition Language"
        case .interfaceTheme:
            return "Interface Theme"
        case .interfaceFont:
            return "Interface Font"
        case .audioRecordingSettings:
            return "Audio Recording"
        case .audioFileFormat:
            return "File Format"
        case .audioSampleRate:
            return "Sample Rate"
        case .audioBitDepth:
            return "Bit Depth"
        case .cancel:
            return "Cancel"
        case .noiseReduction:
            return "Noise Reduction"
        case .noiseReductionMode:
            return "RNNoise"
        case .noiseReductionOff:
            return "Off"
        case .noiseReductionOffSubtitle:
            return "Raw recording"
        case .rnnoiseTitle:
            return "RNNoise"
        case .rnnoiseSubtitle:
            return "Built in, low latency"
        case .deepFilterNetV3Title:
            return "DeepFilterNet V3"
        case .deepFilterNetV3Subtitle:
            return "High-quality neural denoising"
        case .dtlnTitle:
            return "DTLN"
        case .dtlnSubtitle:
            return "Local ONNX real-time model"
        case .requiresRuntime:
            return "Runtime needed"
        case .share:
            return "Share"
        case .liveText:
            return "Live Text"
        case .liveTextPlaceholder:
            return "Listening for speech..."
        case .startRec:
            return "Start Rec"
        case .recordingInProgress:
            return "Recording"
        case .recordingPaused:
            return "Recording Paused"
        case .removeSilence:
            return "Remove Silence"
        case .removingSilence:
            return "Removing Silence"
        case .removeSilenceProcessingDetail:
            return "Analyzing and joining audible audio"
        case .silenceReducedDuration:
            return "Silence Removed"
        case .silenceSegmentsDetected:
            return "Silent Segments Detected"
        case .silenceProcessedDuration:
            return "Processed Duration"
        case .saveAsFilename:
            return "Save As Filename"
        case .discard:
            return "Discard"
        case .confirmSaveAs:
            return "Save Copy"
        case .retranscribingTranscript:
            return "Re-recognizing Transcript"
        case .retranscriptionReviewDetail:
            return "The differences will be shown for confirmation when processing is complete"
        case .originalTranscriptEmpty:
            return "Original transcript is empty"
        case .updatedTranscriptEmpty:
            return "New transcript is empty"
        case .originalTranscriptDifferences:
            return "Original text differences"
        case .updatedTranscriptDifferences:
            return "New text differences"
        case .beforeRecognition:
            return "Before recognition"
        case .afterRecognition:
            return "After recognition"
        case .confirmReplaceTranscript:
            return "Confirm Replace Text"
        case .confirmOverwrite:
            return "Confirm Replace"
        case .retranscribe:
            return "Re-recognize"
        }
    }
}

private extension AppCopy {
    var zhHant: String {
        localized([
            .alertTitle: "提示",
            .ok: "好",
            .settings: "設定",
            .done: "完成",
            .source: "音源",
            .currentSource: "目前音源",
            .sourcePickerTitle: "切換音源",
            .sourcePickerMessage: "預設會自動切換到最新偵測到的音源。",
            .sourceUnavailable: "音源不可用",
            .refreshSource: "重新整理音源",
            .noSource: "無音源",
            .noInputs: "未偵測到可用輸入",
            .recentRecordings: "最近錄音",
            .all: "全部",
            .noRecordings: "暫無錄音",
            .viewHistoryFormat: "查看 %d 筆歷史錄音",
            .transcribe: "轉文字",
            .transcript: "轉寫文字",
            .copyText: "複製文字",
            .delete: "刪除",
            .select: "選擇",
            .selectedCountFormat: "已選擇 %d 筆",
            .history: "歷史錄音",
            .characterCountFormat: "%d 字",
            .noTranscript: "暫無轉寫文字",
            .appLanguage: "APP 語言",
            .transcriptionModel: "語音識別模型",
            .followSystem: "跟隨系統",
            .followSystemSubtitle: "使用 iPhone 目前語言",
            .cassetteStyle: "磁帶樣式",
            .current: "目前",
            .manualInput: "手動輸入",
            .use: "使用",
            .availableLanguages: "可選語言",
            .searchLanguage: "搜尋語言或代碼",
            .recognitionLanguage: "識別語言",
            .interfaceTheme: "介面主題",
            .cancel: "取消",
            .noiseReduction: "降噪",
            .noiseReductionMode: "RNNoise",
            .noiseReductionOff: "關閉",
            .noiseReductionOffSubtitle: "原始錄音",
            .rnnoiseTitle: "RNNoise",
            .rnnoiseSubtitle: "已內建，低延遲",
            .deepFilterNetV3Title: "DeepFilterNet V3",
            .deepFilterNetV3Subtitle: "高品質神經網路降噪",
            .dtlnTitle: "DTLN",
            .dtlnSubtitle: "ONNX 本地即時模型",
            .requiresRuntime: "需執行環境",
            .share: "分享",
            .liveText: "即時文字",
            .liveTextPlaceholder: "正在識別語音輸入...",
            .startRec: "開始錄製",
            .recordingInProgress: "錄音中",
            .recordingPaused: "錄音已暫停",
            .removeSilence: "刪除空白",
            .removingSilence: "正在刪除空白",
            .removeSilenceProcessingDetail: "正在分析並串接有效音訊",
            .silenceReducedDuration: "縮減空白時長",
            .silenceSegmentsDetected: "偵測到空白段",
            .silenceProcessedDuration: "處理後時長",
            .saveAsFilename: "另存為檔案名稱",
            .discard: "放棄",
            .confirmSaveAs: "確認另存",
            .retranscribingTranscript: "正在重新辨識文字",
            .retranscriptionReviewDetail: "處理完成後會顯示差異確認",
            .originalTranscriptEmpty: "辨識前為空",
            .updatedTranscriptEmpty: "辨識後為空",
            .originalTranscriptDifferences: "舊文字差異",
            .updatedTranscriptDifferences: "新文字差異",
            .beforeRecognition: "辨識前",
            .afterRecognition: "辨識後",
            .confirmReplaceTranscript: "確認覆蓋文字",
            .confirmOverwrite: "確認覆蓋",
            .retranscribe: "重新辨識"
        ])
    }

    var spanish: String {
        localized([
            .alertTitle: "Aviso",
            .ok: "Aceptar",
            .settings: "Ajustes",
            .done: "Hecho",
            .source: "Entrada",
            .currentSource: "Entrada actual",
            .sourcePickerTitle: "Cambiar entrada",
            .sourcePickerMessage: "La entrada detectada más reciente se selecciona automáticamente.",
            .sourceUnavailable: "Entrada no disponible",
            .refreshSource: "Actualizar entradas",
            .noSource: "Sin entrada",
            .noInputs: "No se detectó entrada",
            .recentRecordings: "Grabaciones recientes",
            .all: "Todo",
            .noRecordings: "Sin grabaciones",
            .viewHistoryFormat: "Ver %d grabaciones",
            .transcribe: "Transcribir",
            .transcript: "Transcripción",
            .copyText: "Copiar texto",
            .delete: "Eliminar",
            .select: "Seleccionar",
            .selectedCountFormat: "%d seleccionadas",
            .history: "Historial",
            .characterCountFormat: "%d caracteres",
            .noTranscript: "No hay transcripción",
            .appLanguage: "Idioma de la app",
            .transcriptionModel: "Modelo de voz",
            .followSystem: "Seguir sistema",
            .followSystemSubtitle: "Usar el idioma actual del iPhone",
            .cassetteStyle: "Estilo de casete",
            .current: "Actual",
            .manualInput: "Entrada manual",
            .use: "Usar",
            .availableLanguages: "Idiomas disponibles",
            .searchLanguage: "Buscar idioma o código",
            .recognitionLanguage: "Idioma de reconocimiento",
            .interfaceTheme: "Tema de interfaz",
            .cancel: "Cancelar",
            .noiseReduction: "Reducción de ruido",
            .noiseReductionOff: "Desactivado",
            .noiseReductionOffSubtitle: "Grabación original",
            .rnnoiseSubtitle: "Integrado, baja latencia",
            .deepFilterNetV3Subtitle: "Reducción neuronal de alta calidad",
            .dtlnSubtitle: "Modelo ONNX local en tiempo real",
            .requiresRuntime: "Requiere runtime",
            .share: "Compartir",
            .liveText: "Texto en vivo",
            .liveTextPlaceholder: "Escuchando voz...",
            .startRec: "Iniciar",
            .recordingInProgress: "Grabando",
            .recordingPaused: "Grabación en pausa",
            .removeSilence: "Quitar silencios",
            .removingSilence: "Quitando silencios",
            .removeSilenceProcessingDetail: "Analizando y uniendo el audio audible",
            .silenceReducedDuration: "Silencio eliminado",
            .silenceSegmentsDetected: "Segmentos silenciosos detectados",
            .silenceProcessedDuration: "Duración procesada",
            .saveAsFilename: "Guardar con nombre",
            .discard: "Descartar",
            .confirmSaveAs: "Guardar copia",
            .retranscribingTranscript: "Retranscribiendo texto",
            .retranscriptionReviewDetail: "Al terminar se mostrarán las diferencias para confirmar",
            .originalTranscriptEmpty: "La transcripción original está vacía",
            .updatedTranscriptEmpty: "La nueva transcripción está vacía",
            .originalTranscriptDifferences: "Diferencias del texto original",
            .updatedTranscriptDifferences: "Diferencias del texto nuevo",
            .beforeRecognition: "Antes del reconocimiento",
            .afterRecognition: "Después del reconocimiento",
            .confirmReplaceTranscript: "Confirmar reemplazo de texto",
            .confirmOverwrite: "Confirmar reemplazo",
            .retranscribe: "Volver a reconocer"
        ])
    }

    var arabic: String {
        localized([
            .alertTitle: "تنبيه",
            .ok: "حسنًا",
            .settings: "الإعدادات",
            .done: "تم",
            .source: "الإدخال",
            .currentSource: "الإدخال الحالي",
            .sourcePickerTitle: "تبديل الإدخال",
            .sourcePickerMessage: "يتم اختيار أحدث إدخال مكتشف تلقائيًا.",
            .sourceUnavailable: "الإدخال غير متاح",
            .refreshSource: "تحديث الإدخالات",
            .noSource: "لا يوجد إدخال",
            .noInputs: "لم يتم اكتشاف إدخال",
            .recentRecordings: "التسجيلات الأخيرة",
            .all: "الكل",
            .noRecordings: "لا توجد تسجيلات",
            .viewHistoryFormat: "عرض %d تسجيلات",
            .transcribe: "تحويل لنص",
            .transcript: "النص",
            .copyText: "نسخ النص",
            .delete: "حذف",
            .select: "تحديد",
            .selectedCountFormat: "تم تحديد %d",
            .history: "السجل",
            .characterCountFormat: "%d حرف",
            .noTranscript: "لا يوجد نص مكتوب",
            .appLanguage: "لغة التطبيق",
            .transcriptionModel: "نموذج الكلام",
            .followSystem: "اتباع النظام",
            .followSystemSubtitle: "استخدام لغة iPhone الحالية",
            .cassetteStyle: "نمط الشريط",
            .current: "الحالي",
            .manualInput: "إدخال يدوي",
            .use: "استخدام",
            .availableLanguages: "اللغات المتاحة",
            .searchLanguage: "ابحث عن لغة أو رمز",
            .recognitionLanguage: "لغة التعرف",
            .interfaceTheme: "سمة الواجهة",
            .cancel: "إلغاء",
            .noiseReduction: "تقليل الضوضاء",
            .noiseReductionOff: "إيقاف",
            .noiseReductionOffSubtitle: "تسجيل أصلي",
            .rnnoiseSubtitle: "مدمج، بزمن تأخير منخفض",
            .deepFilterNetV3Subtitle: "تقليل ضوضاء عصبي عالي الجودة",
            .dtlnSubtitle: "نموذج ONNX محلي فوري",
            .requiresRuntime: "يتطلب runtime",
            .share: "مشاركة",
            .liveText: "نص مباشر",
            .liveTextPlaceholder: "جار الاستماع للصوت...",
            .startRec: "بدء التسجيل",
            .recordingInProgress: "جارٍ التسجيل",
            .recordingPaused: "التسجيل متوقف مؤقتًا",
            .removeSilence: "إزالة الصمت",
            .removingSilence: "تتم إزالة الصمت",
            .removeSilenceProcessingDetail: "جار تحليل ودمج الصوت المسموع",
            .silenceReducedDuration: "الصمت المُزال",
            .silenceSegmentsDetected: "المقاطع الصامتة المكتشفة",
            .silenceProcessedDuration: "المدة بعد المعالجة",
            .saveAsFilename: "حفظ باسم",
            .discard: "تجاهل",
            .confirmSaveAs: "حفظ نسخة",
            .retranscribingTranscript: "جارٍ إعادة تحويل التسجيل إلى نص",
            .retranscriptionReviewDetail: "ستظهر الفروقات للتأكيد عند اكتمال المعالجة",
            .originalTranscriptEmpty: "النص الأصلي فارغ",
            .updatedTranscriptEmpty: "النص الجديد فارغ",
            .originalTranscriptDifferences: "اختلافات النص الأصلي",
            .updatedTranscriptDifferences: "اختلافات النص الجديد",
            .beforeRecognition: "قبل التعرّف",
            .afterRecognition: "بعد التعرّف",
            .confirmReplaceTranscript: "تأكيد استبدال النص",
            .confirmOverwrite: "تأكيد الاستبدال",
            .retranscribe: "إعادة التعرّف"
        ])
    }

    var portuguese: String {
        localized([
            .alertTitle: "Aviso",
            .ok: "OK",
            .settings: "Ajustes",
            .done: "Concluído",
            .source: "Entrada",
            .currentSource: "Entrada atual",
            .sourcePickerTitle: "Trocar entrada",
            .sourcePickerMessage: "A entrada detectada mais recente é selecionada automaticamente.",
            .sourceUnavailable: "Entrada indisponível",
            .refreshSource: "Atualizar entradas",
            .noSource: "Sem entrada",
            .noInputs: "Nenhuma entrada detectada",
            .recentRecordings: "Gravações recentes",
            .all: "Tudo",
            .noRecordings: "Sem gravações",
            .viewHistoryFormat: "Ver %d gravações",
            .transcribe: "Transcrever",
            .transcript: "Transcrição",
            .copyText: "Copiar texto",
            .delete: "Excluir",
            .select: "Selecionar",
            .selectedCountFormat: "%d selecionadas",
            .history: "Histórico",
            .characterCountFormat: "%d caracteres",
            .noTranscript: "Nenhuma transcrição disponível",
            .appLanguage: "Idioma do app",
            .transcriptionModel: "Modelo de fala",
            .followSystem: "Seguir sistema",
            .followSystemSubtitle: "Usar o idioma atual do iPhone",
            .cassetteStyle: "Estilo da fita",
            .current: "Atual",
            .manualInput: "Entrada manual",
            .use: "Usar",
            .availableLanguages: "Idiomas disponíveis",
            .searchLanguage: "Buscar idioma ou código",
            .recognitionLanguage: "Idioma de reconhecimento",
            .interfaceTheme: "Tema da interface",
            .cancel: "Cancelar",
            .noiseReduction: "Redução de ruído",
            .noiseReductionOff: "Desativado",
            .noiseReductionOffSubtitle: "Gravação original",
            .rnnoiseSubtitle: "Integrado, baixa latência",
            .deepFilterNetV3Subtitle: "Redução neural de alta qualidade",
            .dtlnSubtitle: "Modelo ONNX local em tempo real",
            .requiresRuntime: "Requer runtime",
            .share: "Compartilhar",
            .liveText: "Texto ao vivo",
            .liveTextPlaceholder: "Ouvindo fala...",
            .startRec: "Iniciar",
            .recordingInProgress: "Gravando",
            .recordingPaused: "Gravação pausada",
            .removeSilence: "Remover silêncios",
            .removingSilence: "Removendo silêncios",
            .removeSilenceProcessingDetail: "Analisando e unindo o áudio audível",
            .silenceReducedDuration: "Silêncio removido",
            .silenceSegmentsDetected: "Trechos silenciosos detectados",
            .silenceProcessedDuration: "Duração processada",
            .saveAsFilename: "Salvar como",
            .discard: "Descartar",
            .confirmSaveAs: "Salvar cópia",
            .retranscribingTranscript: "Retranscrevendo texto",
            .retranscriptionReviewDetail: "As diferenças serão exibidas para confirmação ao concluir",
            .originalTranscriptEmpty: "A transcrição original está vazia",
            .updatedTranscriptEmpty: "A nova transcrição está vazia",
            .originalTranscriptDifferences: "Diferenças do texto original",
            .updatedTranscriptDifferences: "Diferenças do novo texto",
            .beforeRecognition: "Antes do reconhecimento",
            .afterRecognition: "Após o reconhecimento",
            .confirmReplaceTranscript: "Confirmar substituição do texto",
            .confirmOverwrite: "Confirmar substituição",
            .retranscribe: "Reconhecer novamente"
        ])
    }

    var russian: String {
        localized([
            .alertTitle: "Уведомление",
            .ok: "OK",
            .settings: "Настройки",
            .done: "Готово",
            .source: "Вход",
            .currentSource: "Текущий вход",
            .sourcePickerTitle: "Сменить вход",
            .sourcePickerMessage: "Последний обнаруженный вход выбирается автоматически.",
            .sourceUnavailable: "Вход недоступен",
            .refreshSource: "Обновить входы",
            .noSource: "Нет входа",
            .noInputs: "Входы не найдены",
            .recentRecordings: "Недавние записи",
            .all: "Все",
            .noRecordings: "Записей пока нет",
            .viewHistoryFormat: "Показать %d записей",
            .transcribe: "Распознать",
            .transcript: "Текст",
            .copyText: "Копировать текст",
            .delete: "Удалить",
            .select: "Выбрать",
            .selectedCountFormat: "Выбрано: %d",
            .history: "История",
            .characterCountFormat: "%d симв.",
            .noTranscript: "Текст отсутствует",
            .appLanguage: "Язык приложения",
            .transcriptionModel: "Модель речи",
            .followSystem: "Как в системе",
            .followSystemSubtitle: "Использовать текущий язык iPhone",
            .cassetteStyle: "Стиль кассеты",
            .current: "Текущий",
            .manualInput: "Ручной ввод",
            .use: "Использовать",
            .availableLanguages: "Доступные языки",
            .searchLanguage: "Поиск языка или кода",
            .recognitionLanguage: "Язык распознавания",
            .interfaceTheme: "Тема интерфейса",
            .cancel: "Отмена",
            .noiseReduction: "Шумоподавление",
            .noiseReductionOff: "Выкл.",
            .noiseReductionOffSubtitle: "Исходная запись",
            .rnnoiseSubtitle: "Встроено, малая задержка",
            .deepFilterNetV3Subtitle: "Нейронное шумоподавление высокого качества",
            .dtlnSubtitle: "Локальная ONNX-модель в реальном времени",
            .requiresRuntime: "Нужен runtime",
            .share: "Поделиться",
            .liveText: "Живой текст",
            .liveTextPlaceholder: "Слушаю речь...",
            .startRec: "Начать",
            .recordingInProgress: "Идёт запись",
            .recordingPaused: "Запись приостановлена",
            .removeSilence: "Удалить тишину",
            .removingSilence: "Удаление тишины",
            .removeSilenceProcessingDetail: "Анализ и объединение слышимого аудио",
            .silenceReducedDuration: "Удалено тишины",
            .silenceSegmentsDetected: "Найдено тихих фрагментов",
            .silenceProcessedDuration: "Длительность после обработки",
            .saveAsFilename: "Сохранить как",
            .discard: "Отменить",
            .confirmSaveAs: "Сохранить копию",
            .retranscribingTranscript: "Повторное распознавание текста",
            .retranscriptionReviewDetail: "После обработки будут показаны различия для подтверждения",
            .originalTranscriptEmpty: "Исходный текст пуст",
            .updatedTranscriptEmpty: "Новый текст пуст",
            .originalTranscriptDifferences: "Различия исходного текста",
            .updatedTranscriptDifferences: "Различия нового текста",
            .beforeRecognition: "До распознавания",
            .afterRecognition: "После распознавания",
            .confirmReplaceTranscript: "Подтвердить замену текста",
            .confirmOverwrite: "Подтвердить замену",
            .retranscribe: "Распознать заново"
        ])
    }

    var japanese: String {
        localized([
            .alertTitle: "通知",
            .ok: "OK",
            .settings: "設定",
            .done: "完了",
            .source: "入力",
            .currentSource: "現在の入力",
            .sourcePickerTitle: "入力を切替",
            .sourcePickerMessage: "最後に検出された入力を自動選択します。",
            .sourceUnavailable: "入力不可",
            .refreshSource: "入力を更新",
            .noSource: "入力なし",
            .noInputs: "利用可能な入力がありません",
            .recentRecordings: "最近の録音",
            .all: "すべて",
            .noRecordings: "録音はまだありません",
            .viewHistoryFormat: "%d 件の録音を表示",
            .transcribe: "文字起こし",
            .transcript: "文字起こし",
            .copyText: "テキストをコピー",
            .delete: "削除",
            .select: "選択",
            .selectedCountFormat: "%d 件選択中",
            .history: "履歴",
            .characterCountFormat: "%d 文字",
            .noTranscript: "文字起こしはありません",
            .appLanguage: "アプリ言語",
            .transcriptionModel: "音声モデル",
            .followSystem: "システムに従う",
            .followSystemSubtitle: "現在の iPhone 言語を使用",
            .cassetteStyle: "カセットスタイル",
            .current: "現在",
            .manualInput: "手動入力",
            .use: "使用",
            .availableLanguages: "利用可能な言語",
            .searchLanguage: "言語またはコードを検索",
            .recognitionLanguage: "認識言語",
            .interfaceTheme: "インターフェーステーマ",
            .cancel: "キャンセル",
            .noiseReduction: "ノイズ低減",
            .noiseReductionOff: "オフ",
            .noiseReductionOffSubtitle: "元の録音",
            .rnnoiseSubtitle: "内蔵、低遅延",
            .deepFilterNetV3Subtitle: "高品質ニューラルノイズ低減",
            .dtlnSubtitle: "ローカル ONNX リアルタイムモデル",
            .requiresRuntime: "Runtime が必要",
            .share: "共有",
            .liveText: "ライブテキスト",
            .liveTextPlaceholder: "音声を認識中...",
            .startRec: "録音開始",
            .recordingInProgress: "録音中",
            .recordingPaused: "録音を一時停止中",
            .removeSilence: "無音を削除",
            .removingSilence: "無音を削除中",
            .removeSilenceProcessingDetail: "有効な音声を解析・結合中",
            .silenceReducedDuration: "削減した無音時間",
            .silenceSegmentsDetected: "検出した無音区間",
            .silenceProcessedDuration: "処理後の長さ",
            .saveAsFilename: "別名で保存",
            .discard: "破棄",
            .confirmSaveAs: "コピーを保存",
            .retranscribingTranscript: "文字を再認識中",
            .retranscriptionReviewDetail: "処理完了後に差分を確認できます",
            .originalTranscriptEmpty: "認識前の文字起こしは空です",
            .updatedTranscriptEmpty: "新しい文字起こしは空です",
            .originalTranscriptDifferences: "元のテキストの差分",
            .updatedTranscriptDifferences: "新しいテキストの差分",
            .beforeRecognition: "認識前",
            .afterRecognition: "認識後",
            .confirmReplaceTranscript: "テキスト置換の確認",
            .confirmOverwrite: "置換を確認",
            .retranscribe: "再認識"
        ])
    }

    var german: String {
        localized([
            .alertTitle: "Hinweis",
            .ok: "OK",
            .settings: "Einstellungen",
            .done: "Fertig",
            .source: "Eingang",
            .currentSource: "Aktueller Eingang",
            .sourcePickerTitle: "Eingang wechseln",
            .sourcePickerMessage: "Der zuletzt erkannte Eingang wird automatisch gewählt.",
            .sourceUnavailable: "Eingang nicht verfügbar",
            .refreshSource: "Eingänge aktualisieren",
            .noSource: "Kein Eingang",
            .noInputs: "Kein Eingang erkannt",
            .recentRecordings: "Letzte Aufnahmen",
            .all: "Alle",
            .noRecordings: "Noch keine Aufnahmen",
            .viewHistoryFormat: "%d Aufnahmen anzeigen",
            .transcribe: "Transkribieren",
            .transcript: "Transkript",
            .copyText: "Text kopieren",
            .delete: "Löschen",
            .select: "Auswählen",
            .selectedCountFormat: "%d ausgewählt",
            .history: "Verlauf",
            .characterCountFormat: "%d Zeichen",
            .noTranscript: "Kein Transkript verfügbar",
            .appLanguage: "App-Sprache",
            .transcriptionModel: "Sprachmodell",
            .followSystem: "System folgen",
            .followSystemSubtitle: "Aktuelle iPhone-Sprache verwenden",
            .cassetteStyle: "Kassettenstil",
            .current: "Aktuell",
            .manualInput: "Manuelle Eingabe",
            .use: "Verwenden",
            .availableLanguages: "Verfügbare Sprachen",
            .searchLanguage: "Sprache oder Code suchen",
            .recognitionLanguage: "Erkennungssprache",
            .interfaceTheme: "Oberflächenthema",
            .cancel: "Abbrechen",
            .noiseReduction: "Rauschminderung",
            .noiseReductionOff: "Aus",
            .noiseReductionOffSubtitle: "Originalaufnahme",
            .rnnoiseSubtitle: "Integriert, geringe Latenz",
            .deepFilterNetV3Subtitle: "Hochwertige neuronale Rauschminderung",
            .dtlnSubtitle: "Lokales ONNX-Echtzeitmodell",
            .requiresRuntime: "Runtime nötig",
            .share: "Teilen",
            .liveText: "Live-Text",
            .liveTextPlaceholder: "Sprache wird erkannt...",
            .startRec: "Start",
            .recordingInProgress: "Aufnahme läuft",
            .recordingPaused: "Aufnahme pausiert",
            .removeSilence: "Stille entfernen",
            .removingSilence: "Stille wird entfernt",
            .removeSilenceProcessingDetail: "Hörbares Audio wird analysiert und verbunden",
            .silenceReducedDuration: "Entfernte Stille",
            .silenceSegmentsDetected: "Erkannte stille Abschnitte",
            .silenceProcessedDuration: "Verarbeitete Dauer",
            .saveAsFilename: "Speichern unter",
            .discard: "Verwerfen",
            .confirmSaveAs: "Kopie speichern",
            .retranscribingTranscript: "Text wird neu erkannt",
            .retranscriptionReviewDetail: "Nach Abschluss werden die Unterschiede zur Bestätigung angezeigt",
            .originalTranscriptEmpty: "Der ursprüngliche Text ist leer",
            .updatedTranscriptEmpty: "Der neue Text ist leer",
            .originalTranscriptDifferences: "Unterschiede im ursprünglichen Text",
            .updatedTranscriptDifferences: "Unterschiede im neuen Text",
            .beforeRecognition: "Vor der Erkennung",
            .afterRecognition: "Nach der Erkennung",
            .confirmReplaceTranscript: "Textersetzung bestätigen",
            .confirmOverwrite: "Ersetzen bestätigen",
            .retranscribe: "Erneut erkennen"
        ])
    }

    var french: String {
        localized([
            .alertTitle: "Avis",
            .ok: "OK",
            .settings: "Réglages",
            .done: "Terminé",
            .source: "Entrée",
            .currentSource: "Entrée actuelle",
            .sourcePickerTitle: "Changer d’entrée",
            .sourcePickerMessage: "La dernière entrée détectée est sélectionnée automatiquement.",
            .sourceUnavailable: "Entrée indisponible",
            .refreshSource: "Actualiser les entrées",
            .noSource: "Aucune entrée",
            .noInputs: "Aucune entrée détectée",
            .recentRecordings: "Enregistrements récents",
            .all: "Tout",
            .noRecordings: "Aucun enregistrement",
            .viewHistoryFormat: "Voir %d enregistrements",
            .transcribe: "Transcrire",
            .transcript: "Transcription",
            .copyText: "Copier le texte",
            .delete: "Supprimer",
            .select: "Sélectionner",
            .selectedCountFormat: "%d sélectionnés",
            .history: "Historique",
            .characterCountFormat: "%d caractères",
            .noTranscript: "Aucune transcription disponible",
            .appLanguage: "Langue de l’app",
            .transcriptionModel: "Modèle vocal",
            .followSystem: "Suivre le système",
            .followSystemSubtitle: "Utiliser la langue actuelle de l’iPhone",
            .cassetteStyle: "Style cassette",
            .current: "Actuel",
            .manualInput: "Saisie manuelle",
            .use: "Utiliser",
            .availableLanguages: "Langues disponibles",
            .searchLanguage: "Rechercher une langue ou un code",
            .recognitionLanguage: "Langue de reconnaissance",
            .interfaceTheme: "Thème de l’interface",
            .cancel: "Annuler",
            .noiseReduction: "Réduction du bruit",
            .noiseReductionOff: "Désactivé",
            .noiseReductionOffSubtitle: "Enregistrement original",
            .rnnoiseSubtitle: "Intégré, faible latence",
            .deepFilterNetV3Subtitle: "Réduction neuronale de haute qualité",
            .dtlnSubtitle: "Modèle ONNX local en temps réel",
            .requiresRuntime: "Runtime requis",
            .share: "Partager",
            .liveText: "Texte en direct",
            .liveTextPlaceholder: "Écoute de la parole...",
            .startRec: "Démarrer",
            .recordingInProgress: "Enregistrement en cours",
            .recordingPaused: "Enregistrement en pause",
            .removeSilence: "Supprimer les silences",
            .removingSilence: "Suppression des silences",
            .removeSilenceProcessingDetail: "Analyse et assemblage de l’audio audible",
            .silenceReducedDuration: "Silence supprimé",
            .silenceSegmentsDetected: "Segments silencieux détectés",
            .silenceProcessedDuration: "Durée traitée",
            .saveAsFilename: "Enregistrer sous",
            .discard: "Abandonner",
            .confirmSaveAs: "Enregistrer une copie",
            .retranscribingTranscript: "Nouvelle transcription en cours",
            .retranscriptionReviewDetail: "Les différences seront affichées pour confirmation à la fin du traitement",
            .originalTranscriptEmpty: "La transcription d’origine est vide",
            .updatedTranscriptEmpty: "La nouvelle transcription est vide",
            .originalTranscriptDifferences: "Différences du texte d’origine",
            .updatedTranscriptDifferences: "Différences du nouveau texte",
            .beforeRecognition: "Avant la reconnaissance",
            .afterRecognition: "Après la reconnaissance",
            .confirmReplaceTranscript: "Confirmer le remplacement du texte",
            .confirmOverwrite: "Confirmer le remplacement",
            .retranscribe: "Reconnaître à nouveau"
        ])
    }

    private func localized(_ values: [AppCopy: String]) -> String {
        values[self] ?? english
    }
}

private struct AppLanguageEnvironmentKey: EnvironmentKey {
    static let defaultValue = AppLanguage.system
}

extension EnvironmentValues {
    var appLanguage: AppLanguage {
        get { self[AppLanguageEnvironmentKey.self] }
        set { self[AppLanguageEnvironmentKey.self] = newValue }
    }
}

extension NoiseReductionMode {
    var iconName: String {
        switch self {
        case .off:
            return "waveform.slash"
        case .rnnoise:
            return "waveform.badge.magnifyingglass"
        case .deepFilterNetV3:
            return "brain.head.profile"
        case .dtln:
            return "cpu"
        }
    }

    func title(language: AppLanguage) -> String {
        switch self {
        case .off:
            return language.text(.noiseReductionOff)
        case .rnnoise:
            return language.text(.rnnoiseTitle)
        case .deepFilterNetV3:
            return language.text(.deepFilterNetV3Title)
        case .dtln:
            return language.text(.dtlnTitle)
        }
    }

    func subtitle(language: AppLanguage) -> String {
        guard isAvailable else {
            return language.text(.requiresRuntime)
        }

        switch self {
        case .off:
            return language.text(.noiseReductionOffSubtitle)
        case .rnnoise:
            return language.text(.rnnoiseSubtitle)
        case .deepFilterNetV3:
            return language.text(.deepFilterNetV3Subtitle)
        case .dtln:
            return language.text(.dtlnSubtitle)
        }
    }
}

extension EchoCancellationMode {
    var iconName: String {
        switch self {
        case .off:
            return "speaker.slash"
        case .voiceProcessing:
            return "speaker.wave.2.bubble"
        }
    }

    func title(language: AppLanguage) -> String {
        switch self {
        case .off:
            return localizedTitle(
                language: language,
                zhHans: "关闭",
                zhHant: "關閉",
                english: "Off",
                spanish: "Desactivado",
                arabic: "إيقاف",
                portuguese: "Desativado",
                russian: "Выкл.",
                japanese: "オフ",
                german: "Aus",
                french: "Désactivé"
            )
        case .voiceProcessing:
            return localizedTitle(
                language: language,
                zhHans: "系统 AEC",
                zhHant: "系統 AEC",
                english: "System AEC",
                spanish: "AEC sistema",
                arabic: "AEC النظام",
                portuguese: "AEC sistema",
                russian: "Системный AEC",
                japanese: "システム AEC",
                german: "System-AEC",
                french: "AEC système"
            )
        }
    }

    func subtitle(language: AppLanguage) -> String {
        switch self {
        case .off:
            return localizedTitle(
                language: language,
                zhHans: "不处理回声",
                zhHant: "不處理回聲",
                english: "No echo processing",
                spanish: "Sin eco",
                arabic: "بدون معالجة صدى",
                portuguese: "Sem eco",
                russian: "Без обработки эха",
                japanese: "エコー処理なし",
                german: "Keine Echoverarbeitung",
                french: "Sans traitement d’écho"
            )
        case .voiceProcessing:
            return localizedTitle(
                language: language,
                zhHans: "使用 iOS Voice Processing",
                zhHant: "使用 iOS Voice Processing",
                english: "Uses iOS Voice Processing",
                spanish: "Usa Voice Processing de iOS",
                arabic: "يستخدم معالجة الصوت في iOS",
                portuguese: "Usa Voice Processing do iOS",
                russian: "Использует iOS Voice Processing",
                japanese: "iOS Voice Processing を使用",
                german: "Nutzt iOS Voice Processing",
                french: "Utilise Voice Processing iOS"
            )
        }
    }

    private func localizedTitle(
        language: AppLanguage,
        zhHans: String,
        zhHant: String,
        english: String,
        spanish: String,
        arabic: String,
        portuguese: String,
        russian: String,
        japanese: String,
        german: String,
        french: String
    ) -> String {
        switch language.resolvedLanguage {
        case .system, .simplifiedChinese:
            return zhHans
        case .traditionalChinese:
            return zhHant
        case .english:
            return english
        case .spanish:
            return spanish
        case .arabic:
            return arabic
        case .portuguese:
            return portuguese
        case .russian:
            return russian
        case .japanese:
            return japanese
        case .german:
            return german
        case .french:
            return french
        }
    }
}

extension TranscriptionEngine {
    var iconName: String {
        switch self {
        case .appleSpeech:
            return "waveform.and.person.filled"
        case .whisper:
            return "sparkles"
        case .deepSpeech:
            return "archivebox"
        }
    }

    func title(language: AppLanguage) -> String {
        modelName
    }

    func subtitle(language: AppLanguage) -> String {
        switch self {
        case .appleSpeech:
            return localizedSubtitle(
                language: language,
                zhHans: "系统内置，当前可用",
                zhHant: "系統內建，目前可用",
                english: "Built in, available now",
                spanish: "Integrado, disponible ahora",
                arabic: "مدمج ومتاح الآن",
                portuguese: "Integrado, disponível agora",
                russian: "Встроено, доступно сейчас",
                japanese: "内蔵、現在利用可能",
                german: "Integriert, sofort verfügbar",
                french: "Intégré, disponible maintenant"
            )
        case .whisper:
            return localizedSubtitle(
                language: language,
                zhHans: "OpenAI Whisper，需本地运行时",
                zhHant: "OpenAI Whisper，需本地執行環境",
                english: "OpenAI Whisper, needs local runtime",
                spanish: "OpenAI Whisper, requiere runtime local",
                arabic: "OpenAI Whisper، يتطلب runtime محليًا",
                portuguese: "OpenAI Whisper, requer runtime local",
                russian: "OpenAI Whisper, нужен локальный runtime",
                japanese: "OpenAI Whisper、ローカル Runtime が必要",
                german: "OpenAI Whisper, lokale Runtime nötig",
                french: "OpenAI Whisper, runtime local requis"
            )
        case .deepSpeech:
            return localizedSubtitle(
                language: language,
                zhHans: "Mozilla DeepSpeech，已停止维护",
                zhHant: "Mozilla DeepSpeech，已停止維護",
                english: "Mozilla DeepSpeech, discontinued",
                spanish: "Mozilla DeepSpeech, descontinuado",
                arabic: "Mozilla DeepSpeech، متوقف",
                portuguese: "Mozilla DeepSpeech, descontinuado",
                russian: "Mozilla DeepSpeech, поддержка прекращена",
                japanese: "Mozilla DeepSpeech、開発終了",
                german: "Mozilla DeepSpeech, eingestellt",
                french: "Mozilla DeepSpeech, arrêté"
            )
        }
    }

    func status(language: AppLanguage) -> String {
        guard isAvailable else {
            return language.text(.requiresRuntime)
        }

        return localizedSubtitle(
            language: language,
            zhHans: "可用",
            zhHant: "可用",
            english: "Ready",
            spanish: "Listo",
            arabic: "جاهز",
            portuguese: "Pronto",
            russian: "Готово",
            japanese: "利用可",
            german: "Bereit",
            french: "Prêt"
        )
    }

    private func localizedSubtitle(
        language: AppLanguage,
        zhHans: String,
        zhHant: String,
        english: String,
        spanish: String,
        arabic: String,
        portuguese: String,
        russian: String,
        japanese: String,
        german: String,
        french: String
    ) -> String {
        switch language.resolvedLanguage {
        case .system, .simplifiedChinese:
            return zhHans
        case .traditionalChinese:
            return zhHant
        case .english:
            return english
        case .spanish:
            return spanish
        case .arabic:
            return arabic
        case .portuguese:
            return portuguese
        case .russian:
            return russian
        case .japanese:
            return japanese
        case .german:
            return german
        case .french:
            return french
        }
    }
}

struct ContentView: View {
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.colorScheme) private var colorScheme
    @StateObject private var recorder = AudioRecorderViewModel()
    @State private var showingSettings = false
    @State private var showingHistory = false
    @State private var tagToast: RecordingTagToast?
    @AppStorage(AppLanguage.storageKey) private var appLanguageRaw = AppLanguage.system.rawValue
    @AppStorage(InterfaceRetroFont.storageKey) private var interfaceFontRaw = InterfaceRetroFont.system.rawValue
    @AppStorage(InterfaceColorTheme.storageKey) private var interfaceColorThemeRaw = InterfaceColorTheme.pocketOlive.rawValue
    @AppStorage("permissionOnboardingCompleted") private var permissionOnboardingCompleted = false

    private var appLanguage: AppLanguage {
        AppLanguage.value(for: appLanguageRaw)
    }

    private var interfaceFont: InterfaceRetroFont {
        let selectedFont = InterfaceRetroFont.value(for: interfaceFontRaw)
        return selectedFont.supports(appLanguage) ? selectedFont : .system
    }

    private var interfacePalette: InterfaceThemePalette {
        let style: UIUserInterfaceStyle = colorScheme == .dark ? .dark : .light
        return InterfaceColorTheme.value(for: interfaceColorThemeRaw)
            .palette(for: UITraitCollection(userInterfaceStyle: style))
    }

    private var selectedInput: AudioInputOption? {
        recorder.inputs.first { $0.id == recorder.selectedInputID } ?? recorder.inputs.first
    }

    private var deckSourceTitle: String {
        selectedInput?.title(language: appLanguage) ?? appLanguage.text(.noSource)
    }

    private var deckSourceIconName: String {
        selectedInput?.iconName ?? "mic.slash"
    }

    var body: some View {
        NavigationStack {
            Group {
                if permissionOnboardingCompleted {
                    ZStack {
                        AdaptiveAppBackground()

                        GeometryReader { proxy in
                        let isCompactHeight = proxy.size.height < 720
                        let surfaceHeight = max(0, proxy.size.height - 12)
                        let waveVisualHeight = min(
                            isCompactHeight ? 230 : 410,
                            max(
                                isCompactHeight ? 128 : 168,
                                proxy.size.height
                                    - (isCompactHeight ? 438 : 420)
                                    - (recorder.isRecording ? 0 : 34)
                            )
                        )

                        ScrollView(.vertical, showsIndicators: false) {
                            VStack(spacing: isCompactHeight ? 5 : 8) {
                                header

                            InputNoiseSelectorRow(
                                inputs: recorder.inputs,
                                selectedInputID: recorder.selectedInputID,
                                sourceTitle: deckSourceTitle,
                                sourceIconName: deckSourceIconName,
                                noiseReductionMode: recorder.noiseReductionMode,
                                echoCancellationMode: recorder.echoCancellationMode,
                                isEnabled: !recorder.isRecording,
                                onInputSelect: { recorder.selectInput($0) },
                                onInputRefresh: { recorder.refreshInputs() },
                                onNoiseReductionSelect: { mode in
                                    guard mode.isAvailable, !recorder.isRecording else {
                                        return
                                    }

                                    recorder.noiseReductionMode = mode
                                },
                                onEchoCancellationSelect: { mode in
                                    guard mode.isAvailable, !recorder.isRecording else {
                                        return
                                    }

                                    recorder.echoCancellationMode = mode
                                }
                            )

                            RecorderLCDPanel(
                                recorder: recorder,
                                visualHeight: waveVisualHeight
                            )

                            GameBoyBottomControlsView(
                                recorder: recorder,
                                onAddTag: addTagWithToast
                            )
                            }
                            .padding(isCompactHeight ? 7 : 10)
                            .frame(maxWidth: .infinity)
                            .frame(minHeight: surfaceHeight)
                            .background(Color(interfacePalette.pixelPanel), in: PixelCornerShape(cornerRadius: 8))
                            .overlay {
                                PixelCornerShape(cornerRadius: 8)
                                    .stroke(Color(interfacePalette.pixelInk), lineWidth: 3)
                            }
                            .padding(.horizontal, 7)
                            .padding(.vertical, 6)
                        }
                        }
                    }
                } else {
                    PermissionOnboardingView(
                        recorder: recorder,
                        onComplete: {
                            permissionOnboardingCompleted = true
                        }
                    )
                }
            }
            .recordingTagToast($tagToast)
            .animation(.easeOut(duration: 0.18), value: interfaceColorThemeRaw)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .navigationBar)
            .toolbarBackground(.hidden, for: .navigationBar)
            .environment(\.appLanguage, appLanguage)
            .environment(\.layoutDirection, appLanguage.layoutDirection)
            .environment(\.interfaceRetroFont, interfaceFont)
            .environment(\.font, interfaceFont.font(size: 15, weight: .regular))
            .navigationDestination(isPresented: $showingHistory) {
                RecordingHistoryView(recorder: recorder)
                    .environment(\.appLanguage, appLanguage)
                    .environment(\.layoutDirection, appLanguage.layoutDirection)
                    .environment(\.interfaceRetroFont, interfaceFont)
                    .environment(\.font, interfaceFont.font(size: 15, weight: .regular))
            }
            .task(id: permissionOnboardingCompleted) {
                guard permissionOnboardingCompleted else {
                    return
                }

                await recorder.prepare()
                handlePendingLaunchAction()
            }
            .onChange(of: scenePhase) { _, newPhase in
                guard newPhase == .active else {
                    return
                }

                handlePendingLaunchAction()
            }
            .onOpenURL { url in
                handleDeepLink(url)
            }
            .alert(appLanguage.text(.alertTitle), isPresented: Binding(
                get: { recorder.errorMessage != nil },
                set: { if !$0 { recorder.errorMessage = nil } }
            )) {
                Button(appLanguage.text(.ok), role: .cancel) {
                    recorder.errorMessage = nil
                }
            } message: {
                Text(recorder.errorMessage ?? "")
            }
            .fullScreenCover(isPresented: $showingSettings) {
                SettingsView(recorder: recorder)
            }
            .fullScreenCover(item: $recorder.reviewRecording) { recording in
                RecordingPlaybackView(recording: recording, recorder: recorder)
                    .environment(\.appLanguage, appLanguage)
                    .environment(\.layoutDirection, appLanguage.layoutDirection)
                    .environment(\.interfaceRetroFont, interfaceFont)
                    .environment(\.font, interfaceFont.font(size: 15, weight: .regular))
            }
        }
    }

    private func handleDeepLink(_ url: URL) {
        guard let action = AppDeepLink.action(for: url) else {
            return
        }

        handleLaunchAction(AppLaunchAction(deepLinkAction: action))
    }

    private func handlePendingLaunchAction() {
        guard let action = AppLaunchActionStore.consumePendingAction() else {
            return
        }

        handleLaunchAction(action)
    }

    private func handleLaunchAction(_ action: AppLaunchAction) {
        switch action {
        case .record:
            startRecordingFromExternalTrigger()
        case .history:
            showingSettings = false
            recorder.reviewRecording = nil
            showingHistory = true
        }
    }

    private func startRecordingFromExternalTrigger() {
        showingSettings = false
        showingHistory = false
        recorder.reviewRecording = nil

        Task {
            guard !recorder.isRecording, !recorder.isStartingRecording else {
                return
            }

            await recorder.startRecording()
        }
    }

    private func addTagWithToast() {
        guard let result = recorder.addTagAtCurrentRecordingTime() else {
            return
        }

        showTagToast(result)
    }

    private func showTagToast(_ result: RecordingTagAddResult) {
        withAnimation(.spring(response: 0.24, dampingFraction: 0.86)) {
            tagToast = RecordingTagToast(result: result)
        }
    }

    private var header: some View {
        HStack(spacing: 8) {
            headerButton(systemName: "list.bullet.rectangle") {
                showingSettings = false
                recorder.reviewRecording = nil
                showingHistory = true
            }

            Text("RETRO REC")
                .retroFont(size: 20, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
                .frame(maxWidth: .infinity)

            headerButton(systemName: "gearshape.fill") {
                showingSettings = true
            }
        }
        .padding(.horizontal, 7)
        .frame(height: 42)
        .background(Color.pixelPaper)
        .overlay {
            Rectangle()
                .stroke(.pixelInk, lineWidth: 2)
        }
    }

    private func headerButton(systemName: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 16, weight: .black))
                .foregroundStyle(.pixelInk)
                .frame(width: 34, height: 32)
                .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
    }

    private func sourceMenuTitle(for input: AudioInputOption) -> String {
        let selectedPrefix = input.id == recorder.selectedInputID ? "✓ " : ""
        return selectedPrefix + input.title(language: appLanguage) + " · " + input.subtitle(language: appLanguage)
    }
}

private struct InputNoiseSelectorRow: View {
    @Environment(\.appLanguage) private var appLanguage

    let inputs: [AudioInputOption]
    let selectedInputID: AudioInputOption.ID?
    let sourceTitle: String
    let sourceIconName: String
    let noiseReductionMode: NoiseReductionMode
    let echoCancellationMode: EchoCancellationMode
    let isEnabled: Bool
    let onInputSelect: (AudioInputOption) -> Void
    let onInputRefresh: () -> Void
    let onNoiseReductionSelect: (NoiseReductionMode) -> Void
    let onEchoCancellationSelect: (EchoCancellationMode) -> Void

    var body: some View {
        HStack(spacing: 5) {
            inputMenu
                .frame(maxWidth: .infinity, minHeight: 0)
            noiseReductionMenu
                .frame(maxWidth: .infinity, minHeight: 0)
            echoCancellationMenu
                .frame(maxWidth: .infinity, minHeight: 0)
        }
        .padding(4)
        .background(Color.pixelPaper)
        .overlay {
            Rectangle()
                .stroke(.pixelInk, lineWidth: 2)
        }
    }

    private var inputMenu: some View {
        PixelDropdownPanel(label: "INPUT") {
            Menu {
                ForEach(inputs) { input in
                    Button(inputMenuTitle(for: input)) {
                        onInputSelect(input)
                    }
                }

                Button(appLanguage.text(.refreshSource)) {
                    onInputRefresh()
                }
            } label: {
                dropdownLabel(systemName: sourceIconName, title: sourceTitle, isEnabled: isEnabled)
            }
            .disabled(!isEnabled)
        }
    }

    private var noiseReductionMenu: some View {
        PixelDropdownPanel(label: "NR") {
            Menu {
                ForEach(NoiseReductionMode.allCases) { mode in
                    Button(noiseReductionMenuTitle(for: mode)) {
                        guard mode.isAvailable else {
                            return
                        }

                        onNoiseReductionSelect(mode)
                    }
                    .disabled(!mode.isAvailable)
                }
            } label: {
                dropdownLabel(
                    systemName: noiseReductionMode.iconName,
                    title: noiseReductionMode.title(language: appLanguage),
                    isEnabled: isEnabled
                )
            }
            .disabled(!isEnabled)
        }
    }

    private var echoCancellationMenu: some View {
        PixelDropdownPanel(label: "AEC") {
            Menu {
                ForEach(EchoCancellationMode.allCases) { mode in
                    Button(echoCancellationMenuTitle(for: mode)) {
                        guard mode.isAvailable else {
                            return
                        }

                        onEchoCancellationSelect(mode)
                    }
                    .disabled(!mode.isAvailable)
                }
            } label: {
                dropdownLabel(
                    systemName: echoCancellationMode.iconName,
                    title: echoCancellationMode.title(language: appLanguage),
                    isEnabled: isEnabled
                )
            }
            .disabled(!isEnabled)
        }
    }

    private func dropdownLabel(systemName: String, title: String, isEnabled: Bool) -> some View {
        HStack(spacing: 4) {
            Image(systemName: systemName)
                .font(.system(size: 9, weight: .black))
                .frame(width: 10)

            Text(title)
                .retroFont(size: 9, weight: .black, design: .monospaced)
                .lineLimit(1)
                .minimumScaleFactor(0.5)

            Spacer(minLength: 2)

            Image(systemName: "chevron.down")
                .font(.system(size: 7, weight: .black))
        }
        .foregroundStyle(isEnabled ? .pixelInk : .pixelInk.opacity(0.42))
        .padding(.horizontal, 3)
        .frame(height: 19)
    }

    private func inputMenuTitle(for input: AudioInputOption) -> String {
        let selectedPrefix = input.id == selectedInputID ? "✓ " : ""
        return selectedPrefix + input.title(language: appLanguage)
    }

    private func noiseReductionMenuTitle(for mode: NoiseReductionMode) -> String {
        let selectedPrefix = mode == noiseReductionMode ? "✓ " : ""
        return selectedPrefix + mode.title(language: appLanguage)
    }

    private func echoCancellationMenuTitle(for mode: EchoCancellationMode) -> String {
        let selectedPrefix = mode == echoCancellationMode ? "✓ " : ""
        return selectedPrefix + mode.title(language: appLanguage) + " · " + mode.subtitle(language: appLanguage)
    }
}

private struct PixelDropdownPanel<Content: View>: View {
    let label: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 1) {
            Text(label)
                .retroFont(size: 7, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk.opacity(0.62))
                .lineLimit(1)

            content
        }
        .padding(.horizontal, 3)
        .padding(.vertical, 2)
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct RecorderLCDPanel: View {
    @Environment(\.appLanguage) private var appLanguage
    @ObservedObject var recorder: AudioRecorderViewModel

    let visualHeight: CGFloat

    private var liveText: String {
        guard recorder.isRecording else {
            return ""
        }

        return recorder.liveTranscript.isEmpty ? appLanguage.text(.liveTextPlaceholder) : recorder.liveTranscript
    }

    var body: some View {
        VStack(spacing: 6) {
            HStack(spacing: 8) {
                Text(recorder.isRecording ? (recorder.isPaused ? "PAUSE" : "REC") : "STANDBY")
                    .foregroundStyle(recorder.isRecording && !recorder.isPaused ? .pixelRed : .pixelInk)

                Spacer(minLength: 6)

                Text(recorder.recordingQualityText.uppercased())
                    .lineLimit(1)
                    .minimumScaleFactor(0.58)

                Text("CH 1/2")
                    .opacity(0.62)
            }
            .retroFont(size: 9, weight: .black, design: .monospaced)
            .foregroundStyle(.pixelInk)

            RealtimeWaveformDeckView(
                isRecording: recorder.isRecording,
                isPaused: recorder.isPaused,
                elapsed: recorder.elapsed,
                levels: recorder.waveformLevels,
                frequencyLevels: recorder.frequencyLevels,
                instantaneousFrequencyLevels: recorder.instantaneousFrequencyLevels,
                liveSamples: recorder.liveWaveformSamples,
                shadertoySpectrum: recorder.shadertoySpectrumLevels,
                shadertoyWaveform: recorder.shadertoyWaveformSamples,
                liveText: liveText,
                isLiveTextActive: recorder.isRecording && !recorder.isPaused,
                audioQualityText: recorder.recordingQualityText,
                canAddTag: recorder.isRecording,
                currentTagTimeText: RecordingItem.format(recorder.elapsed),
                hasCurrentTag: recorder.hasTagAtCurrentRecordingTime,
                visualHeight: visualHeight,
                onAddTag: {
                    recorder.addTagAtCurrentRecordingTime()
                }
            )

            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text(recorder.isRecording ? RecordingItem.format(recorder.elapsed) : " ")
                    .retroFont(size: 27, weight: .black, design: .monospaced)
                    .lineLimit(1)
                    .frame(minHeight: 32)

                Spacer(minLength: 4)

                Text(recorder.isRecording ? (recorder.isPaused ? "HOLD" : "LIVE") : "READY")
                    .retroFont(size: 10, weight: .black, design: .monospaced)
                    .opacity(0.62)
            }
            .foregroundStyle(.pixelInk)

            LiveTranscriptPanel(
                text: liveText,
                isActive: recorder.isRecording && !recorder.isPaused,
                selectedLanguageIdentifier: recorder.liveRecognitionLanguageIdentifier,
                languageOptions: recorder.localeChoices,
                onLanguageChange: recorder.setLiveRecognitionLanguage,
                canAddTag: recorder.isRecording,
                currentTagTimeText: RecordingItem.format(recorder.elapsed),
                hasCurrentTag: recorder.hasTagAtCurrentRecordingTime,
                onAddTag: recorder.addTagAtCurrentRecordingTime
            )
        }
        .padding(8)
        .frame(maxWidth: .infinity)
        .background(Color.pixelPaper)
        .overlay {
            Rectangle()
                .stroke(.pixelInk, lineWidth: 3)
        }
    }
}

private struct RecordingQualityPill: View {
    let text: String

    var body: some View {
        Text(text.uppercased())
            .retroFont(size: 10, weight: .black, design: .monospaced)
            .foregroundStyle(.pixelInk)
            .lineLimit(1)
            .minimumScaleFactor(0.68)
            .padding(.horizontal, 12)
            .frame(height: 22)
            .background(Color.pixelPaper.opacity(0.86), in: PixelCornerShape(cornerRadius: 6))
            .overlay {
                PixelCornerShape(cornerRadius: 6)
                    .stroke(.pixelInk, lineWidth: 2)
            }
            .frame(maxWidth: .infinity)
            .overlay(alignment: .leading) {
                PixelSpeakerGrille()
                    .frame(width: 28, height: 18)
                    .opacity(0.22)
                    .padding(.leading, 14)
            }
            .overlay(alignment: .trailing) {
                PixelSpeakerGrille()
                    .frame(width: 28, height: 18)
                    .opacity(0.22)
                    .padding(.trailing, 14)
            }
    }
}

private struct PermissionOnboardingView: View {
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.appLanguage) private var appLanguage
    @ObservedObject var recorder: AudioRecorderViewModel

    let onComplete: () -> Void

    @State private var requestingPermission: AppPermissionKind?
    @State private var statusTick = 0

    var body: some View {
        ZStack {
            AdaptiveAppBackground()
                .ignoresSafeArea()

            ScrollView(.vertical, showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text(PermissionOnboardingCopy.pageTitle(for: appLanguage))
                            .retroFont(size: 24, weight: .black, design: .monospaced)
                            .foregroundStyle(.pixelInk)

                        Text(PermissionOnboardingCopy.pageSubtitle(for: appLanguage))
                            .retroFont(size: 12, weight: .bold, design: .monospaced)
                            .foregroundStyle(.pixelInk.opacity(0.62))
                    }

                    VStack(spacing: 10) {
                        ForEach(AppPermissionKind.allCases) { permission in
                            permissionRow(permission)
                        }
                    }
                    .id(statusTick)
                }
                .frame(maxWidth: 620, alignment: .leading)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 18)
                .padding(.top, 18)
                .padding(.bottom, 16)
            }
        }
        .safeAreaInset(edge: .bottom, spacing: 0) {
            continueButton
                .padding(.horizontal, 18)
                .padding(.top, 8)
                .padding(.bottom, 8)
                .background(Color.pixelPanel)
        }
        .onChange(of: scenePhase) { _, newPhase in
            guard newPhase == .active else {
                return
            }

            statusTick += 1
        }
    }

    private var continueButton: some View {
        Button(action: onComplete) {
            HStack(spacing: 8) {
                Image(systemName: "arrow.right.circle.fill")
                Text(PermissionOnboardingCopy.continueTitle(for: appLanguage))
            }
            .retroFont(size: 13, weight: .black, design: .monospaced)
            .foregroundStyle(.pixelPanel)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(Color.pixelInk, in: PixelCornerShape(cornerRadius: 6))
        }
        .buttonStyle(.plain)
        .accessibilityHint(PermissionOnboardingCopy.continueHint(for: appLanguage))
    }

    private func permissionRow(_ permission: AppPermissionKind) -> some View {
        let status = recorder.permissionStatus(for: permission)
        let isRequesting = requestingPermission == permission

        return VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                Image(systemName: permission.iconName)
                    .font(.system(size: 18, weight: .black))
                    .foregroundStyle(.pixelInk)
                    .frame(width: 28)

                VStack(alignment: .leading, spacing: 2) {
                    Text(permission.title(for: appLanguage))
                        .retroFont(size: 14, weight: .black, design: .monospaced)
                        .foregroundStyle(.pixelInk)

                    Text(status.title(for: appLanguage))
                        .retroFont(size: 10, weight: .bold, design: .monospaced)
                        .foregroundStyle(status.isAuthorized ? .green : .pixelInk.opacity(0.52))
                }

                Spacer(minLength: 8)

                Button {
                    if status == .denied {
                        openSettings()
                    } else {
                        request(permission)
                    }
                } label: {
                    Text(actionTitle(for: status))
                        .retroFont(size: 10, weight: .black, design: .monospaced)
                        .foregroundStyle(status.isAuthorized ? .pixelInk.opacity(0.45) : .pixelPanel)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                        .padding(.horizontal, 10)
                        .frame(minWidth: 70, minHeight: 34)
                        .background(
                            status.isAuthorized ? Color.pixelInk.opacity(0.12) : Color.pixelInk,
                            in: PixelCornerShape(cornerRadius: 4)
                        )
                }
                .buttonStyle(.plain)
                .disabled(status.isAuthorized || isRequesting)
            }

            Text(permission.explanation(for: appLanguage))
                .retroFont(size: 11, weight: .regular, design: .monospaced)
                .foregroundStyle(.pixelInk.opacity(0.72))
                .fixedSize(horizontal: false, vertical: true)

            if isRequesting {
                ProgressView()
                    .tint(.pixelInk)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(14)
        .background(Color.pixelPanel, in: PixelCornerShape(cornerRadius: 6))
        .overlay {
            PixelCornerShape(cornerRadius: 6)
                .stroke(Color.pixelInk.opacity(0.42), lineWidth: 2)
        }
    }

    private func request(_ permission: AppPermissionKind) {
        guard requestingPermission == nil else {
            return
        }

        requestingPermission = permission
        Task { @MainActor in
            _ = await recorder.requestPermission(permission)
            requestingPermission = nil
            statusTick += 1
        }
    }

    private func openSettings() {
        guard let url = URL(string: UIApplication.openSettingsURLString) else {
            return
        }

        UIApplication.shared.open(url)
    }

    private func actionTitle(for status: AppPermissionStatus) -> String {
        switch status {
        case .notDetermined:
            return PermissionOnboardingCopy.authorizeTitle(for: appLanguage)
        case .authorized:
            return PermissionOnboardingCopy.authorizedTitle(for: appLanguage)
        case .denied:
            return PermissionOnboardingCopy.settingsTitle(for: appLanguage)
        }
    }
}

private extension AppPermissionKind {
    var iconName: String {
        switch self {
        case .microphone:
            return "mic.fill"
        case .speechRecognition:
            return "waveform"
        case .location:
            return "location.fill"
        }
    }

    func title(for language: AppLanguage) -> String {
        switch language.resolvedLanguage {
        case .system, .simplifiedChinese:
            switch self {
            case .microphone: return "麦克风权限"
            case .speechRecognition: return "语音识别权限"
            case .location: return "定位权限"
            }
        case .traditionalChinese:
            switch self {
            case .microphone: return "麥克風權限"
            case .speechRecognition: return "語音辨識權限"
            case .location: return "定位權限"
            }
        case .english:
            switch self {
            case .microphone: return "Microphone Permission"
            case .speechRecognition: return "Speech Recognition Permission"
            case .location: return "Location Permission"
            }
        case .spanish:
            switch self {
            case .microphone: return "Permiso del micrófono"
            case .speechRecognition: return "Permiso de reconocimiento de voz"
            case .location: return "Permiso de ubicación"
            }
        case .arabic:
            switch self {
            case .microphone: return "إذن الميكروفون"
            case .speechRecognition: return "إذن التعرف على الكلام"
            case .location: return "إذن الموقع"
            }
        case .portuguese:
            switch self {
            case .microphone: return "Permissão do microfone"
            case .speechRecognition: return "Permissão de reconhecimento de fala"
            case .location: return "Permissão de localização"
            }
        case .russian:
            switch self {
            case .microphone: return "Доступ к микрофону"
            case .speechRecognition: return "Распознавание речи"
            case .location: return "Доступ к геопозиции"
            }
        case .japanese:
            switch self {
            case .microphone: return "マイクのアクセス"
            case .speechRecognition: return "音声認識のアクセス"
            case .location: return "位置情報のアクセス"
            }
        case .german:
            switch self {
            case .microphone: return "Mikrofonzugriff"
            case .speechRecognition: return "Spracherkennung"
            case .location: return "Standortzugriff"
            }
        case .french:
            switch self {
            case .microphone: return "Autorisation du microphone"
            case .speechRecognition: return "Reconnaissance vocale"
            case .location: return "Autorisation de localisation"
            }
        }
    }

    func explanation(for language: AppLanguage) -> String {
        switch language.resolvedLanguage {
        case .system, .simplifiedChinese:
            switch self {
            case .microphone: return "需要访问麦克风来录制你的语音内容，这是录音功能得以实现的基础。"
            case .speechRecognition: return "用于将你的录音实时转换为文字，转写过程在设备本地完成，不会上传到服务器。"
            case .location: return "用于在录音时自动记录所在地点，方便你日后按地点回顾和查找录音内容。"
            }
        case .traditionalChinese:
            switch self {
            case .microphone: return "需要存取麥克風來錄製你的語音內容，這是錄音功能得以實現的基礎。"
            case .speechRecognition: return "用於將你的錄音即時轉換為文字，轉寫過程在裝置本機完成，不會上傳到伺服器。"
            case .location: return "用於在錄音時自動記錄所在位置，方便你日後按地點回顧和查找錄音內容。"
            }
        case .english:
            switch self {
            case .microphone: return "Microphone access is needed to record your voice. It is the foundation of the recording feature."
            case .speechRecognition: return "Converts your recordings to text in real time. Transcription happens on this device and is not uploaded."
            case .location: return "Records your location while recording, so you can review and find recordings by place later."
            }
        case .spanish:
            switch self {
            case .microphone: return "El acceso al micrófono permite grabar tu voz y es la base de la función de grabación."
            case .speechRecognition: return "Convierte tus grabaciones en texto en tiempo real. El proceso se realiza en el dispositivo y no se sube."
            case .location: return "Registra tu ubicación durante la grabación para revisar y buscar grabaciones por lugar."
            }
        case .arabic:
            switch self {
            case .microphone: return "نحتاج إلى الوصول إلى الميكروفون لتسجيل صوتك، فهو أساس وظيفة التسجيل."
            case .speechRecognition: return "يحوّل تسجيلاتك إلى نص في الوقت الفعلي. تتم المعالجة على الجهاز ولا يتم رفعها إلى خادم."
            case .location: return "يسجل موقعك أثناء التسجيل لتتمكن من مراجعة تسجيلاتك والبحث عنها حسب المكان."
            }
        case .portuguese:
            switch self {
            case .microphone: return "O acesso ao microfone é necessário para gravar sua voz e é essencial para a gravação."
            case .speechRecognition: return "Converte suas gravações em texto em tempo real. O processamento ocorre no dispositivo e não é enviado."
            case .location: return "Registra sua localização durante a gravação para revisar e encontrar gravações por local."
            }
        case .russian:
            switch self {
            case .microphone: return "Доступ к микрофону нужен для записи голоса и является основой функции записи."
            case .speechRecognition: return "Преобразует запись в текст в реальном времени. Обработка выполняется на устройстве и не загружается."
            case .location: return "Записывает ваше местоположение во время записи, чтобы находить записи по месту."
            }
        case .japanese:
            switch self {
            case .microphone: return "音声を録音するためにマイクへのアクセスが必要です。録音機能の基盤となります。"
            case .speechRecognition: return "録音をリアルタイムで文字に変換します。処理は端末上で行われ、アップロードされません。"
            case .location: return "録音時の場所を記録し、あとで場所から録音を探せるようにします。"
            }
        case .german:
            switch self {
            case .microphone: return "Der Mikrofonzugriff wird zum Aufnehmen deiner Stimme benötigt und ist die Grundlage der Aufnahmefunktion."
            case .speechRecognition: return "Wandelt Aufnahmen in Echtzeit in Text um. Die Verarbeitung erfolgt auf dem Gerät und wird nicht hochgeladen."
            case .location: return "Zeichnet deinen Standort während der Aufnahme auf, damit du Aufnahmen später nach Ort finden kannst."
            }
        case .french:
            switch self {
            case .microphone: return "L’accès au microphone est nécessaire pour enregistrer votre voix, au cœur de la fonction d’enregistrement."
            case .speechRecognition: return "Convertit vos enregistrements en texte en temps réel. Le traitement reste sur l’appareil et n’est pas envoyé."
            case .location: return "Enregistre votre position pendant l’enregistrement pour retrouver vos enregistrements par lieu."
            }
        }
    }
}

private enum PermissionOnboardingCopy {
    static func pageTitle(for language: AppLanguage) -> String {
        localized(language, zhHans: "开始前设置权限", zhHant: "開始前設定權限", english: "Set Up Permissions", spanish: "Configurar permisos", arabic: "إعداد الأذونات", portuguese: "Configurar permissões", russian: "Настройка разрешений", japanese: "権限を設定", german: "Berechtigungen einrichten", french: "Configurer les autorisations")
    }

    static func pageSubtitle(for language: AppLanguage) -> String {
        localized(language, zhHans: "按需启用功能，之后可在系统设置中修改", zhHant: "依需求啟用功能，之後可在系統設定中修改", english: "Enable only what you need. You can change this later in Settings.", spanish: "Activa solo lo necesario. Puedes cambiarlo después en Ajustes.", arabic: "فعّل ما تحتاجه فقط. يمكنك تغيير ذلك لاحقًا في الإعدادات.", portuguese: "Ative apenas o que precisar. Você pode alterar isso depois nos Ajustes.", russian: "Включите только нужные функции. Позже это можно изменить в настройках.", japanese: "必要な機能だけを有効にします。後で設定から変更できます。", german: "Aktiviere nur, was du brauchst. Du kannst dies später in den Einstellungen ändern.", french: "Activez uniquement ce dont vous avez besoin. Vous pourrez modifier ce choix dans Réglages.")
    }

    static func authorizeTitle(for language: AppLanguage) -> String {
        localized(language, zhHans: "授权", zhHant: "授權", english: "Allow", spanish: "Permitir", arabic: "السماح", portuguese: "Permitir", russian: "Разрешить", japanese: "許可", german: "Erlauben", french: "Autoriser")
    }

    static func authorizedTitle(for language: AppLanguage) -> String {
        localized(language, zhHans: "已授权", zhHant: "已授權", english: "Allowed", spanish: "Permitido", arabic: "مسموح", portuguese: "Permitido", russian: "Разрешено", japanese: "許可済み", german: "Erlaubt", french: "Autorisé")
    }

    static func settingsTitle(for language: AppLanguage) -> String {
        localized(language, zhHans: "前往设置", zhHant: "前往設定", english: "Open Settings", spanish: "Abrir ajustes", arabic: "فتح الإعدادات", portuguese: "Abrir Ajustes", russian: "Открыть настройки", japanese: "設定を開く", german: "Einstellungen öffnen", french: "Ouvrir les réglages")
    }

    static func continueTitle(for language: AppLanguage) -> String {
        localized(language, zhHans: "进入 RetroRecorder", zhHant: "進入 RetroRecorder", english: "Continue to RetroRecorder", spanish: "Continuar a RetroRecorder", arabic: "المتابعة إلى RetroRecorder", portuguese: "Continuar para RetroRecorder", russian: "Перейти в RetroRecorder", japanese: "RetroRecorderへ進む", german: "Zu RetroRecorder", french: "Continuer vers RetroRecorder")
    }

    static func continueHint(for language: AppLanguage) -> String {
        localized(language, zhHans: "未授权的功能将在使用时受限", zhHant: "未授權的功能將在使用時受限", english: "Features you did not allow will be limited when used.", spanish: "Las funciones no permitidas estarán limitadas al usarlas.", arabic: "ستكون الميزات غير المسموح بها محدودة عند استخدامها.", portuguese: "Os recursos não autorizados terão limitações durante o uso.", russian: "Функции без разрешения будут ограничены при использовании.", japanese: "許可しなかった機能は使用時に制限されます。", german: "Nicht erlaubte Funktionen sind bei der Nutzung eingeschränkt.", french: "Les fonctions non autorisées seront limitées lors de leur utilisation.")
    }

    private static func localized(_ language: AppLanguage, zhHans: String, zhHant: String, english: String, spanish: String, arabic: String, portuguese: String, russian: String, japanese: String, german: String, french: String) -> String {
        switch language.resolvedLanguage {
        case .system, .simplifiedChinese: return zhHans
        case .traditionalChinese: return zhHant
        case .english: return english
        case .spanish: return spanish
        case .arabic: return arabic
        case .portuguese: return portuguese
        case .russian: return russian
        case .japanese: return japanese
        case .german: return german
        case .french: return french
        }
    }
}

private extension AppPermissionStatus {
    func title(for language: AppLanguage) -> String {
        switch self {
        case .notDetermined:
            return PermissionOnboardingCopy.localizedStatus(language, zhHans: "尚未授权", zhHant: "尚未授權", english: "Not allowed yet", spanish: "Aún no permitido", arabic: "لم يُسمح بعد", portuguese: "Ainda não permitido", russian: "Еще не разрешено", japanese: "未許可", german: "Noch nicht erlaubt", french: "Pas encore autorisé")
        case .authorized:
            return PermissionOnboardingCopy.authorizedTitle(for: language)
        case .denied:
            return PermissionOnboardingCopy.localizedStatus(language, zhHans: "已拒绝，可在设置中修改", zhHant: "已拒絕，可在設定中修改", english: "Denied. Change in Settings.", spanish: "Denegado. Cambia en Ajustes.", arabic: "مرفوض. غيّره في الإعدادات.", portuguese: "Negado. Altere nos Ajustes.", russian: "Отказано. Измените в настройках.", japanese: "拒否済み。設定で変更できます。", german: "Abgelehnt. In den Einstellungen ändern.", french: "Refusé. Modifiez dans Réglages.")
        }
    }
}

private extension PermissionOnboardingCopy {
    static func localizedStatus(_ language: AppLanguage, zhHans: String, zhHant: String, english: String, spanish: String, arabic: String, portuguese: String, russian: String, japanese: String, german: String, french: String) -> String {
        localized(language, zhHans: zhHans, zhHant: zhHant, english: english, spanish: spanish, arabic: arabic, portuguese: portuguese, russian: russian, japanese: japanese, german: german, french: french)
    }
}

private struct LiveTranscriptPanel: View {
    @Environment(\.appLanguage) private var appLanguage
    @State private var showingFullText = false

    let text: String
    let isActive: Bool
    let selectedLanguageIdentifier: String
    let languageOptions: [SpeechLanguageOption]
    let onLanguageChange: (String) -> Void
    var canAddTag = false
    var currentTagTimeText = "00:00"
    var hasCurrentTag = false
    var onAddTag: () -> RecordingTagAddResult? = { nil }

    private var displayText: String {
        text.isEmpty ? " " : text
    }

    private var selectedLanguageOption: SpeechLanguageOption {
        languageOptions.first(where: { $0.id == selectedLanguageIdentifier })
            ?? SpeechLanguageOption.option(for: selectedLanguageIdentifier)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            HStack {
                Text(appLanguage.text(.liveText).uppercased())
                    .retroFont(size: 11, weight: .black, design: .monospaced)

                Spacer()

                languageMenu

                if isActive {
                    PixelBlinkDot()
                }

                Button {
                    showingFullText = true
                } label: {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 13, weight: .black))
                        .foregroundStyle(.pixelInk)
                        .frame(width: 24, height: 18)
                }
                .buttonStyle(.plain)
                .disabled(text.isEmpty)
            }
            .foregroundStyle(.pixelInk)

            liveTextWindow
        }
        .padding(.horizontal, 1)
        .sheet(isPresented: $showingFullText) {
            MainLiveTextDetailSheet(
                title: appLanguage.text(.liveText),
                text: text,
                canAddTag: canAddTag,
                currentTagTimeText: currentTagTimeText,
                hasCurrentTag: hasCurrentTag,
                onAddTag: onAddTag
            )
        }
    }

    private var languageMenu: some View {
        Menu {
            ForEach(languageOptions) { option in
                Button {
                    onLanguageChange(option.id)
                } label: {
                    HStack {
                        Text(option.title)
                        Spacer()
                        if option.id == selectedLanguageIdentifier {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            HStack(spacing: 3) {
                Image(systemName: "globe")
                    .font(.system(size: 9, weight: .bold))
                Text(selectedLanguageOption.nativeName)
                    .retroFont(size: 8, weight: .black, design: .monospaced)
                    .lineLimit(1)
                    .minimumScaleFactor(0.68)
                Image(systemName: "chevron.down")
                    .font(.system(size: 7, weight: .black))
            }
            .foregroundStyle(.pixelInk.opacity(0.78))
            .frame(maxWidth: 112, minHeight: 28)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(languageOptions.isEmpty)
        .accessibilityLabel(appLanguage.text(.recognitionLanguage))
        .accessibilityValue(selectedLanguageOption.title)
    }

    private var liveTextWindow: some View {
        ScrollViewReader { proxy in
            ScrollView(.vertical, showsIndicators: false) {
                Text(displayText)
                    .retroFont(size: 12, weight: .bold, design: .monospaced)
                    .foregroundStyle(.pixelInk)
                    .minimumScaleFactor(0.72)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .id("main-live-text-bottom")
            }
            .frame(maxWidth: .infinity)
            .frame(height: 38, alignment: .top)
            .clipped()
            .padding(.horizontal, 8)
            .padding(.vertical, 5)
            .background(Color.pixelPaper, in: PixelCornerShape(cornerRadius: 4))
            .overlay {
                PixelCornerShape(cornerRadius: 4)
                    .stroke(style: StrokeStyle(lineWidth: 2, dash: [2, 3]))
                    .foregroundStyle(.pixelInk)
            }
            .onChange(of: text) { _, _ in
                scrollLiveTextToBottom(proxy)
            }
            .onAppear {
                scrollLiveTextToBottom(proxy)
            }
        }
    }

    private func scrollLiveTextToBottom(_ proxy: ScrollViewProxy) {
        DispatchQueue.main.async {
            var transaction = Transaction()
            transaction.animation = nil
            withTransaction(transaction) {
                proxy.scrollTo("main-live-text-bottom", anchor: .bottom)
            }
        }
    }
}

private struct MainLiveTextDetailSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.appLanguage) private var appLanguage
    @State private var tagToast: RecordingTagToast?

    let title: String
    let text: String
    let canAddTag: Bool
    let currentTagTimeText: String
    let hasCurrentTag: Bool
    let onAddTag: () -> RecordingTagAddResult?

    var body: some View {
        NavigationStack {
            ScrollView {
                Text(text.isEmpty ? " " : text)
                    .retroFont(size: 17, weight: .regular, design: .monospaced)
                    .lineSpacing(5)
                    .foregroundStyle(.pixelInk)
                    .textSelection(.enabled)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(18)
            }
            .background(Color.pixelPaper.ignoresSafeArea())
            .safeAreaInset(edge: .bottom, spacing: 0) {
                if canAddTag {
                    Button {
                        addCurrentTag()
                    } label: {
                        HStack(spacing: 9) {
                            Image(systemName: hasCurrentTag ? "tag.fill" : "tag")
                                .font(.system(size: 15, weight: .black))

                            Text("TAG \(currentTagTimeText)")
                                .retroFont(size: 15, weight: .black, design: .monospaced)
                        }
                        .foregroundStyle(Color.pixelPaper)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(Color.pixelInk, in: PixelCornerShape(cornerRadius: 5))
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .background(Color.pixelPanel.opacity(0.96))
                }
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(appLanguage.text(.done)) {
                        dismiss()
                    }
                }
            }
        }
        .environment(\.appLanguage, appLanguage)
        .recordingTagToast($tagToast)
    }

    private func addCurrentTag() {
        guard let result = onAddTag() else {
            return
        }

        withAnimation(.spring(response: 0.24, dampingFraction: 0.86)) {
            tagToast = RecordingTagToast(result: result)
        }
    }
}

private struct GameBoyBottomControlsView: View {
    @ObservedObject var recorder: AudioRecorderViewModel
    let onAddTag: () -> Void

    var body: some View {
        HStack(spacing: 10) {
            if recorder.isRecording {
                HStack(spacing: 8) {
                    compactControlButton(
                        title: recorder.isPaused ? "REC" : "PAUSE",
                        systemName: recorder.isPaused ? "play.fill" : "pause.fill"
                    ) {
                        recorder.pauseOrResumeRecording()
                    }

                    compactControlButton(title: "STOP", systemName: "stop.fill") {
                        recorder.stopRecording()
                    }

                    compactControlButton(
                        title: "TAG",
                        systemName: recorder.hasTagAtCurrentRecordingTime ? "tag.fill" : "tag"
                    ) {
                        onAddTag()
                    }
                }
                .frame(maxWidth: .infinity)
                .frame(height: 70)
            } else {
                startButton
                    .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 12)
        .frame(minHeight: recorder.isRecording ? 76 : 110)
    }

    private var startButton: some View {
        Button {
            Task {
                await recorder.startRecording()
            }
        } label: {
            VStack(spacing: 7) {
                ZStack {
                    Circle()
                        .fill(.pixelInk)
                        .frame(width: 84, height: 84)
                        .shadow(color: .black.opacity(0.24), radius: 0, x: 3, y: 4)

                    Circle()
                        .fill(.pixelPaper)
                        .frame(width: 72, height: 72)

                    Circle()
                        .stroke(.pixelInk.opacity(0.7), lineWidth: 3)
                        .frame(width: 68, height: 68)

                    Circle()
                        .fill(.pixelRed)
                        .frame(width: 56, height: 56)
                        .overlay {
                            Circle()
                                .stroke(.pixelInk.opacity(0.48), lineWidth: 2)
                        }
                }
                .frame(width: 88, height: 88)

                Text(recorder.isStartingRecording ? "STARTING..." : "START REC")
                    .retroFont(size: 13, weight: .black, design: .monospaced)
            }
            .foregroundStyle(.pixelInk)
            .frame(maxWidth: .infinity)
            .contentShape(Rectangle())
        }
        .buttonStyle(PixelRecordButtonStyle())
        .disabled(recorder.isStartingRecording)
        .opacity(recorder.isStartingRecording ? 0.72 : 1)
        .accessibilityLabel("Start recording")
    }

    private func compactControlButton(title: String, systemName: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            VStack(spacing: 5) {
                Image(systemName: systemName)
                    .font(.system(size: 16, weight: .black))
                    .frame(width: 46, height: 38)
                    .background(Color.pixelPaper, in: PixelCornerShape(cornerRadius: 4))
                    .overlay {
                        PixelCornerShape(cornerRadius: 4)
                            .stroke(.pixelInk, lineWidth: 2)
                    }

                Text(title)
                    .retroFont(size: 8, weight: .black, design: .monospaced)
                    .lineLimit(1)
                    .minimumScaleFactor(0.58)
            }
            .foregroundStyle(.pixelInk)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

private struct PixelRecordButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .offset(y: configuration.isPressed ? 2 : 0)
            .opacity(configuration.isPressed ? 0.9 : 1)
            .animation(.easeOut(duration: 0.12), value: configuration.isPressed)
    }
}

private struct PixelBlinkDot: View {
    var body: some View {
        TimelineView(.animation) { timeline in
            let isOn = Int(timeline.date.timeIntervalSinceReferenceDate * 2) % 2 == 0

            Rectangle()
                .fill(isOn ? Color.pixelInk : Color.pixelInk.opacity(0.18))
                .frame(width: 9, height: 9)
        }
    }
}

struct RecordingTagToast: Identifiable, Equatable {
    let id = UUID()
    let result: RecordingTagAddResult
}

extension RecordingTagAddResult {
    func toastMessage(language: AppLanguage) -> String {
        let timeText = RecordingItem.format(TimeInterval(second))

        switch self {
        case .added:
            switch language.resolvedLanguage {
            case .system, .simplifiedChinese:
                return "已添加标签 \(timeText)"
            case .traditionalChinese:
                return "已新增標籤 \(timeText)"
            case .english:
                return "Tag added at \(timeText)"
            case .spanish:
                return "Etiqueta añadida \(timeText)"
            case .arabic:
                return "تمت إضافة الوسم \(timeText)"
            case .portuguese:
                return "Tag adicionada em \(timeText)"
            case .russian:
                return "Метка добавлена \(timeText)"
            case .japanese:
                return "タグを追加 \(timeText)"
            case .german:
                return "Tag gesetzt bei \(timeText)"
            case .french:
                return "Tag ajouté à \(timeText)"
            }
        case .alreadyExists:
            switch language.resolvedLanguage {
            case .system, .simplifiedChinese:
                return "该时间点已有标签 \(timeText)"
            case .traditionalChinese:
                return "此時間點已有標籤 \(timeText)"
            case .english:
                return "Tag already exists at \(timeText)"
            case .spanish:
                return "Ya hay etiqueta en \(timeText)"
            case .arabic:
                return "يوجد وسم بالفعل عند \(timeText)"
            case .portuguese:
                return "Tag já existe em \(timeText)"
            case .russian:
                return "Метка уже есть \(timeText)"
            case .japanese:
                return "この時刻にはタグがあります \(timeText)"
            case .german:
                return "Tag existiert schon bei \(timeText)"
            case .french:
                return "Tag déjà présent à \(timeText)"
            }
        }
    }
}

struct RecordingTagToastBanner: View {
    @Environment(\.appLanguage) private var appLanguage

    let toast: RecordingTagToast

    var body: some View {
        Label {
            Text(toast.result.toastMessage(language: appLanguage))
                .retroFont(size: 14, weight: .black, design: .monospaced)
                .lineLimit(2)
                .multilineTextAlignment(.leading)
        } icon: {
            Image(systemName: toast.result.isAdded ? "tag.fill" : "tag")
                .font(.system(size: 16, weight: .black))
        }
        .foregroundStyle(toast.result.isAdded ? Color.pixelPaper : Color.pixelInk)
        .padding(.horizontal, 14)
        .padding(.vertical, 11)
        .background(toast.result.isAdded ? Color.pixelInk : Color.pixelPanel, in: PixelCornerShape(cornerRadius: 5))
        .overlay {
            PixelCornerShape(cornerRadius: 5)
                .stroke(Color.pixelInk, lineWidth: 2)
        }
        .shadow(color: .black.opacity(0.16), radius: 0, x: 3, y: 3)
        .padding(.horizontal, 18)
        .padding(.top, 12)
    }
}

private struct RecordingTagToastModifier: ViewModifier {
    @Binding var toast: RecordingTagToast?
    @State private var dismissTask: Task<Void, Never>?

    func body(content: Content) -> some View {
        content
            .overlay(alignment: .top) {
                if let toast {
                    RecordingTagToastBanner(toast: toast)
                        .transition(.move(edge: .top).combined(with: .opacity))
                        .zIndex(10)
                }
            }
            .onChange(of: toast?.id) { _, newID in
                dismissTask?.cancel()

                guard newID != nil else {
                    return
                }

                dismissTask = Task {
                    try? await Task.sleep(nanoseconds: 1_500_000_000)

                    await MainActor.run {
                        withAnimation(.easeOut(duration: 0.18)) {
                            toast = nil
                        }
                    }
                }
            }
    }
}

private struct TransportControlsView: View {
    @ObservedObject var recorder: AudioRecorderViewModel
    let onAddTag: () -> Void

    var body: some View {
        VStack(spacing: 10) {
            HStack(spacing: recorder.isRecording ? 12 : 0) {
                if recorder.isRecording {
                    PixelTransportButton(
                        title: recorder.isPaused ? "REC" : "PAUSE",
                        systemName: recorder.isPaused ? "play.fill" : "pause.fill",
                        accent: .pixelInk
                    ) {
                        recorder.pauseOrResumeRecording()
                    }

                    PixelTransportButton(
                        title: "STOP",
                        systemName: "stop.fill",
                        accent: .pixelInk
                    ) {
                        recorder.stopRecording()
                    }

                    PixelTransportButton(
                        title: "TAG",
                        systemName: recorder.hasTagAtCurrentRecordingTime ? "tag.fill" : "tag",
                        accent: .pixelInk
                    ) {
                        onAddTag()
                    }
                } else {
                    Button {
                        Task {
                            await recorder.startRecording()
                        }
                    } label: {
                        ZStack {
                            HStack {
                                Image(systemName: "triangle.fill")
                                    .font(.system(size: 12, weight: .black))
                                    .rotationEffect(.degrees(-90))
                                    .opacity(0.78)

                                Spacer()

                                Image(systemName: "triangle.fill")
                                    .font(.system(size: 12, weight: .black))
                                    .rotationEffect(.degrees(90))
                                    .opacity(0.78)
                            }
                            .foregroundStyle(.pixelPaper)
                            .padding(.horizontal, 22)

                            VStack(spacing: 7) {
                                Rectangle()
                                    .fill(.pixelInk)
                                    .frame(width: 25, height: 25)
                                    .clipShape(PixelCornerShape(cornerRadius: 5))

                                Text("START\nREC")
                                    .retroFont(size: 20, weight: .black, design: .monospaced)
                                    .foregroundStyle(.pixelInk)
                                    .multilineTextAlignment(.center)
                                    .lineSpacing(0)
                            }
                            .frame(width: 142, height: 118)
                            .background(Color.pixelPaper, in: PixelCornerShape(cornerRadius: 18))
                            .overlay {
                                PixelCornerShape(cornerRadius: 18)
                                    .stroke(.pixelInk, lineWidth: 4)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 140)
                        .background(Color.pixelInk.opacity(0.54), in: PixelCornerShape(cornerRadius: 24))
                    }
                    .buttonStyle(.plain)
                }
            }

            if recorder.isRecording, let statusText = recorder.liveActivityStatusText {
                Text(statusText)
                    .font(.caption2.weight(.black))
                    .foregroundStyle(.pixelInk.opacity(0.68))
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
                    .frame(maxWidth: .infinity)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 18)
        .pixelPanel()
    }
}

private struct PixelTransportButton: View {
    let title: String
    let systemName: String
    let accent: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 8) {
                Image(systemName: systemName)
                    .font(.system(size: 25, weight: .black))
                    .frame(width: 58, height: 52)
                    .background(Color.pixelPaper, in: PixelCornerShape(cornerRadius: 4))
                    .overlay {
                        PixelCornerShape(cornerRadius: 4)
                            .stroke(accent, lineWidth: 2)
                    }

                Text(title)
                    .retroFont(size: 18, weight: .black, design: .monospaced)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .foregroundStyle(accent)
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

struct PixelCornerShape: Shape {
    var cornerRadius: CGFloat = 6

    func path(in rect: CGRect) -> Path {
        let radius = min(cornerRadius, min(rect.width, rect.height) / 3)
        var path = Path()

        path.move(to: CGPoint(x: rect.minX + radius, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX - radius, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + radius))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - radius))
        path.addLine(to: CGPoint(x: rect.maxX - radius, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX + radius, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY - radius))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.minY + radius))
        path.closeSubpath()

        return path
    }
}

private struct PixelPanelModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(Color.pixelPanel, in: PixelCornerShape(cornerRadius: 6))
            .overlay {
                LCDTextureOverlay(opacity: 0.055)
                    .clipShape(PixelCornerShape(cornerRadius: 6))
                    .allowsHitTesting(false)
            }
            .overlay {
                PixelCornerShape(cornerRadius: 6)
                    .stroke(.pixelInk, lineWidth: 2)
            }
            .shadow(color: .black.opacity(0.06), radius: 0, x: 3, y: 3)
    }
}

private struct AdaptiveAppBackground: View {
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage(InterfaceColorTheme.storageKey) private var interfaceColorThemeRaw = InterfaceColorTheme.pocketOlive.rawValue

    private var palette: InterfaceThemePalette {
        let style: UIUserInterfaceStyle = colorScheme == .dark ? .dark : .light
        return InterfaceColorTheme.value(for: interfaceColorThemeRaw)
            .palette(for: UITraitCollection(userInterfaceStyle: style))
    }

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(palette.appBackgroundTop),
                    Color(palette.appBackgroundMiddle),
                    Color(palette.appBackgroundBottom)
                ],
                startPoint: .top,
                endPoint: .bottom
            )

            LCDTextureOverlay(opacity: 0.11, inkColor: Color(palette.pixelInk))
                .blendMode(.multiply)
        }
        .ignoresSafeArea()
    }
}

private struct LCDTextureOverlay: View {
    var opacity: Double
    var inkColor: Color = .pixelInk

    var body: some View {
        Canvas { context, size in
            let lineStep: CGFloat = 4
            var y: CGFloat = 0

            while y < size.height {
                var line = Path()
                line.move(to: CGPoint(x: 0, y: y))
                line.addLine(to: CGPoint(x: size.width, y: y))
                context.stroke(line, with: .color(inkColor.opacity(opacity)), lineWidth: 1)
                y += lineStep
            }

            let dotStep: CGFloat = 9
            var dotY: CGFloat = 2
            while dotY < size.height {
                var dotX: CGFloat = 2
                while dotX < size.width {
                    let rect = CGRect(x: dotX, y: dotY, width: 1, height: 1)
                    context.fill(Path(rect), with: .color(inkColor.opacity(opacity * 0.6)))
                    dotX += dotStep
                }
                dotY += dotStep
            }
        }
    }
}

private struct PixelSpeakerGrille: View {
    var body: some View {
        Grid(horizontalSpacing: 3, verticalSpacing: 3) {
            ForEach(0..<5, id: \.self) { row in
                GridRow {
                    ForEach(0..<5, id: \.self) { column in
                        let distance = abs(row - 2) + abs(column - 2)
                        Rectangle()
                            .fill(Color.pixelInk.opacity(distance <= 3 ? 0.84 : 0.0))
                            .frame(width: 4, height: 4)
                    }
                }
            }
        }
    }
}

private extension View {
    func pixelPanel() -> some View {
        modifier(PixelPanelModifier())
    }
}

private struct RecordingOptionsView: View {
    @Environment(\.appLanguage) private var appLanguage

    @ObservedObject var recorder: AudioRecorderViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                sectionHeader(appLanguage.text(.noiseReduction))

                Spacer()

                Text(title(for: recorder.noiseReductionMode))
                    .font(.caption.weight(.black))
                    .foregroundStyle(.pixelInk)
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
            }

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 150), spacing: 10)], spacing: 10) {
                ForEach(NoiseReductionMode.allCases) { mode in
                    Button {
                        guard mode.isAvailable else {
                            return
                        }

                        recorder.noiseReductionMode = mode
                    } label: {
                        NoiseReductionModeRow(
                            mode: mode,
                            title: title(for: mode),
                            subtitle: subtitle(for: mode),
                            isSelected: recorder.noiseReductionMode == mode,
                            isEnabled: mode.isAvailable && !recorder.isRecording
                        )
                    }
                    .buttonStyle(.plain)
                    .disabled(!mode.isAvailable || recorder.isRecording)
                }
            }
        }
        .disabled(recorder.isRecording)
        .opacity(recorder.isRecording ? 0.62 : 1)
    }

    private func title(for mode: NoiseReductionMode) -> String {
        switch mode {
        case .off:
            return appLanguage.text(.noiseReductionOff)
        case .rnnoise:
            return appLanguage.text(.rnnoiseTitle)
        case .deepFilterNetV3:
            return appLanguage.text(.deepFilterNetV3Title)
        case .dtln:
            return appLanguage.text(.dtlnTitle)
        }
    }

    private func subtitle(for mode: NoiseReductionMode) -> String {
        guard mode.isAvailable else {
            return appLanguage.text(.requiresRuntime)
        }

        switch mode {
        case .off:
            return appLanguage.text(.noiseReductionOffSubtitle)
        case .rnnoise:
            return appLanguage.text(.rnnoiseSubtitle)
        case .deepFilterNetV3:
            return appLanguage.text(.deepFilterNetV3Subtitle)
        case .dtln:
            return appLanguage.text(.dtlnSubtitle)
        }
    }
}

private struct NoiseReductionModeRow: View {
    let mode: NoiseReductionMode
    let title: String
    let subtitle: String
    let isSelected: Bool
    let isEnabled: Bool

    private var iconName: String {
        switch mode {
        case .off:
            return "waveform.slash"
        case .rnnoise:
            return "waveform.badge.magnifyingglass"
        case .deepFilterNetV3:
            return "brain.head.profile"
        case .dtln:
            return "cpu"
        }
    }

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: iconName)
                .font(.headline.weight(.semibold))
                .foregroundStyle(.pixelInk.opacity(isSelected ? 1 : (isEnabled ? 0.72 : 0.34)))
                .frame(width: 28)

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .font(.subheadline.weight(.black))
                    .foregroundStyle(.pixelInk.opacity(isEnabled ? 1 : 0.42))
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)

                Text(subtitle)
                    .font(.caption2.weight(.semibold))
                    .foregroundStyle(.pixelInk.opacity(isEnabled ? 0.56 : 0.32))
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
            }

            Spacer(minLength: 4)

            Image(systemName: isSelected ? "checkmark.circle.fill" : (isEnabled ? "circle" : "lock.fill"))
                .font(.caption.weight(.black))
                .foregroundStyle(.pixelInk.opacity(isSelected ? 1 : (isEnabled ? 0.32 : 0.24)))
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 11)
        .frame(minHeight: 66)
        .background(Color.pixelPanel.opacity(isSelected ? 0.78 : 0.38), in: PixelCornerShape(cornerRadius: 6))
        .overlay {
            PixelCornerShape(cornerRadius: 6)
                .stroke(.pixelInk.opacity(isSelected ? 0.84 : 0.18), lineWidth: isSelected ? 2 : 1)
        }
    }
}

private struct RecordingLibraryView: View {
    @Environment(\.appLanguage) private var appLanguage

    @ObservedObject var recorder: AudioRecorderViewModel

    var body: some View {
        NavigationLink {
            RecordingHistoryView(recorder: recorder)
        } label: {
            HStack(spacing: 10) {
                Text("HISTORY")
                    .retroFont(size: 21, weight: .black, design: .monospaced)
                    .foregroundStyle(.pixelInk)

                Spacer()

                Text(recorder.recordings.isEmpty ? appLanguage.text(.noRecordings) : "\(recorder.recordings.count)")
                    .retroFont(size: 14, weight: .black, design: .monospaced)
                    .foregroundStyle(.pixelInk.opacity(0.72))
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                Image(systemName: "chevron.down")
                    .font(.system(size: 15, weight: .black))
                    .foregroundStyle(.pixelInk)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 12)
            .pixelPanel()
        }
        .buttonStyle(.plain)
    }
}

private struct RecordingRowView: View, Equatable {
    @Environment(\.appLanguage) private var appLanguage

    let recording: RecordingItem
    let recorder: AudioRecorderViewModel
    let isPlaying: Bool
    let isPlaybackActive: Bool
    let playbackElapsed: TimeInterval
    let isTranscribing: Bool
    let isCopied: Bool
    let languageTitle: String
    let isExpanded: Bool
    var isSelectionMode = false
    var isSelected = false
    var searchQuery = ""
    var onToggleSelection: () -> Void = {}
    var onToggleExpansion: () -> Void = {}
    var onDelete: () -> Void = {}
    var onOpenFullscreen: () -> Void = {}

    @State private var showingLanguagePicker = false
    @State private var showingRenamePrompt = false
    @State private var showingDetails = false
    @State private var showingTagEditor = false
    @State private var showingFolderPicker = false
    @State private var renameText = ""

    static func == (lhs: RecordingRowView, rhs: RecordingRowView) -> Bool {
        lhs.recording.id == rhs.recording.id
            && lhs.recording.createdAt == rhs.recording.createdAt
            && lhs.recording.duration == rhs.recording.duration
            && lhs.recording.title == rhs.recording.title
            && lhs.recording.metadata.modifiedAt == rhs.recording.metadata.modifiedAt
            && lhs.recording.transcriptCharacterCount == rhs.recording.transcriptCharacterCount
            && lhs.recording.tagTimes == rhs.recording.tagTimes
            && lhs.isPlaying == rhs.isPlaying
            && lhs.isPlaybackActive == rhs.isPlaybackActive
            && Int(lhs.playbackElapsed) == Int(rhs.playbackElapsed)
            && lhs.isTranscribing == rhs.isTranscribing
            && lhs.isCopied == rhs.isCopied
            && lhs.languageTitle == rhs.languageTitle
            && lhs.isExpanded == rhs.isExpanded
            && lhs.searchQuery == rhs.searchQuery
            && lhs.isSelectionMode == rhs.isSelectionMode
            && lhs.isSelected == rhs.isSelected
    }

    private var primaryTitle: String {
        recording.title
    }

    private var durationDisplayText: String {
        guard isPlaybackActive else {
            return recording.durationText
        }

        let elapsed = min(max(0, playbackElapsed), max(0, recording.duration))
        return "\(RecordingItem.format(elapsed))/\(recording.durationText)"
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 10) {
                if isSelectionMode {
                    Button(action: onToggleSelection) {
                        Image(systemName: isSelected ? "checkmark.square.fill" : "square")
                            .font(.title3.weight(.black))
                            .foregroundStyle(isSelected ? .pixelInk : .pixelInk.opacity(0.42))
                            .frame(width: 44, height: 44)
                            .contentShape(Rectangle())
                    }
                    .buttonStyle(.plain)
                } else if !isExpanded {
                    rowIconButton(
                        systemName: isPlaying ? "stop.fill" : "play.fill",
                        tint: .pixelInk
                    ) {
                        recorder.play(recording)
                    }
                }

                Button {
                    if isSelectionMode {
                        onToggleSelection()
                    } else {
                        onToggleExpansion()
                    }
                } label: {
                    VStack(alignment: .leading, spacing: 4) {
                        SearchHighlightedText(
                            text: primaryTitle,
                            query: searchQuery,
                            size: 15,
                            weight: .black
                        )
                            .foregroundStyle(.pixelInk)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .minimumScaleFactor(0.68)

                        HStack(spacing: 7) {
                            InfoTag(systemName: "timer", text: durationDisplayText, fontSize: 9)

                            Text(recording.subtitle)
                                .retroFont(size: 9, weight: .bold, design: .monospaced)
                                .foregroundStyle(.pixelInk.opacity(0.52))
                                .lineLimit(1)
                                .minimumScaleFactor(0.72)
                        }

                        if recording.folderName != nil || recording.tags.isEmpty == false {
                            organizationChips
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                }
                .buttonStyle(.plain)

                if !isSelectionMode {
                    if isExpanded {
                        rowIconButton(systemName: "pencil", tint: .pixelInk.opacity(0.82)) {
                            renameText = recording.title
                            showingRenamePrompt = true
                        }
                    }

                    rowIconButton(systemName: "arrow.up.left.and.arrow.down.right", tint: .pixelInk.opacity(0.82)) {
                        onOpenFullscreen()
                    }

                    rowIconButton(systemName: "chevron.down", tint: .pixelInk.opacity(0.62)) {
                        onToggleExpansion()
                    }
                    .rotationEffect(.degrees(isExpanded ? 180 : 0))
                }
            }

            if isExpanded && !isSelectionMode {
                VStack(alignment: .leading, spacing: 8) {
                    HistoryPlaybackStrip(
                        recording: recording,
                        isPlaying: isPlaying,
                        isPlaybackActive: isPlaybackActive,
                        playbackElapsed: playbackElapsed,
                        onTogglePlayback: {
                            recorder.togglePlayback(recording)
                        }
                    )
                    .frame(height: 34)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 9) {
                            RecordingShareMenu(recording: recording) {
                                DetailActionButton(
                                    systemName: "square.and.arrow.up",
                                    title: appLanguage.text(.share),
                                    tint: .pixelInk
                                )
                            }

                            if isTranscribing {
                                ProgressView()
                                    .tint(.pixelInk)
                                    .frame(width: 62, height: 54)
                            } else {
                                Button {
                                    Task {
                                        await recorder.transcribe(recording)
                                    }
                                } label: {
                                    DetailActionButton(
                                        systemName: "text.viewfinder",
                                        title: appLanguage.text(.transcribe),
                                        tint: .pixelInk
                                    )
                                }
                                .buttonStyle(.plain)
                            }

                            Button {
                                showingTagEditor = true
                            } label: {
                                DetailActionButton(
                                    systemName: "number",
                                    title: "TAG",
                                    tint: .pixelInk
                                )
                            }
                            .buttonStyle(.plain)

                            Button {
                                showingFolderPicker = true
                            } label: {
                                DetailActionButton(
                                    systemName: "folder",
                                    title: "MOVE",
                                    tint: .pixelInk
                                )
                            }
                            .buttonStyle(.plain)

                            Button {
                                showingDetails = true
                            } label: {
                                DetailActionButton(
                                    systemName: "info.circle",
                                    title: "DETAIL",
                                    tint: .pixelInk
                                )
                            }
                            .buttonStyle(.plain)

                            Button {
                                onDelete()
                            } label: {
                                DetailActionButton(
                                    systemName: "trash.fill",
                                    title: appLanguage.text(.delete),
                                    tint: .pixelInk
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    HStack(spacing: 7) {
                        InfoTag(systemName: "textformat.size", text: appLanguage.format(.characterCountFormat, recording.transcriptCharacterCount))
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    transcriptView
                }
                .transition(.opacity.combined(with: .move(edge: .top)))
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, isExpanded ? 11 : 9)
        .background(isExpanded ? Color.pixelPanel.opacity(0.42) : Color.pixelPaper)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(Color.pixelInk.opacity(0.58))
                .frame(height: 2)
        }
        .sheet(isPresented: $showingLanguagePicker) {
            LanguagePickerView(recorder: recorder, recording: recording)
        }
        .sheet(isPresented: $showingDetails) {
            RecordingDetailsView(recording: recording)
        }
        .sheet(isPresented: $showingTagEditor) {
            RecordingTagEditorView(recording: recording, recorder: recorder)
        }
        .sheet(isPresented: $showingFolderPicker) {
            RecordingFolderPickerView(recording: recording, recorder: recorder)
        }
        .alert("编辑录音名称", isPresented: $showingRenamePrompt) {
            TextField("录音名称", text: $renameText)

            Button("保存") {
                recorder.renameRecording(recording, to: renameText)
            }

            Button("取消", role: .cancel) {}
        } message: {
            Text("修改后将覆盖当前录音名称。")
        }
    }

    private func rowIconButton(systemName: String, tint: Color, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: 13, weight: .black))
                .foregroundStyle(tint)
                .frame(width: 34, height: 34)
        }
        .buttonStyle(.plain)
    }

    private var organizationChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 5) {
                if let folderName = recording.folderName {
                    organizationChip("▰ \(folderName)", prominent: true)
                }

                ForEach(recording.tags, id: \.self) { tag in
                    organizationChip(tag, prominent: false)
                }
            }
        }
    }

    private func organizationChip(_ title: String, prominent: Bool) -> some View {
        SearchHighlightedText(
            text: title,
            query: searchQuery,
            size: 8,
            weight: .black
        )
            .foregroundStyle(.pixelInk)
            .padding(.horizontal, 6)
            .padding(.vertical, 3)
            .background(
                prominent ? Color.pixelPanel.opacity(0.72) : Color.pixelPanel.opacity(0.42),
                in: PixelCornerShape(cornerRadius: 3)
            )
    }

    @ViewBuilder
    private var transcriptView: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 10) {
                Text(appLanguage.text(.transcript))
                    .font(.caption.weight(.bold))
                    .foregroundStyle(.pixelInk.opacity(0.58))

                Spacer()

                Button {
                    showingLanguagePicker = true
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "globe")
                            .font(.headline.weight(.semibold))

                        Text(languageTitle)
                            .retroFont(size: 9, weight: .black, design: .monospaced)
                            .lineLimit(1)
                            .truncationMode(.tail)
                            .minimumScaleFactor(0.55)
                    }
                    .frame(maxWidth: 126, alignment: .trailing)
                    .foregroundStyle(.pixelInk)
                }
                .buttonStyle(.plain)

                if let transcript = recording.transcript {
                    Button {
                        UIPasteboard.general.string = transcript
                        recorder.markTranscriptCopied(recording)
                    } label: {
                        Image(systemName: isCopied ? "checkmark.circle.fill" : "doc.on.doc")
                            .font(.headline.weight(.semibold))
                            .foregroundStyle(.pixelInk)
                            .frame(width: 30, height: 30)
                    }
                    .buttonStyle(.plain)
                    .accessibilityLabel(appLanguage.text(.copyText))
                }
            }

            if let transcript = recording.transcript {
                SearchHighlightedText(
                    text: transcript,
                    query: searchQuery,
                    size: 13,
                    weight: .semibold
                )
                    .foregroundStyle(.pixelInk.opacity(0.85))
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .padding(.top, 2)
    }
}

private struct SearchHighlightedText: View {
    let text: String
    let query: String
    let size: CGFloat
    let weight: Font.Weight

    var body: some View {
        Text(attributedText)
            .retroFont(size: size, weight: weight, design: .monospaced)
    }

    private var attributedText: AttributedString {
        var output = AttributedString(text)
        let trimmedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmedQuery.isEmpty == false else {
            return output
        }

        var searchStart = text.startIndex
        while searchStart < text.endIndex,
              let match = text.range(
                of: trimmedQuery,
                options: [.caseInsensitive, .diacriticInsensitive],
                range: searchStart..<text.endIndex
              ) {
            let startOffset = text.distance(from: text.startIndex, to: match.lowerBound)
            let endOffset = text.distance(from: text.startIndex, to: match.upperBound)
            let outputStart = output.index(output.startIndex, offsetByCharacters: startOffset)
            let outputEnd = output.index(output.startIndex, offsetByCharacters: endOffset)

            output[outputStart..<outputEnd].foregroundColor = .pixelRed
            output[outputStart..<outputEnd].underlineStyle = .single
            searchStart = match.upperBound
        }

        return output
    }
}

private struct DetailActionButton: View {
    let systemName: String
    let title: String
    let tint: Color

    var body: some View {
        VStack(spacing: 5) {
            Image(systemName: systemName)
                .font(.title3.weight(.semibold))
                .frame(height: 22)

            Text(title)
                .retroFont(size: 9, weight: .black, design: .monospaced)
                .lineLimit(1)
                .minimumScaleFactor(0.52)
                .frame(width: 54)
        }
        .foregroundStyle(tint)
        .frame(width: 62, height: 54)
    }
}

private struct HistoryPlaybackStrip: View {
    let recording: RecordingItem
    let isPlaying: Bool
    let isPlaybackActive: Bool
    let playbackElapsed: TimeInterval
    let onTogglePlayback: () -> Void
    @State private var waveformSamples: [Double] = []

    private var progress: CGFloat {
        guard isPlaybackActive, recording.duration > 0 else {
            return 0
        }

        return min(1, max(0, CGFloat(playbackElapsed / recording.duration)))
    }

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .bottomLeading) {
                ActualPixelWaveformStrip(
                    samples: waveformSamples,
                    isPlaying: isPlaying
                )

                Rectangle()
                    .fill(Color.pixelInk.opacity(0.14))
                    .frame(height: 3)

                Rectangle()
                    .fill(Color.pixelRed)
                    .frame(width: proxy.size.width * progress, height: 3)

                HStack(spacing: 7) {
                    Button(action: onTogglePlayback) {
                        Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                            .font(.system(size: 12, weight: .black))
                            .foregroundStyle(.pixelInk)
                            .frame(width: 28, height: 26)
                            .background(Color.pixelPaper.opacity(0.9), in: PixelCornerShape(cornerRadius: 3))
                    }
                    .buttonStyle(.plain)

                    Text(isPlaybackActive ? RecordingItem.format(playbackElapsed) : "00:00")
                        .retroFont(size: 9, weight: .black, design: .monospaced)
                        .foregroundStyle(.pixelInk)

                    Text("/ \(recording.durationText)")
                        .retroFont(size: 8, weight: .bold, design: .monospaced)
                        .foregroundStyle(.pixelInk.opacity(0.7))

                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 5)
                .padding(.bottom, 5)
            }
            .clipShape(PixelCornerShape(cornerRadius: 3))
        }
        .task(id: recording.url) {
            let url = recording.url
            waveformSamples = await Task.detached(priority: .userInitiated) {
                RecordingWaveformSampler.render(from: url, targetCount: 160)
            }.value
        }
    }
}

private struct ActualPixelWaveformStrip: View {
    let samples: [Double]
    let isPlaying: Bool

    var body: some View {
        Canvas { context, size in
            let displaySamples = samples.isEmpty ? Array(repeating: 0.015, count: 160) : samples
            let cell: CGFloat = 2
            let gap: CGFloat = 2
            let step = cell + gap
            let midY = size.height * 0.5
            let maxRows = max(2, Int(size.height / step / 2))

            for index in displaySamples.indices {
                let x = CGFloat(index) * size.width / CGFloat(displaySamples.count)
                guard x < size.width else {
                    continue
                }

                let level = min(1, max(0.015, displaySamples[index]))
                let rows = max(1, Int((level * Double(maxRows)).rounded(.up)))

                for offset in -rows...rows {
                    let y = midY + CGFloat(offset) * step
                    let rect = CGRect(x: x, y: y, width: cell, height: cell)
                    let opacity = isPlaying ? 0.86 : 0.48
                    context.fill(Path(rect), with: .color(.pixelInk.opacity(opacity)))
                }
            }
        }
        .background(Color.pixelPanel.opacity(0.35))
        .overlay {
            Rectangle()
                .stroke(.pixelInk.opacity(0.2), lineWidth: 1)
        }
    }
}

private struct RecordingDetailsView: View {
    @Environment(\.dismiss) private var dismiss

    let recording: RecordingItem

    private var metadata: RecordingMetadata {
        recording.metadata
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AdaptiveAppBackground()

                ScrollView {
                    VStack(alignment: .leading, spacing: 12) {
                        detailSection("RAW RECORDING") {
                            detailRow("FILE", recording.url.lastPathComponent)
                            detailRow("NAME", recording.title)
                            detailRow("DURATION", recording.durationText)
                            detailRow("RECORDED", dateText(metadata.recordedAt ?? recording.createdAt))
                        }

                        detailSection("ORGANIZATION") {
                            detailRow("FOLDER", recording.folderName ?? "Unfiled")
                            detailRow("TAGS", recording.tags.isEmpty ? "None" : recording.tags.joined(separator: " "))
                        }

                        detailSection("LOCATION") {
                            if let location = metadata.location {
                                detailRow("ADDRESS", location.address ?? "Unavailable")
                                detailRow(
                                    "COORDINATES",
                                    String(format: "%.6f, %.6f", location.latitude, location.longitude)
                                )

                                if let altitude = location.altitude {
                                    detailRow("ALTITUDE", String(format: "%.1f m", altitude))
                                }

                                if let accuracy = location.horizontalAccuracy {
                                    detailRow("ACCURACY", String(format: "± %.1f m", accuracy))
                                }

                                if let timestamp = location.timestamp {
                                    detailRow("LOCATION TIME", dateText(timestamp))
                                }
                            } else {
                                detailRow("STATUS", "No location saved")
                            }
                        }

                        detailSection("AUDIO PARAMETERS") {
                            detailRow("FORMAT", metadata.fileFormat ?? "Unavailable")
                            detailRow("SAMPLE RATE", sampleRateText(metadata.sampleRate))
                            detailRow("BIT DEPTH", metadata.bitDepth.map { "\($0)-bit" } ?? "Unavailable")
                            detailRow("CHANNELS", metadata.channelCount.map(String.init) ?? "Unavailable")
                        }

                        detailSection("INPUT DEVICE") {
                            detailRow("DEVICE", metadata.inputName ?? "Unavailable")
                            detailRow("PORT", metadata.inputPortType ?? "Unavailable")
                            detailRow("UID", metadata.inputUID ?? "Unavailable")
                        }

                        detailSection("PROCESSING") {
                            detailRow("NOISE REDUCTION", metadata.noiseReductionMode ?? "Unavailable")
                            detailRow("ECHO CANCELLATION", metadata.echoCancellationMode ?? "Unavailable")
                        }

                        detailSection("ENCODING") {
                            detailRow("ENCODER", metadata.encoding ?? "Unavailable")
                        }
                    }
                    .padding(14)
                }
            }
            .navigationTitle("RECORDING DETAIL")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .retroFont(size: 11, weight: .black, design: .monospaced)
                }
            }
        }
    }

    private func detailSection<Content: View>(_ title: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title)
                .retroFont(size: 11, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk.opacity(0.7))
                .padding(.bottom, 7)

            VStack(spacing: 0) {
                content()
            }
            .background(Color.pixelPaper.opacity(0.72), in: PixelCornerShape(cornerRadius: 5))
            .overlay {
                PixelCornerShape(cornerRadius: 5)
                    .stroke(.pixelInk.opacity(0.22), lineWidth: 1)
            }
        }
    }

    private func detailRow(_ label: String, _ value: String) -> some View {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(label)
                .retroFont(size: 9, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk.opacity(0.52))
                .frame(width: 106, alignment: .leading)

            Text(value)
                .retroFont(size: 11, weight: .bold, design: .monospaced)
                .foregroundStyle(.pixelInk)
                .multilineTextAlignment(.leading)
                .textSelection(.enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 9)
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(.pixelInk.opacity(0.1))
                .frame(height: 1)
        }
    }

    private func dateText(_ date: Date) -> String {
        Self.dateFormatter.string(from: date)
    }

    private func sampleRateText(_ sampleRate: Double?) -> String {
        guard let sampleRate else {
            return "Unavailable"
        }

        return sampleRate.rounded() == sampleRate
            ? "\(Int(sampleRate)) Hz"
            : String(format: "%.2f Hz", sampleRate)
    }

    private static let dateFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .medium
        return formatter
    }()
}

enum RecordingWaveformSampler {
    static func render(from url: URL, targetCount: Int) -> [Double] {
        guard targetCount > 0 else {
            return []
        }

        let emptySamples = Array(repeating: 0.0, count: targetCount)

        do {
            let file = try AVAudioFile(forReading: url)
            let frameCount = Int(file.length)
            let format = file.processingFormat
            let channelCount = max(1, Int(format.channelCount))

            guard frameCount > 0 else {
                return emptySamples
            }

            var bucketSquares = Array(repeating: 0.0, count: targetCount)
            var bucketCounts = Array(repeating: 0, count: targetCount)
            let chunkSize = 4_096
            var globalFrameOffset = 0

            while globalFrameOffset < frameCount {
                let framesToRead = min(chunkSize, frameCount - globalFrameOffset)
                guard let buffer = AVAudioPCMBuffer(
                    pcmFormat: format,
                    frameCapacity: AVAudioFrameCount(framesToRead)
                ) else {
                    break
                }

                try file.read(into: buffer, frameCount: AVAudioFrameCount(framesToRead))
                let frameLength = Int(buffer.frameLength)

                guard frameLength > 0,
                      let channelData = buffer.floatChannelData else {
                    break
                }

                for frame in 0..<frameLength {
                    var mixedSample: Float = 0

                    for channelIndex in 0..<channelCount {
                        mixedSample += channelData[channelIndex][frame]
                    }

                    let normalizedSample = Double(mixedSample / Float(channelCount))
                    let bucketIndex = min(
                        targetCount - 1,
                        (globalFrameOffset + frame) * targetCount / frameCount
                    )
                    bucketSquares[bucketIndex] += normalizedSample * normalizedSample
                    bucketCounts[bucketIndex] += 1
                }

                globalFrameOffset += frameLength
            }

            var samples = bucketSquares.enumerated().map { index, sumSquares in
                guard bucketCounts[index] > 0 else {
                    return 0.0
                }

                return sqrt(sumSquares / Double(bucketCounts[index]))
            }

            let peak = samples.max() ?? 0
            guard peak > 0 else {
                return emptySamples
            }

            samples = samples.map { min(1, max(0.015, sqrt($0 / peak))) }
            return samples
        } catch {
            return emptySamples
        }
    }
}

private struct MiniPixelWaveformStrip: View {
    let seed: String
    let isPlaying: Bool

    private var levels: [Double] {
        let scalars = Array(seed.unicodeScalars).map { Int($0.value) }
        let base = scalars.reduce(17) { ($0 * 31 + $1) % 997 }

        return (0..<42).map { index in
            let value = (base + index * 37 + (index * index * 11)) % 100
            return 0.18 + Double(value) / 130.0
        }
    }

    var body: some View {
        Canvas { context, size in
            let cell: CGFloat = 3
            let gap: CGFloat = 3
            let step = cell + gap
            let midY = size.height * 0.5
            let maxRows = max(2, Int(size.height / step / 2))

            for index in levels.indices {
                let x = CGFloat(index) * step
                guard x < size.width else {
                    continue
                }

                let level = levels[index]
                let rows = max(1, Int((level * Double(maxRows)).rounded(.up)))

                for offset in -rows...rows {
                    let y = midY + CGFloat(offset) * step
                    let rect = CGRect(x: x, y: y, width: cell, height: cell)
                    let opacity = isPlaying ? 0.86 : 0.48
                    context.fill(Path(rect), with: .color(.pixelInk.opacity(opacity)))
                }
            }
        }
        .background(Color.pixelPanel.opacity(0.35))
        .overlay {
            Rectangle()
                .stroke(.pixelInk.opacity(0.2), lineWidth: 1)
        }
    }
}

@MainActor
private final class RecordingHistoryProjection: ObservableObject {
    @Published private(set) var recordings: [RecordingItem]
    @Published private(set) var playingRecordingID: RecordingItem.ID?
    @Published private(set) var isPlaybackPlaying: Bool
    @Published private(set) var playbackElapsed: TimeInterval
    @Published private(set) var transcribingRecordingID: RecordingItem.ID?
    @Published private(set) var copiedRecordingID: RecordingItem.ID?

    private var cancellables = Set<AnyCancellable>()

    init(recorder: AudioRecorderViewModel) {
        recordings = recorder.recordings
        playingRecordingID = recorder.playingRecordingID
        isPlaybackPlaying = recorder.isPlaybackPlaying
        playbackElapsed = TimeInterval(Int(recorder.playbackElapsed))
        transcribingRecordingID = recorder.transcribingRecordingID
        copiedRecordingID = recorder.copiedRecordingID

        recorder.$recordings
            .removeDuplicates()
            .sink { [weak self] in self?.recordings = $0 }
            .store(in: &cancellables)

        recorder.$playingRecordingID
            .removeDuplicates()
            .sink { [weak self] in self?.playingRecordingID = $0 }
            .store(in: &cancellables)

        recorder.$isPlaybackPlaying
            .removeDuplicates()
            .sink { [weak self] in self?.isPlaybackPlaying = $0 }
            .store(in: &cancellables)

        recorder.$playbackElapsed
            .map { TimeInterval(Int($0)) }
            .removeDuplicates()
            .sink { [weak self] in self?.playbackElapsed = $0 }
            .store(in: &cancellables)

        recorder.$transcribingRecordingID
            .removeDuplicates()
            .sink { [weak self] in self?.transcribingRecordingID = $0 }
            .store(in: &cancellables)

        recorder.$copiedRecordingID
            .removeDuplicates()
            .sink { [weak self] in self?.copiedRecordingID = $0 }
            .store(in: &cancellables)
    }
}

private enum HistoryLibraryMode: String, CaseIterable, Identifiable {
    case recordings
    case folders
    case tags

    var id: String { rawValue }
}

private struct RecordingHistoryView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(\.appLanguage) private var appLanguage
    @Environment(\.interfaceRetroFont) private var interfaceRetroFont
    @AppStorage("recordingFolders") private var savedFolderStorage = ""

    let recorder: AudioRecorderViewModel
    @StateObject private var projection: RecordingHistoryProjection
    @State private var libraryMode: HistoryLibraryMode = .recordings
    @State private var searchText = ""
    @State private var selectedFolder: String?
    @State private var selectedTag: String?
    @State private var expandedRecordingID: RecordingItem.ID?
    @State private var isSelectionMode = false
    @State private var selectedRecordingIDs: Set<RecordingItem.ID> = []
    @State private var fullScreenRecording: RecordingItem?
    @State private var showingNewFolder = false
    @State private var showingShareSheet = false

    init(recorder: AudioRecorderViewModel) {
        self.recorder = recorder
        _projection = StateObject(wrappedValue: RecordingHistoryProjection(recorder: recorder))
    }

    private var folderNames: [String] {
        let builtIns = ["Ideas", "Journal", "Interviews", "Field notes"]
        let saved = savedFolderStorage
            .split(separator: "\n")
            .map(String.init)
            .filter { !$0.isEmpty }
        return Array(Set(builtIns + saved)).sorted { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending }
    }

    private var tagNames: [String] {
        Array(Set(projection.recordings.flatMap(\.tags)))
            .sorted { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending }
    }

    private var filteredRecordings: [RecordingItem] {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        return projection.recordings.filter { recording in
            let matchesFolder = selectedFolder == nil || recording.folderName == selectedFolder
            let matchesTag = selectedTag == nil || recording.tags.contains(selectedTag!)
            let searchableText = [
                recording.title,
                recording.folderName ?? "",
                recording.transcript ?? "",
                recording.tags.joined(separator: " ")
            ].joined(separator: " ").lowercased()
            let matchesSearch = query.isEmpty || searchableText.contains(query)
            return matchesFolder && matchesTag && matchesSearch
        }
    }

    private var selectedRecordings: [RecordingItem] {
        projection.recordings.filter { selectedRecordingIDs.contains($0.id) }
    }

    var body: some View {
        ZStack {
            AdaptiveAppBackground()

            GeometryReader { proxy in
                VStack(alignment: .leading, spacing: 8) {
                    historyHeader
                    searchField
                    scopePicker

                    Group {
                        switch libraryMode {
                        case .recordings:
                            recordingsContent
                        case .folders:
                            foldersContent
                        case .tags:
                            tagsContent
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(Color.pixelPaper)
                    .overlay {
                        Rectangle()
                            .stroke(.pixelInk, lineWidth: 3)
                    }

                    if isSelectionMode && libraryMode == .recordings {
                        selectionToolbar
                    }

                    historyFooter
                }
                .padding(9)
                .frame(width: max(0, proxy.size.width - 14), height: max(0, proxy.size.height - 12))
                .background(Color.pixelPanel)
                .overlay {
                    PixelCornerShape(cornerRadius: 8)
                        .stroke(.pixelInk, lineWidth: 3)
                }
                .padding(.horizontal, 7)
                .padding(.vertical, 6)
            }
        }
        .navigationTitle("")
        .navigationBarTitleDisplayMode(.inline)
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .navigationBar)
        .fullScreenCover(item: $fullScreenRecording) { recording in
            RecordingPlaybackView(recording: recording, recorder: recorder)
                .environment(\.appLanguage, appLanguage)
                .environment(\.interfaceRetroFont, interfaceRetroFont)
                .environment(\.font, interfaceRetroFont.font(size: 15, weight: .regular))
        }
        .sheet(isPresented: $showingNewFolder) {
            NewRecordingFolderView { folderName in
                addFolder(folderName)
            }
        }
        .sheet(isPresented: $showingShareSheet) {
            RecordingShareSheet(items: selectedRecordings.map(\.url))
        }
        .onChange(of: projection.recordings) { _, recordings in
            let existingIDs = Set(recordings.map(\.id))
            selectedRecordingIDs = selectedRecordingIDs.intersection(existingIDs)
            if let fullScreenRecording, existingIDs.contains(fullScreenRecording.id) == false {
                self.fullScreenRecording = nil
            }
            if recordings.isEmpty {
                isSelectionMode = false
            }
            if let expandedRecordingID, existingIDs.contains(expandedRecordingID) == false {
                self.expandedRecordingID = nil
            }
        }
    }

    private var historyHeader: some View {
        HStack(spacing: 8) {
            Button { dismiss() } label: {
                Image(systemName: "arrow.left")
                    .font(.system(size: 18, weight: .black))
                    .foregroundStyle(.pixelInk)
                    .frame(width: 38, height: 42)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 2) {
                Text("HISTORY")
                    .retroFont(size: 21, weight: .black, design: .monospaced)
                    .foregroundStyle(.pixelInk)
                Text("\(filteredRecordings.count) / \(projection.recordings.count) RECORDINGS")
                    .retroFont(size: 8, weight: .bold, design: .monospaced)
                    .foregroundStyle(.pixelInk.opacity(0.56))
            }
            .frame(maxWidth: .infinity, alignment: .leading)

            Button { showingNewFolder = true } label: {
                Image(systemName: "folder.badge.plus")
                    .font(.system(size: 17, weight: .black))
                    .foregroundStyle(.pixelInk)
                    .frame(width: 38, height: 42)
            }
            .buttonStyle(.plain)

            Button {
                isSelectionMode.toggle()
                selectedRecordingIDs.removeAll()
            } label: {
                Image(systemName: isSelectionMode ? "xmark" : "checkmark.square")
                    .font(.system(size: 17, weight: .black))
                    .foregroundStyle(.pixelInk)
                    .frame(width: 38, height: 42)
            }
            .buttonStyle(.plain)
            .disabled(projection.recordings.isEmpty)
        }
        .padding(.horizontal, 6)
        .frame(height: 46)
        .background(Color.pixelPaper)
        .overlay { Rectangle().stroke(.pixelInk, lineWidth: 2) }
    }

    private var searchField: some View {
        HStack(spacing: 8) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 14, weight: .black))
            TextField("SEARCH TITLE, TEXT, #TAG...", text: $searchText)
                .retroFont(size: 10, weight: .black, design: .monospaced)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            if searchText.isEmpty == false {
                Button { searchText = "" } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 13, weight: .black))
                }
                .buttonStyle(.plain)
            }
        }
        .foregroundStyle(.pixelInk)
        .padding(.horizontal, 10)
        .frame(height: 38)
        .background(Color.pixelPaper)
        .overlay { Rectangle().stroke(.pixelInk, lineWidth: 2) }
    }

    private var scopePicker: some View {
        HStack(spacing: 3) {
            scopeButton("RECORDINGS", mode: .recordings)
            scopeButton("FOLDERS", mode: .folders)
            scopeButton("# TAGS", mode: .tags)
        }
        .frame(height: 34)
    }

    private func scopeButton(_ title: String, mode: HistoryLibraryMode) -> some View {
        Button {
            libraryMode = mode
            if mode != .recordings {
                isSelectionMode = false
                selectedRecordingIDs.removeAll()
            }
        } label: {
            Text(title)
                .retroFont(size: 9, weight: .black, design: .monospaced)
                .foregroundStyle(libraryMode == mode ? .pixelPaper : .pixelInk)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(libraryMode == mode ? Color.pixelInk : Color.clear)
        }
        .buttonStyle(.plain)
        .overlay(alignment: .bottom) { Rectangle().fill(.pixelInk).frame(height: 2) }
    }

    @ViewBuilder
    private var recordingsContent: some View {
        VStack(spacing: 0) {
            if let selectedFolder {
                activeFolderFilterBar(selectedFolder)
            }

            if filteredRecordings.isEmpty {
                VStack(spacing: 12) {
                    PixelSpeakerGrille().frame(width: 64, height: 52).opacity(0.44)
                    Text(projection.recordings.isEmpty ? appLanguage.text(.noRecordings).uppercased() : "NO MATCHING RECORDINGS")
                        .retroFont(size: 13, weight: .black, design: .monospaced)
                        .foregroundStyle(.pixelInk.opacity(0.62))
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                ScrollView {
                    LazyVStack(spacing: 0) {
                        ForEach(filteredRecordings) { recording in
                            RecordingRowView(
                                recording: recording,
                                recorder: recorder,
                                isPlaying: projection.isPlaybackPlaying && projection.playingRecordingID == recording.id,
                                isPlaybackActive: projection.playingRecordingID == recording.id,
                                playbackElapsed: projection.playbackElapsed,
                                isTranscribing: projection.transcribingRecordingID == recording.id,
                                isCopied: projection.copiedRecordingID == recording.id,
                                languageTitle: recorder.languageTitle(for: recording),
                                isExpanded: expandedRecordingID == recording.id,
                                isSelectionMode: isSelectionMode,
                                isSelected: selectedRecordingIDs.contains(recording.id),
                                searchQuery: searchText,
                                onToggleSelection: { toggleSelection(for: recording) },
                                onToggleExpansion: { toggleExpansion(for: recording) },
                                onDelete: {
                                    recorder.delete(recording)
                                    selectedRecordingIDs.remove(recording.id)
                                },
                                onOpenFullscreen: { openFullScreenPlayback(recording) }
                            )
                            .equatable()
                        }
                    }
                }
            }
        }
    }

    private func activeFolderFilterBar(_ folderName: String) -> some View {
        HStack(spacing: 8) {
            Image(systemName: "folder.fill")
                .font(.system(size: 12, weight: .black))

            Text(folderName)
                .retroFont(size: 10, weight: .black, design: .monospaced)
                .lineLimit(1)
                .truncationMode(.tail)

            Spacer(minLength: 6)

            Button {
                selectedFolder = nil
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 12, weight: .black))
                    Text("CLEAR FOLDER")
                        .retroFont(size: 8, weight: .black, design: .monospaced)
                }
                .foregroundStyle(.pixelInk)
                .padding(.horizontal, 8)
                .frame(height: 28)
                .background(Color.pixelPanel.opacity(0.56), in: PixelCornerShape(cornerRadius: 3))
            }
            .buttonStyle(.plain)
            .accessibilityLabel("Clear folder selection")
        }
        .foregroundStyle(.pixelInk)
        .padding(.horizontal, 10)
        .frame(height: 36)
        .background(Color.pixelPaper.opacity(0.78))
        .overlay(alignment: .bottom) {
            Rectangle()
                .fill(.pixelInk.opacity(0.26))
                .frame(height: 1)
        }
    }

    private var foldersContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("FOLDERS")
                    .retroFont(size: 11, weight: .black, design: .monospaced)
                    .foregroundStyle(.pixelInk.opacity(0.64))

                folderTile("All recordings", count: projection.recordings.count, isWide: true)

                LazyVGrid(columns: [GridItem(.flexible(), spacing: 9), GridItem(.flexible(), spacing: 9)], spacing: 9) {
                    ForEach(folderNames, id: \.self) { folder in
                        folderTile(folder, count: projection.recordings.filter { $0.folderName == folder }.count, isWide: false)
                    }
                }
            }
            .padding(12)
        }
    }

    @ViewBuilder
    private func folderTile(_ title: String, count: Int, isWide: Bool) -> some View {
        if isWide {
            folderTileButton(title, count: count, minHeight: 58)
                .gridCellColumns(2)
        } else {
            folderTileButton(title, count: count, minHeight: 94)
        }
    }

    private func folderTileButton(_ title: String, count: Int, minHeight: CGFloat) -> some View {
        Button {
            selectedFolder = title == "All recordings" ? nil : title
            selectedTag = nil
            libraryMode = .recordings
        } label: {
            HStack(spacing: 10) {
                Text("▰")
                    .font(.system(size: 23, weight: .black))
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .retroFont(size: 11, weight: .black, design: .monospaced)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                    Text("\(count) RECORDINGS")
                        .retroFont(size: 8, weight: .bold, design: .monospaced)
                        .foregroundStyle(.pixelInk.opacity(0.56))
                }
                Spacer(minLength: 0)
                Text("›")
                    .font(.system(size: 18, weight: .black))
            }
            .foregroundStyle(.pixelInk)
            .padding(10)
            .frame(maxWidth: .infinity, minHeight: minHeight, alignment: .leading)
            .background(Color.pixelPaper.opacity(0.72), in: PixelCornerShape(cornerRadius: 4))
            .overlay { PixelCornerShape(cornerRadius: 4).stroke(.pixelInk.opacity(0.72), lineWidth: 2) }
        }
        .buttonStyle(.plain)
    }

    private var tagsContent: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text("TAG CLOUD")
                    .retroFont(size: 11, weight: .black, design: .monospaced)
                    .foregroundStyle(.pixelInk.opacity(0.64))

                if tagNames.isEmpty {
                    Text("ADD #TAGS FROM A RECORDING")
                        .retroFont(size: 11, weight: .black, design: .monospaced)
                        .foregroundStyle(.pixelInk.opacity(0.54))
                        .frame(maxWidth: .infinity, minHeight: 100)
                } else {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 108), spacing: 9)], spacing: 9) {
                        ForEach(tagNames, id: \.self) { tag in
                            Button {
                                selectedTag = tag
                                selectedFolder = nil
                                libraryMode = .recordings
                            } label: {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(tag)
                                        .retroFont(size: 12, weight: .black, design: .monospaced)
                                    Text("\(projection.recordings.filter { $0.tags.contains(tag) }.count) RECORDINGS")
                                        .retroFont(size: 8, weight: .bold, design: .monospaced)
                                        .foregroundStyle(.pixelInk.opacity(0.56))
                                }
                                .foregroundStyle(.pixelInk)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(10)
                                .background(Color.pixelPanel.opacity(0.44), in: PixelCornerShape(cornerRadius: 4))
                                .overlay { PixelCornerShape(cornerRadius: 4).stroke(.pixelInk.opacity(0.72), lineWidth: 2) }
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
            }
            .padding(12)
        }
    }

    private var selectionToolbar: some View {
        HStack(spacing: 9) {
            Text(appLanguage.format(.selectedCountFormat, selectedRecordingIDs.count))
                .retroFont(size: 11, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk.opacity(0.72))
                .lineLimit(1)
                .minimumScaleFactor(0.72)

            Spacer(minLength: 3)

            Button { showingShareSheet = true } label: {
                Image(systemName: "square.and.arrow.up")
                    .font(.system(size: 17, weight: .black))
                    .foregroundStyle(selectedRecordingIDs.isEmpty ? .pixelInk.opacity(0.42) : .pixelPaper)
                    .frame(width: 48, height: 42)
                    .background(selectedRecordingIDs.isEmpty ? Color.pixelInk.opacity(0.12) : Color.pixelInk, in: PixelCornerShape(cornerRadius: 5))
            }
            .buttonStyle(.plain)
            .disabled(selectedRecordingIDs.isEmpty)

            Button { deleteSelectedRecordings() } label: {
                Image(systemName: "trash.fill")
                    .font(.system(size: 17, weight: .black))
                    .foregroundStyle(selectedRecordingIDs.isEmpty ? .pixelInk.opacity(0.42) : .pixelPaper)
                    .frame(width: 48, height: 42)
                    .background(selectedRecordingIDs.isEmpty ? Color.pixelInk.opacity(0.12) : Color.pixelRed, in: PixelCornerShape(cornerRadius: 5))
            }
            .buttonStyle(.plain)
            .disabled(selectedRecordingIDs.isEmpty)
        }
        .padding(.horizontal, 10)
        .frame(maxWidth: .infinity, minHeight: 50)
        .background(Color.pixelPaper)
        .overlay { Rectangle().stroke(.pixelInk.opacity(0.72), lineWidth: 2) }
    }

    private var historyFooter: some View {
        HStack {
            PixelSpeakerGrille().frame(width: 36, height: 24).opacity(0.54)
            Spacer()
            Text("\(filteredRecordings.count) RECORDINGS")
                .retroFont(size: 11, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk.opacity(0.64))
                .lineLimit(1)
                .minimumScaleFactor(0.72)
            Spacer()
            PixelSpeakerGrille().frame(width: 36, height: 24).opacity(0.54)
        }
        .padding(.horizontal, 10)
        .frame(height: 28)
    }

    private func addFolder(_ folderName: String) {
        let cleanName = folderName.trimmingCharacters(in: .whitespacesAndNewlines)
        guard cleanName.isEmpty == false else { return }
        var names = savedFolderStorage.split(separator: "\n").map(String.init)
        if names.contains(where: { $0.caseInsensitiveCompare(cleanName) == .orderedSame }) == false {
            names.append(cleanName)
            savedFolderStorage = names.joined(separator: "\n")
        }
        libraryMode = .folders
    }

    private func openFullScreenPlayback(_ recording: RecordingItem) {
        recorder.stopCurrentPlayback()
        fullScreenRecording = recording
    }

    private func toggleExpansion(for recording: RecordingItem) {
        withAnimation(.spring(response: 0.28, dampingFraction: 0.86)) {
            expandedRecordingID = expandedRecordingID == recording.id ? nil : recording.id
        }
    }

    private func toggleSelection(for recording: RecordingItem) {
        if selectedRecordingIDs.contains(recording.id) {
            selectedRecordingIDs.remove(recording.id)
        } else {
            selectedRecordingIDs.insert(recording.id)
        }
    }

    private func deleteSelectedRecordings() {
        recorder.deleteRecordings(with: selectedRecordingIDs)
        selectedRecordingIDs.removeAll()
        isSelectionMode = false
    }
}

private struct NewRecordingFolderView: View {
    @Environment(\.dismiss) private var dismiss

    let onSave: (String) -> Void
    @State private var folderName = ""

    var body: some View {
        NavigationStack {
            ZStack {
                AdaptiveAppBackground()

                VStack(alignment: .leading, spacing: 14) {
                    Text("NEW FOLDER")
                        .retroFont(size: 18, weight: .black, design: .monospaced)
                        .foregroundStyle(.pixelInk)

                    TextField("Folder name", text: $folderName)
                        .retroFont(size: 13, weight: .bold, design: .monospaced)
                        .textInputAutocapitalization(.words)
                        .padding(.horizontal, 11)
                        .frame(height: 46)
                        .background(Color.pixelPaper)
                        .overlay { Rectangle().stroke(.pixelInk, lineWidth: 2) }

                    Button {
                        onSave(folderName)
                        dismiss()
                    } label: {
                        Text("CREATE FOLDER")
                            .retroFont(size: 12, weight: .black, design: .monospaced)
                            .foregroundStyle(.pixelPaper)
                            .frame(maxWidth: .infinity, minHeight: 46)
                            .background(Color.pixelInk, in: PixelCornerShape(cornerRadius: 5))
                    }
                    .buttonStyle(.plain)
                    .disabled(folderName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .opacity(folderName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.45 : 1)

                    Spacer()
                }
                .padding(18)
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("CANCEL") { dismiss() }
                        .retroFont(size: 10, weight: .black, design: .monospaced)
                }
            }
        }
        .presentationDetents([.height(260)])
    }
}

private struct RecordingTagEditorView: View {
    @Environment(\.dismiss) private var dismiss

    let recording: RecordingItem
    @ObservedObject var recorder: AudioRecorderViewModel
    @State private var tags: [String]
    @State private var newTag = ""

    init(recording: RecordingItem, recorder: AudioRecorderViewModel) {
        self.recording = recording
        self.recorder = recorder
        _tags = State(initialValue: recording.tags)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AdaptiveAppBackground()

                VStack(alignment: .leading, spacing: 14) {
                    Text(recording.title)
                        .retroFont(size: 13, weight: .black, design: .monospaced)
                        .foregroundStyle(.pixelInk)
                        .lineLimit(2)

                    if tags.isEmpty {
                        Text("NO TAGS YET")
                            .retroFont(size: 10, weight: .bold, design: .monospaced)
                            .foregroundStyle(.pixelInk.opacity(0.56))
                    } else {
                        LazyVGrid(columns: [GridItem(.adaptive(minimum: 100), spacing: 8)], spacing: 8) {
                            ForEach(tags, id: \.self) { tag in
                                HStack(spacing: 5) {
                                    Text(tag)
                                        .retroFont(size: 10, weight: .black, design: .monospaced)
                                        .lineLimit(1)
                                    Button {
                                        tags.removeAll { $0 == tag }
                                    } label: {
                                        Image(systemName: "xmark")
                                            .font(.system(size: 9, weight: .black))
                                    }
                                    .buttonStyle(.plain)
                                }
                                .foregroundStyle(.pixelInk)
                                .padding(.horizontal, 8)
                                .frame(minHeight: 34)
                                .background(Color.pixelPanel.opacity(0.48), in: PixelCornerShape(cornerRadius: 4))
                                .overlay { PixelCornerShape(cornerRadius: 4).stroke(.pixelInk.opacity(0.62), lineWidth: 1) }
                            }
                        }
                    }

                    HStack(spacing: 7) {
                        TextField("#tag", text: $newTag)
                            .retroFont(size: 12, weight: .bold, design: .monospaced)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .padding(.horizontal, 9)
                            .frame(height: 42)
                            .background(Color.pixelPaper)
                            .overlay { Rectangle().stroke(.pixelInk, lineWidth: 2) }

                        Button {
                            addTag()
                        } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 16, weight: .black))
                                .foregroundStyle(.pixelPaper)
                                .frame(width: 44, height: 42)
                                .background(Color.pixelInk, in: PixelCornerShape(cornerRadius: 4))
                        }
                        .buttonStyle(.plain)
                    }

                    Spacer()
                }
                .padding(18)
            }
            .navigationTitle("TAGS")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("CANCEL") { dismiss() }
                        .retroFont(size: 10, weight: .black, design: .monospaced)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("SAVE") {
                        recorder.saveTags(tags, for: recording)
                        dismiss()
                    }
                    .retroFont(size: 10, weight: .black, design: .monospaced)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func addTag() {
        let cleanTag = newTag.trimmingCharacters(in: .whitespacesAndNewlines)
        guard cleanTag.isEmpty == false else { return }
        let normalized = cleanTag.hasPrefix("#") ? cleanTag : "#\(cleanTag)"
        if tags.contains(normalized) == false {
            tags.append(normalized)
        }
        newTag = ""
    }
}

private struct RecordingFolderPickerView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage("recordingFolders") private var savedFolderStorage = ""

    let recording: RecordingItem
    @ObservedObject var recorder: AudioRecorderViewModel
    @State private var selectedFolder: String?

    init(recording: RecordingItem, recorder: AudioRecorderViewModel) {
        self.recording = recording
        self.recorder = recorder
        _selectedFolder = State(initialValue: recording.folderName)
    }

    private var folders: [String] {
        let builtIns = ["Ideas", "Journal", "Interviews", "Field notes"]
        let saved = savedFolderStorage.split(separator: "\n").map(String.init)
        return Array(Set(builtIns + saved)).sorted { $0.localizedCaseInsensitiveCompare($1) == .orderedAscending }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AdaptiveAppBackground()

                ScrollView {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 125), spacing: 9)], spacing: 9) {
                        folderButton("Unfiled", folder: nil)
                        ForEach(folders, id: \.self) { folder in
                            folderButton(folder, folder: folder)
                        }
                    }
                    .padding(18)
                }
            }
            .navigationTitle("MOVE TO FOLDER")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("CANCEL") { dismiss() }
                        .retroFont(size: 10, weight: .black, design: .monospaced)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("DONE") {
                        recorder.moveRecording(recording, to: selectedFolder)
                        dismiss()
                    }
                    .retroFont(size: 10, weight: .black, design: .monospaced)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func folderButton(_ title: String, folder: String?) -> some View {
        Button {
            selectedFolder = folder
        } label: {
            VStack(alignment: .leading, spacing: 7) {
                Text("▰")
                    .font(.system(size: 23, weight: .black))
                Text(title)
                    .retroFont(size: 10, weight: .black, design: .monospaced)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                Image(systemName: selectedFolder == folder ? "checkmark.square.fill" : "square")
                    .font(.system(size: 13, weight: .black))
            }
            .foregroundStyle(.pixelInk)
            .frame(maxWidth: .infinity, minHeight: 92, alignment: .leading)
            .padding(10)
            .background(selectedFolder == folder ? Color.pixelPanel.opacity(0.72) : Color.pixelPaper.opacity(0.72), in: PixelCornerShape(cornerRadius: 4))
            .overlay { PixelCornerShape(cornerRadius: 4).stroke(.pixelInk.opacity(0.72), lineWidth: 2) }
        }
        .buttonStyle(.plain)
    }
}

struct RecordingShareMenu<ShareLabelView: View>: View {
    @Environment(\.appLanguage) private var appLanguage

    let recording: RecordingItem
    private let label: () -> ShareLabelView

    init(recording: RecordingItem, @ViewBuilder label: @escaping () -> ShareLabelView) {
        self.recording = recording
        self.label = label
    }

    private var transcriptToShare: String? {
        guard let transcript = recording.transcript?.trimmingCharacters(in: .whitespacesAndNewlines),
              transcript.isEmpty == false else {
            return nil
        }

        return transcript
    }

    var body: some View {
        if let transcriptToShare {
            Menu {
                ShareLink(item: transcriptToShare) {
                    Label(textShareTitle, systemImage: "text.quote")
                }

                ShareLink(item: recording.url) {
                    Label(audioShareTitle, systemImage: "waveform")
                }
            } label: {
                label()
            }
        } else {
            ShareLink(item: recording.url) {
                label()
            }
        }
    }

    private var textShareTitle: String {
        switch appLanguage.resolvedLanguage {
        case .system, .simplifiedChinese:
            return "分享文本"
        case .traditionalChinese:
            return "分享文字"
        case .english:
            return "Share Text"
        case .spanish:
            return "Compartir texto"
        case .arabic:
            return "مشاركة النص"
        case .portuguese:
            return "Compartilhar texto"
        case .russian:
            return "Поделиться текстом"
        case .japanese:
            return "テキストを共有"
        case .german:
            return "Text teilen"
        case .french:
            return "Partager le texte"
        }
    }

    private var audioShareTitle: String {
        switch appLanguage.resolvedLanguage {
        case .system, .simplifiedChinese:
            return "分享音频"
        case .traditionalChinese:
            return "分享音訊"
        case .english:
            return "Share Audio"
        case .spanish:
            return "Compartir audio"
        case .arabic:
            return "مشاركة الصوت"
        case .portuguese:
            return "Compartilhar áudio"
        case .russian:
            return "Поделиться аудио"
        case .japanese:
            return "音声を共有"
        case .german:
            return "Audio teilen"
        case .french:
            return "Partager l’audio"
        }
    }
}

private struct RecordingShareSheet: UIViewControllerRepresentable {
    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

private struct RecordingTagCloud: View {
    @Environment(\.appLanguage) private var appLanguage

    let recording: RecordingItem
    @ObservedObject var recorder: AudioRecorderViewModel
    let onLanguageTap: () -> Void

    var body: some View {
        HStack(spacing: 7) {
            InfoTag(systemName: "timer", text: recording.durationText)

            Button(action: onLanguageTap) {
                InfoTag(
                    systemName: "globe",
                    text: recorder.languageTitle(for: recording),
                    isInteractive: true
                )
            }
            .buttonStyle(.plain)

            if recording.transcript != nil {
                InfoTag(systemName: "textformat.size", text: appLanguage.format(.characterCountFormat, recording.transcriptCharacterCount))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

private struct InfoTag: View {
    let systemName: String
    let text: String
    var isInteractive = false
    var fontSize: CGFloat = 11

    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: systemName)
                .font(.caption2.weight(.bold))

            Text(text)
                .retroFont(size: fontSize, weight: .bold)
                .lineLimit(1)
                .minimumScaleFactor(0.72)
        }
        .foregroundStyle(isInteractive ? .pixelInk : .pixelInk.opacity(0.72))
        .padding(.horizontal, 2)
        .padding(.vertical, 2)
    }
}

private struct SettingsView: View {
    @Environment(\.dismiss) private var dismiss
    @AppStorage(AppLanguage.storageKey) private var appLanguageRaw = AppLanguage.system.rawValue
    @AppStorage(InterfaceRetroFont.storageKey) private var interfaceFontRaw = InterfaceRetroFont.system.rawValue
    @AppStorage(InterfaceColorTheme.storageKey) private var interfaceColorThemeRaw = InterfaceColorTheme.pocketOlive.rawValue
    @ObservedObject var recorder: AudioRecorderViewModel

    private var appLanguage: AppLanguage {
        AppLanguage.value(for: appLanguageRaw)
    }

    private var interfaceFont: InterfaceRetroFont {
        let selectedFont = InterfaceRetroFont.value(for: interfaceFontRaw)
        return selectedFont.supports(appLanguage) ? selectedFont : .system
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AdaptiveAppBackground()

                GeometryReader { proxy in
                    VStack(alignment: .leading, spacing: 8) {
                        settingsHeader

                        ScrollView {
                            VStack(alignment: .leading, spacing: 22) {
                                InterfaceColorThemePickerView(selectedRawValue: $interfaceColorThemeRaw)
                                AppLanguagePickerView(selectedRawValue: $appLanguageRaw)

                                InterfaceRetroFontPickerView(selectedRawValue: $interfaceFontRaw)

                                AudioProcessingSettingsPickerView(
                                    noiseReductionMode: $recorder.noiseReductionMode,
                                    echoCancellationMode: $recorder.echoCancellationMode,
                                    isEnabled: !recorder.isRecording
                                )

                                TranscriptionModelPickerView(selectedEngine: $recorder.transcriptionEngine)
                                AudioRecordingSettingsPickerView(
                                    selectedFormat: $recorder.recordingFileFormat,
                                    selectedSampleRate: $recorder.recordingSampleRate,
                                    selectedBitDepth: $recorder.recordingBitDepth,
                                    isEnabled: !recorder.isRecording
                                )
                            }
                            .padding(11)
                        }
                        .background(Color.pixelPaper)
                        .overlay {
                            Rectangle()
                                .stroke(.pixelInk, lineWidth: 3)
                        }
                    }
                    .padding(9)
                    .frame(
                        width: max(0, proxy.size.width - 14),
                        height: max(0, proxy.size.height - 12)
                    )
                    .background(Color.pixelPanel)
                    .overlay {
                        PixelCornerShape(cornerRadius: 8)
                            .stroke(.pixelInk, lineWidth: 3)
                    }
                    .padding(.horizontal, 7)
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .navigationBar)
        }
        .environment(\.appLanguage, appLanguage)
        .environment(\.layoutDirection, appLanguage.layoutDirection)
        .environment(\.interfaceRetroFont, interfaceFont)
        .environment(\.font, interfaceFont.font(size: 15, weight: .regular))
        .animation(.easeOut(duration: 0.18), value: interfaceColorThemeRaw)
    }

    private var settingsHeader: some View {
        HStack(spacing: 10) {
            Image(systemName: "slider.horizontal.3")
                .font(.system(size: 16, weight: .black))
                .foregroundStyle(.pixelInk)
                .frame(width: 34, height: 34)

            Text(appLanguage.text(.settings).uppercased())
                .retroFont(size: 21, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk)
                .lineLimit(1)
                .minimumScaleFactor(0.66)
                .frame(maxWidth: .infinity)

            Button {
                dismiss()
            } label: {
                Text(appLanguage.text(.done).uppercased())
                    .retroFont(size: 11, weight: .black, design: .monospaced)
                    .foregroundStyle(.pixelInk)
                    .lineLimit(1)
                    .minimumScaleFactor(0.58)
                    .frame(width: 62, height: 34)
            }
            .buttonStyle(.plain)
        }
        .padding(.horizontal, 7)
        .frame(height: 44)
        .background(Color.pixelPaper)
        .overlay {
            Rectangle()
                .stroke(.pixelInk, lineWidth: 2)
        }
    }
}

private struct AudioProcessingSettingsPickerView: View {
    @Environment(\.appLanguage) private var appLanguage

    @Binding var noiseReductionMode: NoiseReductionMode
    @Binding var echoCancellationMode: EchoCancellationMode
    let isEnabled: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionHeader(appLanguage.text(.noiseReduction))

            HStack(spacing: 8) {
                processingMenu(
                    label: "NR",
                    iconName: noiseReductionMode.iconName,
                    title: noiseReductionMode.title(language: appLanguage)
                ) {
                    ForEach(NoiseReductionMode.allCases) { mode in
                        Button(noiseReductionMenuTitle(for: mode)) {
                            guard mode.isAvailable else { return }
                            noiseReductionMode = mode
                        }
                        .disabled(!mode.isAvailable)
                    }
                }

                processingMenu(
                    label: "AEC",
                    iconName: echoCancellationMode.iconName,
                    title: echoCancellationMode.title(language: appLanguage)
                ) {
                    ForEach(EchoCancellationMode.allCases) { mode in
                        Button(echoCancellationMenuTitle(for: mode)) {
                            guard mode.isAvailable else { return }
                            echoCancellationMode = mode
                        }
                        .disabled(!mode.isAvailable)
                    }
                }
            }
            .disabled(!isEnabled)
            .opacity(isEnabled ? 1 : 0.52)
        }
    }

    private func processingMenu<Content: View>(
        label: String,
        iconName: String,
        title: String,
        @ViewBuilder content: () -> Content
    ) -> some View {
        PixelDropdownPanel(label: label) {
            Menu(content: content) {
                HStack(spacing: 4) {
                    Image(systemName: iconName)
                        .font(.system(size: 9, weight: .black))
                        .frame(width: 10)

                    Text(title)
                        .retroFont(size: 9, weight: .black, design: .monospaced)
                        .lineLimit(1)
                        .minimumScaleFactor(0.5)

                    Spacer(minLength: 2)

                    Image(systemName: "chevron.down")
                        .font(.system(size: 7, weight: .black))
                }
                .foregroundStyle(.pixelInk)
                .padding(.horizontal, 3)
                .frame(height: 19)
            }
            .buttonStyle(.plain)
        }
    }

    private func noiseReductionMenuTitle(for mode: NoiseReductionMode) -> String {
        let prefix = mode == noiseReductionMode ? "✓ " : ""
        let suffix = mode.isAvailable ? mode.subtitle(language: appLanguage) : appLanguage.text(.requiresRuntime)
        return "\(prefix)\(mode.title(language: appLanguage)) · \(suffix)"
    }

    private func echoCancellationMenuTitle(for mode: EchoCancellationMode) -> String {
        let prefix = mode == echoCancellationMode ? "✓ " : ""
        return "\(prefix)\(mode.title(language: appLanguage)) · \(mode.subtitle(language: appLanguage))"
    }
}

private struct InterfaceColorThemePickerView: View {
    @Environment(\.appLanguage) private var appLanguage

    @Binding var selectedRawValue: String

    private var selectedTheme: InterfaceColorTheme {
        InterfaceColorTheme.value(for: selectedRawValue)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionHeader(appLanguage.text(.interfaceTheme))

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 144), spacing: 8)], spacing: 8) {
                ForEach(InterfaceColorTheme.allCases) { theme in
                    Button {
                        selectedRawValue = theme.rawValue
                    } label: {
                        InterfaceColorThemeRow(
                            theme: theme,
                            isSelected: theme == selectedTheme
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct InterfaceColorThemeRow: View {
    let theme: InterfaceColorTheme
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 8) {
            Text(theme.title)
                .retroFont(size: 12, weight: .black, design: .monospaced)
                .foregroundStyle(.pixelInk)
                .lineLimit(1)
                .minimumScaleFactor(0.68)

            Spacer(minLength: 2)

            HStack(spacing: 3) {
                ForEach(Array(theme.previewSwatches.enumerated()), id: \.offset) { _, color in
                    Rectangle()
                        .fill(color)
                        .frame(width: 13, height: 13)
                        .overlay {
                            Rectangle()
                                .stroke(.pixelInk.opacity(0.2), lineWidth: 1)
                        }
                }
            }
        }
        .padding(.horizontal, 9)
        .padding(.vertical, 8)
        .frame(maxWidth: .infinity, minHeight: 40, alignment: .leading)
        .background(Color.pixelPanel.opacity(isSelected ? 0.98 : 0.72), in: PixelCornerShape(cornerRadius: 6))
        .overlay {
            PixelCornerShape(cornerRadius: 6)
                .stroke(.pixelInk.opacity(isSelected ? 0.92 : 0.24), lineWidth: isSelected ? 2 : 1)
        }
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

private struct AppLanguagePickerView: View {
    @Environment(\.appLanguage) private var appLanguage

    @Binding var selectedRawValue: String

    private var selectedLanguage: AppLanguage {
        AppLanguage.value(for: selectedRawValue)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            sectionHeader(appLanguage.text(.appLanguage))

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 124), spacing: 8)], spacing: 8) {
                ForEach(AppLanguage.allCases) { language in
                    Button {
                        selectedRawValue = language.rawValue
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            HStack(spacing: 5) {
                                Text(language.title(displayLanguage: appLanguage))
                                    .retroFont(size: 13, weight: .black)
                                    .lineLimit(1)
                                    .minimumScaleFactor(0.68)

                                Spacer(minLength: 2)

                                Image(systemName: language == selectedLanguage ? "checkmark.circle.fill" : "circle")
                                    .font(.caption.weight(.black))
                            }

                            Text(language.subtitle(displayLanguage: appLanguage))
                                .retroFont(size: 9, weight: .semibold)
                                .foregroundStyle(.pixelInk.opacity(0.54))
                                .lineLimit(1)
                                .minimumScaleFactor(0.66)
                        }
                        .foregroundStyle(.pixelInk)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 7)
                        .frame(maxWidth: .infinity, minHeight: 52, alignment: .leading)
                        .background(Color.pixelPanel.opacity(language == selectedLanguage ? 0.78 : 0.38), in: PixelCornerShape(cornerRadius: 6))
                        .overlay {
                            PixelCornerShape(cornerRadius: 6)
                                .stroke(.pixelInk.opacity(language == selectedLanguage ? 0.84 : 0.18), lineWidth: language == selectedLanguage ? 2 : 1)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct InterfaceRetroFontPickerView: View {
    @Environment(\.appLanguage) private var appLanguage

    @Binding var selectedRawValue: String

    private var options: [InterfaceRetroFont] {
        InterfaceRetroFont.availableOptions(for: appLanguage)
    }

    private var selectedFont: InterfaceRetroFont {
        let selectedFont = InterfaceRetroFont.value(for: selectedRawValue)
        return options.contains(selectedFont) ? selectedFont : .system
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(appLanguage.text(.interfaceFont))

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 156), spacing: 10)], spacing: 10) {
                ForEach(options) { font in
                    Button {
                        selectedRawValue = font.rawValue
                    } label: {
                        InterfaceRetroFontRow(
                            option: font,
                            displayLanguage: appLanguage,
                            isSelected: selectedFont == font
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct InterfaceRetroFontRow: View {
    let option: InterfaceRetroFont
    let displayLanguage: AppLanguage
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 8) {
                Text(option.title)
                    .font(option.font(size: 14, weight: .black, design: .monospaced))
                    .foregroundStyle(.pixelInk)
                    .lineLimit(1)
                    .minimumScaleFactor(0.58)

                Spacer(minLength: 4)

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.caption.weight(.black))
                    .foregroundStyle(.pixelInk.opacity(isSelected ? 1 : 0.3))
            }

            Text(option.sampleText(for: displayLanguage))
                .font(option.font(size: 19, weight: .black, design: .monospaced))
                .foregroundStyle(.pixelInk.opacity(0.88))
                .lineLimit(1)
                .minimumScaleFactor(0.44)
                .frame(maxWidth: .infinity, minHeight: 30, alignment: .leading)

            Text(option.subtitle)
                .font(option.font(size: 12, weight: .semibold, design: .monospaced))
                .foregroundStyle(.pixelInk.opacity(0.58))
                .lineLimit(1)
                .minimumScaleFactor(0.58)
        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 116, alignment: .topLeading)
        .background(Color.pixelPanel.opacity(isSelected ? 0.78 : 0.38), in: PixelCornerShape(cornerRadius: 6))
        .overlay {
            PixelCornerShape(cornerRadius: 6)
                .stroke(.pixelInk.opacity(isSelected ? 0.84 : 0.18), lineWidth: isSelected ? 2 : 1)
        }
    }
}

private struct TranscriptionModelPickerView: View {
    @Environment(\.appLanguage) private var appLanguage

    @Binding var selectedEngine: TranscriptionEngine

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(appLanguage.text(.transcriptionModel))

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 156), spacing: 10)], spacing: 10) {
                ForEach(TranscriptionEngine.allCases) { engine in
                    Button {
                        selectedEngine = engine
                    } label: {
                        TranscriptionModelRow(
                            engine: engine,
                            isSelected: selectedEngine == engine
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }
}

private struct TranscriptionModelRow: View {
    @Environment(\.appLanguage) private var appLanguage

    let engine: TranscriptionEngine
    let isSelected: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack(spacing: 8) {
                Image(systemName: engine.iconName)
                    .font(.headline.weight(.black))
                    .foregroundStyle(.pixelInk.opacity(isSelected ? 1 : 0.7))
                    .frame(width: 24)

                Spacer(minLength: 4)

                Text(engine.status(language: appLanguage))
                    .retroFont(size: 10, weight: .black, design: .rounded)
                    .foregroundStyle(engine.isAvailable ? .pixelInk : .pixelInk.opacity(0.44))
                    .padding(.horizontal, 7)
                    .padding(.vertical, 4)
                    .background(Color.pixelPaper.opacity(0.42), in: PixelCornerShape(cornerRadius: 4))
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
            }

            Text(engine.title(language: appLanguage))
                .retroFont(size: 15, weight: .black)
                .foregroundStyle(.pixelInk)
                .lineLimit(1)
                .minimumScaleFactor(0.7)

            Text(engine.subtitle(language: appLanguage))
                .retroFont(size: 11, weight: .semibold)
                .foregroundStyle(.pixelInk.opacity(engine.isAvailable ? 0.58 : 0.42))
                .lineLimit(2)
                .minimumScaleFactor(0.72)

            HStack {
                Spacer()

                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.caption.weight(.black))
                    .foregroundStyle(.pixelInk.opacity(isSelected ? 1 : 0.3))
            }
        }
        .padding(12)
        .frame(minHeight: 116, alignment: .topLeading)
        .background(Color.pixelPanel.opacity(isSelected ? 0.78 : 0.38), in: PixelCornerShape(cornerRadius: 6))
        .overlay {
            PixelCornerShape(cornerRadius: 6)
                .stroke(.pixelInk.opacity(isSelected ? 0.84 : 0.18), lineWidth: isSelected ? 2 : 1)
        }
    }
}

private struct AudioRecordingSettingsPickerView: View {
    @Environment(\.appLanguage) private var appLanguage

    @Binding var selectedFormat: RecordingAudioFileFormat
    @Binding var selectedSampleRate: RecordingSampleRate
    @Binding var selectedBitDepth: RecordingBitDepth
    let isEnabled: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 10) {
                sectionHeader(appLanguage.text(.audioRecordingSettings))

                Spacer()

                Text("\(selectedFormat.title) · \(selectedSampleRate.title) · \(selectedBitDepth.title)")
                    .retroFont(size: 12, weight: .black)
                    .foregroundStyle(.pixelInk)
                    .lineLimit(1)
                    .minimumScaleFactor(0.62)
            }

            VStack(alignment: .leading, spacing: 10) {
                Text(appLanguage.text(.audioFileFormat))
                    .retroFont(size: 12, weight: .black)
                    .foregroundStyle(.pixelInk.opacity(0.62))
                    .textCase(.uppercase)

                LazyVGrid(columns: [GridItem(.adaptive(minimum: 132), spacing: 10)], spacing: 10) {
                    ForEach(RecordingAudioFileFormat.allCases) { format in
                        Button {
                            selectedFormat = format
                        } label: {
                            AudioFormatOptionRow(
                                title: format.title,
                                subtitle: format.subtitle(language: appLanguage),
                                systemName: iconName(for: format),
                                isSelected: selectedFormat == format,
                                isEnabled: isEnabled
                            )
                        }
                        .buttonStyle(.plain)
                        .disabled(!isEnabled)
                    }
                }
            }

            optionGrid(
                title: appLanguage.text(.audioSampleRate),
                options: RecordingSampleRate.allCases,
                selectedOption: selectedSampleRate,
                label: { $0.title },
                onSelect: { selectedSampleRate = $0 }
            )

            optionGrid(
                title: appLanguage.text(.audioBitDepth),
                options: RecordingBitDepth.allCases,
                selectedOption: selectedBitDepth,
                label: { $0.title },
                onSelect: { selectedBitDepth = $0 }
            )
        }
        .disabled(!isEnabled)
        .opacity(isEnabled ? 1 : 0.62)
    }

    private func optionGrid<Option: Identifiable & Equatable>(
        title: String,
        options: [Option],
        selectedOption: Option,
        label: @escaping (Option) -> String,
        onSelect: @escaping (Option) -> Void
    ) -> some View where Option.ID: Hashable {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .retroFont(size: 12, weight: .black)
                .foregroundStyle(.pixelInk.opacity(0.62))
                .textCase(.uppercase)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: 8)], spacing: 8) {
                ForEach(options) { option in
                    Button {
                        onSelect(option)
                    } label: {
                        HStack(spacing: 6) {
                            Text(label(option))
                                .retroFont(size: 13, weight: .black, design: .monospaced)
                                .lineLimit(1)
                                .minimumScaleFactor(0.62)

                            Spacer(minLength: 2)

                            Image(systemName: selectedOption == option ? "checkmark.circle.fill" : "circle")
                                .font(.caption.weight(.black))
                        }
                        .foregroundStyle(.pixelInk.opacity(selectedOption == option ? 1 : 0.74))
                        .padding(.horizontal, 10)
                        .frame(height: 40)
                        .background(Color.pixelPanel.opacity(selectedOption == option ? 0.78 : 0.38), in: PixelCornerShape(cornerRadius: 6))
                        .overlay {
                            PixelCornerShape(cornerRadius: 6)
                                .stroke(.pixelInk.opacity(selectedOption == option ? 0.84 : 0.18), lineWidth: selectedOption == option ? 2 : 1)
                        }
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func iconName(for format: RecordingAudioFileFormat) -> String {
        switch format {
        case .caf:
            return "waveform"
        case .wav:
            return "waveform.path"
        case .m4a:
            return "music.note"
        case .aiff:
            return "doc.richtext"
        }
    }
}

private struct AudioFormatOptionRow: View {
    let title: String
    let subtitle: String
    let systemName: String
    let isSelected: Bool
    let isEnabled: Bool

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: systemName)
                .font(.headline.weight(.black))
                .foregroundStyle(.pixelInk.opacity(isSelected ? 1 : (isEnabled ? 0.7 : 0.34)))
                .frame(width: 24)

            VStack(alignment: .leading, spacing: 3) {
                Text(title)
                    .retroFont(size: 15, weight: .black)
                    .foregroundStyle(.pixelInk.opacity(isEnabled ? 1 : 0.42))
                    .lineLimit(1)

                Text(subtitle)
                    .retroFont(size: 11, weight: .semibold)
                    .foregroundStyle(.pixelInk.opacity(isEnabled ? 0.56 : 0.32))
                    .lineLimit(1)
                    .minimumScaleFactor(0.72)
            }

            Spacer(minLength: 4)

            Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                .font(.caption.weight(.black))
                .foregroundStyle(.pixelInk.opacity(isSelected ? 1 : 0.3))
        }
        .padding(.horizontal, 11)
        .padding(.vertical, 10)
        .frame(maxWidth: .infinity, minHeight: 64, alignment: .leading)
        .background(Color.pixelPanel.opacity(isSelected ? 0.78 : 0.38), in: PixelCornerShape(cornerRadius: 6))
        .overlay {
            PixelCornerShape(cornerRadius: 6)
                .stroke(.pixelInk.opacity(isSelected ? 0.84 : 0.18), lineWidth: isSelected ? 2 : 1)
        }
    }
}

private struct CassetteStylePickerView: View {
    @Environment(\.appLanguage) private var appLanguage

    @Binding var selectedRawValue: String

    private var selectedStyle: CassetteDeckStyle {
        CassetteDeckStyle(rawValue: selectedRawValue) ?? .studioBlack
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            sectionHeader(appLanguage.text(.cassetteStyle))

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(CassetteDeckStyle.allCases) { style in
                        Button {
                            selectedRawValue = style.rawValue
                        } label: {
                            VStack(alignment: .leading, spacing: 10) {
                                CassetteStyleThumbnail(style: style)
                                    .frame(width: 168, height: 104)

                                HStack(alignment: .center, spacing: 8) {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(style.title(language: appLanguage))
                                            .font(.subheadline.weight(.black))
                                            .foregroundStyle(.pixelInk)
                                            .lineLimit(1)
                                            .minimumScaleFactor(0.72)

                                        Text(style.subtitle(language: appLanguage))
                                            .font(.caption.weight(.semibold))
                                            .foregroundStyle(.pixelInk.opacity(0.56))
                                            .lineLimit(1)
                                    }

                                    Spacer(minLength: 4)

                                    Image(systemName: style == selectedStyle ? "checkmark.circle.fill" : "circle")
                                        .font(.headline.weight(.semibold))
                                        .foregroundStyle(.pixelInk.opacity(style == selectedStyle ? 1 : 0.34))
                                }
                            }
                            .padding(10)
                            .frame(width: 188)
                            .background(Color.pixelPanel.opacity(style == selectedStyle ? 0.78 : 0.38), in: PixelCornerShape(cornerRadius: 6))
                            .overlay {
                                PixelCornerShape(cornerRadius: 6)
                                    .stroke(.pixelInk.opacity(style == selectedStyle ? 0.84 : 0.18), lineWidth: style == selectedStyle ? 2 : 1)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.trailing, 18)
            }
        }
    }
}

struct LanguagePickerView: View {
    @Environment(\.appLanguage) private var appLanguage
    @ObservedObject var recorder: AudioRecorderViewModel
    let recording: RecordingItem
    @Environment(\.dismiss) private var dismiss
    @State private var searchText = ""
    @State private var customIdentifier = ""

    private var currentIdentifier: String {
        recorder.localeIdentifier(for: recording)
    }

    private var filteredOptions: [SpeechLanguageOption] {
        let trimmedSearch = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        guard trimmedSearch.isEmpty == false else {
            return recorder.localeChoices
        }

        return recorder.localeChoices.filter { option in
            option.title.localizedCaseInsensitiveContains(trimmedSearch)
                || option.subtitle.localizedCaseInsensitiveContains(trimmedSearch)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section(appLanguage.text(.current)) {
                    LanguageOptionRow(
                        option: SpeechLanguageOption.option(for: currentIdentifier),
                        isSelected: true
                    )
                }

                Section(appLanguage.text(.manualInput)) {
                    HStack(spacing: 12) {
                        TextField("zh-CN / en-US / yue-Hant-HK", text: $customIdentifier)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()

                        Button(appLanguage.text(.use)) {
                            recorder.setLocaleIdentifier(customIdentifier, for: recording)
                            dismiss()
                        }
                        .font(.subheadline.weight(.bold))
                    }
                }

                Section(appLanguage.text(.availableLanguages)) {
                    ForEach(filteredOptions) { option in
                        Button {
                            recorder.setLocaleIdentifier(option.id, for: recording)
                            dismiss()
                        } label: {
                            LanguageOptionRow(
                                option: option,
                                isSelected: option.id == currentIdentifier
                            )
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .searchable(text: $searchText, prompt: appLanguage.text(.searchLanguage))
            .navigationTitle(appLanguage.text(.recognitionLanguage))
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(appLanguage.text(.done)) {
                        dismiss()
                    }
                }
            }
            .onAppear {
                customIdentifier = currentIdentifier
            }
        }
        .presentationDetents([.medium, .large])
    }
}

private struct LanguageOptionRow: View {
    let option: SpeechLanguageOption
    let isSelected: Bool

    var body: some View {
        HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 3) {
                Text(option.title)
                    .font(.body.weight(.semibold))

                Text(option.subtitle)
                    .font(.caption.monospaced())
                    .foregroundStyle(.secondary)
            }

            Spacer()

            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(Color.accentColor)
                    .font(.title3)
            }
        }
        .contentShape(Rectangle())
    }
}

private struct TransportButton: View {
    let systemName: String
    let tint: Color
    let isEnabled: Bool
    var size: CGFloat = 76
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemName)
                .font(.system(size: size * 0.45, weight: .bold))
                .foregroundStyle(isEnabled ? tint : .pixelInk.opacity(0.24))
                .frame(width: size, height: size)
                .background(.black.opacity(isEnabled ? 0.32 : 0.16), in: Circle())
                .overlay {
                    Circle()
                        .stroke(isEnabled ? tint.opacity(0.58) : .pixelInk.opacity(0.08), lineWidth: 1)
                }
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}

@ViewBuilder
private func sectionHeader(_ title: String) -> some View {
    Text(title)
        .retroFont(size: 13, weight: .black, design: .monospaced)
        .foregroundStyle(.pixelInk.opacity(0.82))
        .textCase(.uppercase)
}
