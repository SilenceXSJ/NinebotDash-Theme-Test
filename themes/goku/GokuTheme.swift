// Copyright (c) 2026 SilenceXSJ
// SPDX-License-Identifier: GPL-3.0-only
// Dragon Ball character rights remain with their respective owners.
import Foundation

// @ninebot-theme
// id: goku
// swiftCase: goku
// kotlinCase: GOKU
// tier: community
// order: 1130
// name: GOKU
// shortTag: 七龙珠八形态
// subtitle: 左侧悟空八形态爆气 · 龟派气功充能 · 居中元气弹球形码表
// description: 开放式黄金留白七龙珠仪表盘。悟空独立立于左侧全高舞台并随功率切换小时候至自在极意八大形态，释放动态龟派气功能量流跨过留白直注屏幕正中的立体元气弹球形码表；球体具备沸腾等离子波浪外焰、宇宙元气螺旋汇聚与270°速度爆气光弧；右侧采用无框悬浮胶囊龙珠雷达与七颗龙珠电量指示，全分辨率零遮挡零局促。
// author: SilenceXSJ
// authorUrl: https://github.com/SilenceXSJ
// appearance: dark
// brands: all
// screens: all
// tags: anime, racing, dynamic
// entry: drawGokuTheme
// reactive: true
// navigation: true
// mapBackdrop: true
// continuousDynamic: true
// usesGear: false

private struct GokuStagePalette {
    let index: Int
    let code: String
    let shortCn: String
    let cnTitle: String
    let engTag: String
    let assetName: String
    let threshold: Double
    let primary: DashColor
    let secondary: DashColor
    let danger: DashColor
    let bgGlow: DashColor
    let coreWhite: DashColor
    let bpBase: Double
    let bpPeak: Double
    let portraitScale: Double
    let auraIntensity: Double
    let hasLightning: Bool
    let hasDebris: Bool
    let hasEnergyOrb: Bool
    let hasStardust: Bool
    let isNimbus: Bool
}

private let gokuSpriteAspect = 600.0 / 720.0

private let gokuStages: [GokuStagePalette] = [
    GokuStagePalette(
        index: 0, code: "KID", shortCn: "小时候", cnTitle: "小 时 候", engTag: "FLYING NIMBUS",
        assetName: "goku_stage_1", threshold: 0.00,
        primary: rgba(56.0, 189.0, 248.0), secondary: rgba(250.0, 204.0, 21.0), danger: rgba(251.0, 146.0, 60.0),
        bgGlow: rgba(14.0, 62.0, 118.0), coreWhite: rgba(244.0, 251.0, 255.0),
        bpBase: 10.0, bpPeak: 260.0, portraitScale: 0.90,
        auraIntensity: 0.42, hasLightning: false, hasDebris: false, hasEnergyOrb: false, hasStardust: false, isNimbus: true
    ),
    GokuStagePalette(
        index: 1, code: "BASE", shortCn: "黑发", cnTitle: "长 大 黑 发", engTag: "GENKIDAMA",
        assetName: "goku_stage_2", threshold: 0.08,
        primary: rgba(56.0, 189.0, 248.0), secondary: rgba(125.0, 211.0, 252.0), danger: rgba(249.0, 115.0, 22.0),
        bgGlow: rgba(12.0, 74.0, 110.0), coreWhite: rgba(240.0, 252.0, 255.0),
        bpBase: 416.0, bpPeak: 9000.0, portraitScale: 0.94,
        auraIntensity: 0.60, hasLightning: false, hasDebris: false, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 2, code: "SSJ1", shortCn: "超1", cnTitle: "超 赛 1", engTag: "SUPER SAIYAN",
        assetName: "goku_stage_3", threshold: 0.22,
        primary: rgba(250.0, 204.0, 21.0), secondary: rgba(254.0, 240.0, 138.0), danger: rgba(249.0, 115.0, 22.0),
        bgGlow: rgba(132.0, 88.0, 10.0), coreWhite: rgba(255.0, 252.0, 232.0),
        bpBase: 15000.0, bpPeak: 150000.0, portraitScale: 0.96,
        auraIntensity: 0.80, hasLightning: false, hasDebris: false, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 3, code: "SSJ2", shortCn: "超2", cnTitle: "超 赛 2", engTag: "SUPER SAIYAN 2",
        assetName: "goku_stage_4", threshold: 0.38,
        primary: rgba(234.0, 179.0, 8.0), secondary: rgba(96.0, 165.0, 250.0), danger: rgba(255.0, 96.0, 48.0),
        bgGlow: rgba(114.0, 78.0, 14.0), coreWhite: rgba(248.0, 252.0, 255.0),
        bpBase: 180000.0, bpPeak: 360000.0, portraitScale: 0.97,
        auraIntensity: 0.92, hasLightning: true, hasDebris: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 4, code: "SSJ3", shortCn: "超3", cnTitle: "超 赛 3", engTag: "SUPER SAIYAN 3",
        assetName: "goku_stage_5", threshold: 0.54,
        primary: rgba(249.0, 115.0, 22.0), secondary: rgba(253.0, 224.0, 71.0), danger: rgba(239.0, 68.0, 68.0),
        bgGlow: rgba(148.0, 48.0, 10.0), coreWhite: rgba(255.0, 246.0, 226.0),
        bpBase: 400000.0, bpPeak: 800000.0, portraitScale: 0.98,
        auraIntensity: 1.04, hasLightning: true, hasDebris: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 5, code: "SSG", shortCn: "超神", cnTitle: "超 赛 神 · 红", engTag: "SAIYAN GOD",
        assetName: "goku_stage_6", threshold: 0.68,
        primary: rgba(220.0, 38.0, 38.0), secondary: rgba(251.0, 113.0, 133.0), danger: rgba(255.0, 184.0, 48.0),
        bgGlow: rgba(142.0, 16.0, 28.0), coreWhite: rgba(255.0, 242.0, 244.0),
        bpBase: 850000.0, bpPeak: 1400000.0, portraitScale: 0.97,
        auraIntensity: 1.00, hasLightning: false, hasDebris: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 6, code: "SSB", shortCn: "超蓝", cnTitle: "超 赛 蓝", engTag: "KAMEHAMEHA BLUE",
        assetName: "goku_stage_7", threshold: 0.81,
        primary: rgba(6.0, 182.0, 212.0), secondary: rgba(56.0, 189.0, 248.0), danger: rgba(129.0, 140.0, 248.0),
        bgGlow: rgba(8.0, 92.0, 138.0), coreWhite: rgba(236.0, 253.0, 255.0),
        bpBase: 1500000.0, bpPeak: 3200000.0, portraitScale: 0.98,
        auraIntensity: 1.12, hasLightning: false, hasDebris: true, hasEnergyOrb: true, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 7, code: "UI", shortCn: "极意", cnTitle: "自 在 极 意", engTag: "ULTRA INSTINCT",
        assetName: "goku_stage_8", threshold: 0.92,
        primary: rgba(226.0, 232.0, 240.0), secondary: rgba(167.0, 139.0, 250.0), danger: rgba(56.0, 189.0, 248.0),
        bgGlow: rgba(64.0, 44.0, 134.0), coreWhite: rgba(252.0, 253.0, 255.0),
        bpBase: 5000000.0, bpPeak: 9999999.0, portraitScale: 0.99,
        auraIntensity: 1.18, hasLightning: false, hasDebris: true, hasEnergyOrb: false, hasStardust: true, isNimbus: false
    )
]

private let gokuNight = rgba(4.0, 6.0, 14.0)
private let gokuDragonOrange = rgba(251.0, 146.0, 60.0)
private let gokuDragonGold = rgba(250.0, 204.0, 21.0)
private let gokuDragonStarRed = rgba(220.0, 38.0, 38.0)
private let gokuRadarGreen = rgba(34.0, 224.0, 128.0)
private let gokuSenzuGreen = rgba(34.0, 245.0, 142.0)
private let gokuGenkiCyan = rgba(56.0, 189.0, 248.0)
private let gokuRed = rgba(255.0, 44.0, 58.0)
private let gokuAmber = rgba(255.0, 154.0, 36.0)
private let gokuTransitionSec = 0.44
private let gokuHoldLockSec = 0.55
private let gokuHysteresis = 0.028

private let gokuRadarBlipsX: [Double] = [0.00, -0.44, 0.46, -0.26, 0.34, -0.52, 0.16]
private let gokuRadarBlipsY: [Double] = [-0.52, -0.20, -0.24, 0.38, 0.32, 0.14, 0.54]

private struct GokuState {
    let activeIndex: Int
    let previousIndex: Int
    let transRemainSec: Double
    let holdSec: Double
    let kiNorm: Double
}

// Verified Zero-Overlap Golden-Ratio Open Layout (v2.1):
// - Left Hero (0%..30%): Full-height Goku stage with seamless cosmic blend
// - Breathing Ki Channel (30%..35%): Flowing Kamehameha / Genki ribbons feeding the orb
// - Center Monumental Hero (52.5% X, R <= 17.2% W): Boiling-plasma Spirit Bomb / Kamehameha Speedometer
// - Right Open Telemetry (76.5%..98%): Restrained mini Dragon Radar + 7-Dragon-Ball Battery Reserve
// - Slim Top & Bottom Rails (34px each): Maximum vertical breathing room
private struct GokuFrame {
    let ctx: DashThemeContext
    let stage: ResponsiveStage
    let screen: DashRect
    let topBar: DashRect
    let bottomRail: DashRect
    let leftHero: DashRect
    let rightHud: DashRect
    let orbCenterX: Double
    let orbCenterY: Double
    let orbRadius: Double
    let mapMix: Double
    let state: GokuState
}

private func gokuDistance(_ x: Double, _ y: Double) -> Double {
    let scale = dMax(dAbs(x), dAbs(y))
    guard scale > 0.0 else { return 0.0 }
    let ratio = dMin(dAbs(x), dAbs(y)) / scale
    let square = 1.0 + ratio * ratio
    var root = 1.0
    var i = 0
    while i < 4 {
        root = (root + square / root) * 0.5
        i += 1
    }
    return root * scale
}

private func gokuLabel(_ c: DashCanvas, _ text: String, _ x: Double, _ y: Double, _ size: Double,
                       _ color: DashColor, _ align: DashTextAlign = DashTextAlign.left) {
    c.drawText(text: text, x: x, y: y, size: size, weight: DashFontWeight.bold, color: color, align: align, monoDigits: true)
}

private func gokuStarPath(_ cx: Double, _ cy: Double, _ outerR: Double, _ innerR: Double) -> DashPath {
    let p = DashPath()
    for i in 0..<10 {
        let a = -DASH_PI * 0.5 + toDouble(i) * DASH_PI / 5.0
        let r = i % 2 == 0 ? outerR : innerR
        let x = cx + r * dCos(a)
        let y = cy + r * dSin(a)
        if i == 0 {
            p.moveTo(x, y)
        } else {
            p.lineTo(x, y)
        }
    }
    p.close()
    return p
}

private func gokuDragonBallOrb(_ c: DashCanvas, _ cx: Double, _ cy: Double, _ radius: Double,
                               _ stars: Int, _ lit: Bool, _ accent: DashColor, _ alpha: Double) {
    if lit {
        c.drawRadialGradient(
            cx: cx - radius * 0.22, cy: cy - radius * 0.24, radius: radius * 1.15,
            colors: [
                rgba(255.0, 245.0, 175.0, 0.96 * alpha),
                withAlpha(gokuDragonOrange, 0.94 * alpha),
                rgba(194.0, 65.0, 12.0, 0.92 * alpha)
            ],
            locations: [0.0, 0.52, 1.0]
        )
        c.drawArc(cx: cx, cy: cy, radius: radius, startDeg: 0.0, endDeg: 360.0,
                  color: withAlpha(accent, 0.72 * alpha), lineWidth: dMax(1.0, radius * 0.14), cap: DashLineCap.round)
        c.fillCircle(cx: cx - radius * 0.30, cy: cy - radius * 0.30, radius: radius * 0.18,
                     color: rgba(255.0, 255.0, 240.0, 0.78 * alpha))
        let starR = radius * (stars <= 1 ? 0.44 : 0.23)
        if stars == 1 {
            c.fillPath(path: gokuStarPath(cx, cy, starR, starR * 0.44), color: withAlpha(gokuDragonStarRed, 0.94 * alpha))
        } else {
            let count = iClamp(stars, 1, 4)
            let ring = radius * 0.36
            for i in 0..<count {
                let a = -DASH_PI * 0.5 + toDouble(i) * 2.0 * DASH_PI / toDouble(count)
                c.fillPath(path: gokuStarPath(cx + ring * dCos(a), cy + ring * dSin(a), starR, starR * 0.44),
                           color: withAlpha(gokuDragonStarRed, 0.92 * alpha))
            }
        }
    } else {
        c.fillCircle(cx: cx, cy: cy, radius: radius, color: withAlpha(gokuDragonOrange, 0.12 * alpha))
        c.drawArc(cx: cx, cy: cy, radius: radius, startDeg: 0.0, endDeg: 360.0,
                  color: withAlpha(accent, 0.30 * alpha), lineWidth: dMax(1.0, radius * 0.11), cap: DashLineCap.round)
    }
}

private func gokuStreak(_ p: DashPath, _ x: Double, _ y: Double, _ dx: Double, _ dy: Double, _ half: Double) {
    let k = half / dMax(1.0, gokuDistance(dx, dy))
    let nx = -dy * k
    let ny = dx * k
    p.moveTo(x, y)
    p.lineTo(x + dx * 0.28 + nx, y + dy * 0.28 + ny)
    p.lineTo(x + dx, y + dy)
    p.lineTo(x + dx * 0.40 - nx * 0.56, y + dy * 0.40 - ny * 0.56)
    p.close()
}

private func gokuQuartOut(_ x: Double) -> Double {
    let u = 1.0 - dClamp(x, 0.0, 1.0)
    return 1.0 - u * u * u * u
}

private func gokuPackState(_ active: Int, _ prev: Int, _ transRemainSec: Double, _ holdSec: Double) -> Double {
    let a = iClamp(active, 0, 7)
    let p = iClamp(prev, 0, 7)
    let tMs = iClamp(roundInt(dClamp(transRemainSec, 0.0, 0.999) * 1000.0), 0, 999)
    let hMs = iClamp(roundInt(dClamp(holdSec, 0.0, 9.999) * 1000.0), 0, 9999)
    return toDouble(a) * 100000000.0 + toDouble(p) * 10000000.0 + toDouble(tMs) * 10000.0 + toDouble(hMs) + 1.0
}

private func gokuUnpackState(_ packed: Double, _ kiNorm: Double) -> GokuState {
    let raw = floorInt(dMax(0.0, packed - 1.0))
    let a = iClamp(raw / 100000000, 0, 7)
    let rem1 = raw % 100000000
    let p = iClamp(rem1 / 10000000, 0, 7)
    let rem2 = rem1 % 10000000
    let tMs = iClamp(rem2 / 10000, 0, 999)
    let hMs = iClamp(rem2 % 10000, 0, 9999)
    return GokuState(
        activeIndex: a,
        previousIndex: p,
        transRemainSec: toDouble(tMs) / 1000.0,
        holdSec: toDouble(hMs) / 1000.0,
        kiNorm: kiNorm
    )
}

private func gokuStageIndexForPower(_ norm: Double) -> Int {
    var idx = 0
    for i in 0..<gokuStages.count {
        if norm >= gokuStages[i].threshold {
            idx = i
        }
    }
    return idx
}

private func gokuInstantPowerNorm(_ ctx: DashThemeContext) -> Double {
    let speed = dClamp(ctx.fx.speedFrac, 0.0, 1.0)
    var raw = 0.0
    if ctx.signals.hasPower {
        let out = dClamp(ctx.power.outputFrac, 0.0, 1.0)
        if ctx.s.speedKmh < 1.5 && out < 0.03 {
            raw = 0.0
        } else {
            raw = dClamp(0.82 * out + 0.18 * speed, 0.0, 1.0)
        }
    } else {
        raw = ctx.s.speedKmh < 1.5 ? 0.0 : speed
    }
    if ctx.fx.nitroMix > 0.12 {
        raw = dMax(raw, dLerp(0.86, 1.0, ctx.fx.nitroMix))
    }
    return raw
}

private func gokuAdvanceState(_ ctx: DashThemeContext, _ wasGoku: Bool, _ lastStamp: Double,
                              _ prevPacked: Double, _ prevKi: Double) -> GokuState {
    let rawKi = gokuInstantPowerNorm(ctx)
    let reset = !wasGoku || prevPacked < 1.0 || ctx.fx.didSnap || ctx.now < lastStamp
    if reset {
        let idx = gokuStageIndexForPower(rawKi)
        return GokuState(activeIndex: idx, previousIndex: idx, transRemainSec: 0.0, holdSec: gokuHoldLockSec, kiNorm: rawKi)
    }
    let dt = dClamp(ctx.fx.dt, 0.0, 0.25)
    let regen = ctx.fx.loadRegenFrac > 0.08
    let tau = rawKi >= prevKi ? 0.14 : (regen ? 0.85 : 0.45)
    let ki = dClamp(reactiveExpEase(prevKi, rawKi, dt, tau), 0.0, 1.0)
    let prev = gokuUnpackState(prevPacked, ki)

    var active = prev.activeIndex
    var previous = prev.previousIndex
    var transRem = dMax(0.0, prev.transRemainSec - dt)
    var hold = dMin(9.99, prev.holdSec + dt)

    var target = gokuStageIndexForPower(ki)
    if target < active {
        let keepThreshold = gokuStages[active].threshold - gokuHysteresis
        if ki >= keepThreshold {
            target = active
        }
    }

    let jumpSize = iMax(target - active, active - target)
    let allowSwitch = jumpSize >= 2 || hold >= gokuHoldLockSec
    if target != active && allowSwitch {
        previous = active
        active = target
        transRem = gokuTransitionSec
        hold = 0.0
    }
    return GokuState(activeIndex: active, previousIndex: previous, transRemainSec: transRem, holdSec: hold, kiNorm: ki)
}

private func gokuLayout(_ ctx: DashThemeContext, _ state: GokuState) -> GokuFrame {
    let stage = resolveResponsiveStage(ctx: ctx, policy: UpperLayoutPolicy.expandHeroWhenNoNav)
    let work = stage.workRect
    let m = ctx.metrics
    let nav = ctx.effectiveNav
    let mapMode = !m.isCompactScreen && !nav.simpleMode && nav.status == NavigationStatus.navigating
    let mapMix = mapMode ? stage.navMixEase : 0.0
    let navLeft = stage.navDockedLeft

    // Slim floating top & bottom rails so the center arena feels genuinely wide open
    let topH = mHy(m, 34.0)
    let bottomH = mHy(m, 34.0)
    let topBar = DashRect(x: work.minX, y: work.minY, width: work.width, height: topH)
    let bottomRail = DashRect(x: work.minX, y: work.maxY - bottomH, width: work.width, height: bottomH)

    let bodyTop = topBar.maxY + mHy(m, 4.0)
    let bodyBottom = bottomRail.minY - mHy(m, 4.0)
    let bodyH = dMax(120.0, bodyBottom - bodyTop)

    // Left Hero Zone (0%..30% width): Goku stands tall with guaranteed +25px..+109px breathing gap to the orb
    let leftW = work.width * 0.30
    let leftHero = DashRect(x: work.minX, y: bodyTop, width: leftW, height: bodyH)

    // Right Open Telemetry Zone (76.5%..98% width): guaranteed +37px..+114px breathing gap from orb outer rings
    let rightMinX = work.minX + work.width * 0.765
    let rightMaxX = work.maxX - mWx(m, 18.0)
    let rightHud = DashRect(x: rightMinX, y: bodyTop + mHy(m, 4.0), width: dMax(100.0, rightMaxX - rightMinX), height: bodyH - mHy(m, 8.0))

    // Dead-Center Spirit Bomb / Kamehameha Sphere Speedometer
    let baseOrbX = work.minX + work.width * 0.525
    let navShift = navLeft ? (work.width * 0.075) : (-work.width * 0.065)
    let orbCenterX = dLerp(baseOrbX, baseOrbX + navShift, mapMix)
    let orbCenterY = bodyTop + bodyH * 0.50
    let orbRadius = dMin(bodyH * 0.365, work.width * 0.172) * dLerp(1.0, 0.90, mapMix)

    return GokuFrame(
        ctx: ctx,
        stage: stage,
        screen: DashRect(x: 0.0, y: 0.0, width: ctx.screen.width, height: ctx.screen.height),
        topBar: topBar,
        bottomRail: bottomRail,
        leftHero: leftHero,
        rightHud: rightHud,
        orbCenterX: orbCenterX,
        orbCenterY: orbCenterY,
        orbRadius: orbRadius,
        mapMix: mapMix,
        state: state
    )
}

public func drawGokuTheme(canvas: DashCanvas, powerFX: PowerFXState, reactiveFX: ReactiveThemeState, s: TelemetrySnapshot) {
    let wasGoku = reactiveFX.activeThemeKey == "goku"
    let lastStamp = reactiveFX.lastStamp
    let prevPacked = reactiveFX.ambientPhase
    let prevKi = reactiveFX.warpSurge

    let ctx = beginReactiveThemeFrame(themeKey: "goku", canvas: canvas, state: reactiveFX, powerFX: powerFX, s: s)
    let state = gokuAdvanceState(ctx, wasGoku, lastStamp, prevPacked, prevKi)
    reactiveFX.ambientPhase = gokuPackState(state.activeIndex, state.previousIndex, state.transRemainSec, state.holdSec)
    reactiveFX.warpSurge = state.kiNorm

    let frame = gokuLayout(ctx, state)
    let current = gokuStages[state.activeIndex]
    let previous = gokuStages[state.previousIndex]
    let changing = state.transRemainSec > 0.001 && state.activeIndex != state.previousIndex
    let transP = changing ? dClamp(1.0 - state.transRemainSec / gokuTransitionSec, 0.0, 1.0) : 1.0
    let displayStage = changing && transP < 0.32 ? previous : current

    var shakeX = 0.0
    var shakeY = 0.0
    var zoom = 1.0
    if changing {
        let up = state.activeIndex > state.previousIndex
        let powerAmp = up ? 1.0 : 0.45
        let settle = gokuQuartOut(dClamp((transP - 0.32) / 0.68, 0.0, 1.0))
        zoom = transP < 0.32 ? dLerp(1.0, 1.06, transP / 0.32) : dLerp(1.11, 1.0, settle)
        let shakeDecay = (1.0 - transP) * (1.0 - transP) * powerAmp
        let amp = mPx(ctx.metrics, 8.0) * shakeDecay
        shakeX = amp * dSin(ctx.now * 116.0)
        shakeY = amp * dCos(ctx.now * 132.0)
    } else if displayStage.index >= 3 && state.kiNorm > 0.38 {
        let hum = mPx(ctx.metrics, 1.25) * smoothstep((state.kiNorm - 0.38) / 0.62)
        shakeX = hum * dSin(ctx.now * 54.0)
        shakeY = hum * dCos(ctx.now * 61.0)
    }

    let portrait = gokuPortraitRect(frame, displayStage, zoom)

    // 1. Deep Open Cosmic Backdrop + Subtle Radial Speed-Lines centered on the Spirit Bomb
    canvas.save()
    canvas.translate(dx: shakeX * 0.50, dy: shakeY * 0.50)
    gokuBackdrop(canvas, frame, displayStage)
    canvas.restore()

    // 2. Main Clipped HUD Stage
    canvas.save()
    canvas.clipOutKeepouts()

    // 3. Left-Stage Goku + Seamless Aura + Flowing Kamehameha / Genki Bridge into Center Orb
    canvas.save()
    canvas.translate(dx: shakeX, dy: shakeY)
    gokuGroundVortex(canvas, frame, displayStage, portrait)
    gokuAuraBack(canvas, frame, displayStage, portrait)
    gokuPortrait(canvas, frame, displayStage, portrait)
    gokuAuraFront(canvas, frame, displayStage, portrait)
    gokuKamehamehaStream(canvas, frame, displayStage, portrait)
    canvas.restore()

    // 4. Dead-Center Boiling-Plasma Genkidama / Kamehameha Sphere Speedometer
    canvas.save()
    canvas.translate(dx: shakeX * 0.40, dy: shakeY * 0.40)
    gokuSpiritBombSpeedometer(canvas, frame, displayStage)
    canvas.restore()

    // 5. Navigation Map Overlay (when active)
    let dock = frame.stage.navSlot.rect
    if frame.mapMix > 0.015 {
        let visible = DashRect(x: dock.x, y: dock.y, width: dock.width, height: dock.height * frame.mapMix)
        let slot = SlotPlacement(rect: visible, alpha: frame.mapMix, scale: frame.stage.navSlot.scale)
        let pal = DashThemePalette(
            isDark: true, bgPrimary: gokuNight, surfaceFill: displayStage.bgGlow, surfaceStroke: displayStage.primary,
            trackFill: displayStage.bgGlow, textPrimary: displayStage.coreWhite, textSecondary: displayStage.secondary,
            textMuted: displayStage.primary, accentPrimary: displayStage.primary, accentSecondary: displayStage.secondary,
            accentWarn: gokuAmber, accentDanger: gokuRed, accentRegen: gokuSenzuGreen
        )
        drawNavViewportWidget(canvas: canvas, slot: slot, slideOffsetX: frame.stage.navSlideOffsetX,
                              ctx: frame.ctx, pal: pal, frameStyle: NavFrameStyle.seamlessVignette)
    }

    // 6. Right Open Telemetry (Restrained Mini Dragon Radar + 7-Dragon-Ball Battery Reserve)
    var rightBox = frame.rightHud
    if frame.mapMix > 0.02 && !frame.stage.navDockedLeft {
        let top = dLerp(frame.rightHud.minY, dock.maxY + mHy(ctx.metrics, 6.0), frame.mapMix)
        rightBox = DashRect(x: frame.rightHud.x, y: top, width: frame.rightHud.width, height: dMax(84.0, frame.bottomRail.minY - top - mHy(ctx.metrics, 6.0)))
    }
    gokuRightOpenHud(canvas, frame, displayStage, rightBox)

    // 7. Slim Frameless Top Header + Bottom 8-Form Evolution Track
    gokuTopHeader(canvas, frame, displayStage)
    gokuBottomEvolutionRail(canvas, frame, displayStage)

    // 8. Transformation Burst Flash
    if changing {
        gokuTransitionFlash(canvas, frame, previous, current, portrait, transP)
    }
    canvas.restore()
}

private func gokuPortraitRect(_ f: GokuFrame, _ g: GokuStagePalette, _ zoom: Double) -> DashRect {
    let m = f.ctx.metrics
    let lane = f.leftHero
    let t = f.ctx.now

    let floatAmp = g.isNimbus ? mHy(m, 12.0) : mHy(m, 4.0 + 0.75 * toDouble(g.index))
    let floatFreq = g.isNimbus ? 2.1 : (2.6 + 0.45 * toDouble(g.index))
    let bob = floatAmp * dSin(t * floatFreq)
    let driftX = g.isNimbus ? mWx(m, 7.0) * dCos(t * 1.35) : mWx(m, 1.8) * dSin(t * 3.1)

    let bottom = dMin(f.bottomRail.minY - mHy(m, 2.0), lane.maxY)
    let availH = dMax(80.0, bottom - lane.minY)
    let maxHByWidth = (lane.width * 1.02) / gokuSpriteAspect
    let height = dMax(0.0, dMin(availH * g.portraitScale * zoom, maxHByWidth))
    let width = height * gokuSpriteAspect
    let centerX = lane.minX + lane.width * 0.48
    let x = dClamp(centerX + driftX - width * 0.5, lane.minX - mWx(m, 6.0), lane.maxX - width)
    let y = bottom + (g.isNimbus ? bob - mHy(m, 12.0) : bob * 0.36) - height
    return DashRect(x: x, y: y, width: width, height: height)
}

// ============================================================================
// 1. OPEN COSMIC DRAGON BALL BACKDROP
// ============================================================================
private func gokuBackdrop(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let m = f.ctx.metrics
    let t = f.ctx.now
    let w = f.screen.width
    let h = f.screen.height
    let ox = f.orbCenterX
    let oy = f.orbCenterY
    let energy = 0.45 + 0.55 * f.state.kiNorm + 0.30 * f.ctx.fx.nitroMix

    c.fillLinearGradient(
        rect: f.screen, x1: 0.0, y1: 0.0, x2: w, y2: h,
        colors: [
            rgba(3.0, 5.0, 12.0),
            rgba(4.0, 7.0, 16.0),
            rgba(3.0, 5.0, 12.0)
        ],
        locations: [0.0, 0.50, 1.0]
    )

    // Wide celestial energy glow centered behind the Spirit Bomb Speedometer
    let glowR = mPx(m, 390.0 + 42.0 * dSin(t * 3.0))
    c.drawRadialGradient(
        cx: ox, cy: oy, radius: glowR,
        colors: [
            withAlpha(g.bgGlow, 0.68 * dMin(1.0, energy)),
            withAlpha(g.primary, 0.16 * dMin(1.0, energy)),
            withAlpha(gokuNight, 0.0)
        ],
        locations: [0.0, 0.48, 1.0]
    )

    // Soft ambient aura glow behind Left Goku (helps dark sprite edges dissolve naturally)
    c.drawRadialGradient(
        cx: f.leftHero.midX, cy: f.leftHero.midY + mHy(m, 14.0), radius: mPx(m, 230.0),
        colors: [
            withAlpha(g.primary, 0.22 * dMin(1.0, energy)),
            withAlpha(g.bgGlow, 0.12 * dMin(1.0, energy)),
            withAlpha(gokuNight, 0.0)
        ],
        locations: [0.0, 0.52, 1.0]
    )

    // Subtle manga radial action speed-lines converging on the Center Spirit Bomb
    let maxR = gokuDistance(w, h) * 0.65
    let speedLines = DashPath()
    let lineCount = 30
    let spin = t * (0.12 + 0.32 * f.ctx.fx.speedFrac)
    for i in 0..<lineCount {
        let a = toDouble(i) * 2.0 * DASH_PI / toDouble(lineCount) + 0.018 * dSin(t * 8.0 + toDouble(i))
        let pulse = dRem(t * (1.05 + 0.75 * f.state.kiNorm) + hashUnit(i, 17), 1.0)
        let inner = maxR * (0.40 + 0.18 * hashUnit(i, 29) - 0.06 * pulse)
        let len = maxR * (0.22 + 0.16 * hashUnit(i, 41))
        let halfW = mPx(m, 0.8 + 1.4 * hashUnit(i, 13)) * (0.52 + 0.52 * energy)
        let sx = ox + (inner + len) * dCos(a + spin * 0.02)
        let sy = oy + (inner + len) * dSin(a + spin * 0.02)
        gokuStreak(speedLines, sx, sy, -len * dCos(a), -len * dSin(a), halfW)
    }
    c.fillPath(path: speedLines, color: withAlpha(g.primary, 0.04 + 0.06 * dMin(1.0, energy)))
}

// ============================================================================
// 2. FLOWING KAMEHAMEHA / GENKI ENERGY BRIDGE (Goku Aura Edge -> Center Sphere)
// ============================================================================
private func gokuKamehamehaStream(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ portrait: DashRect) {
    guard portrait.height > 0.0 else { return }
    let m = f.ctx.metrics
    let t = f.ctx.now
    let ki = dClamp(f.state.kiNorm, 0.0, 1.0)
    let regen = f.ctx.fx.loadRegenFrac > f.ctx.fx.loadOutFrac
    let beamPrimary = regen ? gokuSenzuGreen : (g.index <= 1 ? gokuGenkiCyan : g.primary)
    let beamSecondary = regen ? rgba(167.0, 243.0, 208.0) : g.secondary

    // Starts cleanly at Goku's right aura edge -> enters left rim of the Center Spirit Bomb
    let sx = portrait.maxX - portrait.width * 0.14
    let sy = portrait.minY + portrait.height * 0.50
    let ex = f.orbCenterX - f.orbRadius * 0.96
    let ey = f.orbCenterY
    guard ex > sx + mWx(m, 12.0) else { return }

    let dx = ex - sx
    let dy = ey - sy
    let power = dClamp(0.28 + 0.72 * ki + 0.35 * f.ctx.fx.nitroMix, 0.24, 1.30)

    // At medium/high power, volumetric Kamehameha plasma torrent widens into the sphere
    let beamMix = smoothstep((ki - 0.14) / 0.50)
    if beamMix > 0.03 {
        let halfH = mHy(m, 10.0 + 18.0 * ki) * (0.92 + 0.08 * dSin(t * 24.0))
        let outer = DashPath()
        outer.moveTo(sx, sy - halfH * 0.30)
        outer.quadTo(sx + dx * 0.50, sy + dy * 0.50 - halfH * 0.85, ex, ey - halfH * 1.35)
        outer.lineTo(ex, ey + halfH * 1.35)
        outer.quadTo(sx + dx * 0.50, sy + dy * 0.50 + halfH * 0.85, sx, sy + halfH * 0.30)
        outer.close()
        c.fillPath(path: outer, color: withAlpha(beamPrimary, 0.22 * beamMix * dMin(1.0, power)))

        let core = DashPath()
        let ch = halfH * 0.30
        core.moveTo(sx, sy - ch * 0.45)
        core.lineTo(ex, ey - ch)
        core.lineTo(ex, ey + ch)
        core.lineTo(sx, sy + ch * 0.45)
        core.close()
        c.fillPath(path: core, color: withAlpha(g.coreWhite, 0.52 * beamMix * dMin(1.0, power)))
    }

    // Two graceful oscillating plasma Ki ribbons arcing from Goku into the Spirit Bomb (visible at all speeds!)
    for i in 0..<2 {
        let sign = i == 0 ? -1.0 : 1.0
        let amp = mHy(m, 14.0 + 10.0 * ki) * dSin(t * (3.6 + 2.2 * ki) + toDouble(i) * 1.9)
        let ribbon = DashPath()
        ribbon.moveTo(sx, sy + sign * mHy(m, 8.0))
        ribbon.quadTo(sx + dx * 0.48, sy + dy * 0.48 + sign * mHy(m, 18.0) + amp, ex, ey + sign * mHy(m, 12.0))
        c.strokePath(path: ribbon, color: withAlpha(beamSecondary, (0.28 + 0.38 * ki) * dMin(1.0, power)),
                     lineWidth: mLine(m, 2.0 + 1.8 * ki), cap: DashLineCap.round)
    }

    // Surging elliptical shockwave rings pulsing along the energy bridge
    let ringCount = 3
    for i in 0..<ringCount {
        let u = dRem(t * (1.15 + 1.35 * ki) + toDouble(i) / toDouble(ringCount), 1.0)
        let rx = dLerp(sx, ex, u)
        let ry = dLerp(sy, ey, u)
        let ringR = mHy(m, 10.0 + 16.0 * ki) * (0.50 + 0.75 * u)
        let alpha = dSin(u * DASH_PI) * (0.26 + 0.48 * ki) * dMin(1.0, power)
        c.save()
        c.translate(dx: rx, dy: ry)
        c.scale(sx: 0.30, sy: 1.0)
        c.drawArc(cx: 0.0, cy: 0.0, radius: ringR, startDeg: 0.0, endDeg: 360.0,
                  color: withAlpha(g.coreWhite, alpha), lineWidth: mLine(m, 2.6), cap: DashLineCap.round)
        c.restore()
    }

    // Streaming energy motes flying from Goku into the Spirit Bomb
    for i in 0..<10 {
        let u = dRem(t * (0.95 + 1.55 * ki + 0.35 * hashUnit(i, 19)) + hashUnit(i, 43), 1.0)
        let px = dLerp(sx, ex + f.orbRadius * 0.08, u)
        let spread = (hashUnit(i, 29) - 0.5) * mHy(m, 26.0 + 18.0 * ki) * (0.4 + 0.6 * u)
        let py = dLerp(sy, ey, u) + spread + mHy(m, 4.0) * dSin(u * 3.0 * DASH_PI + toDouble(i))
        let r = mPx(m, 1.6 + 2.2 * hashUnit(i, 11))
        let a = dSin(u * DASH_PI) * 0.85
        let col = i % 2 == 0 ? g.coreWhite : beamSecondary
        c.fillCircle(cx: px, cy: py, radius: r, color: withAlpha(col, a))
    }
}

// ============================================================================
// 3. DEAD-CENTER BOILING-PLASMA GENKIDAMA / KAMEHAMEHA SPHERE SPEEDOMETER
// ============================================================================
private func gokuBoilingCoronaPath(_ cx: Double, _ cy: Double, _ baseR: Double, _ amp: Double,
                                   _ lobes: Int, _ phase: Double) -> DashPath {
    let p = DashPath()
    let steps = lobes * 2
    let firstR = baseR + amp * dSin(phase)
    p.moveTo(cx + firstR, cy)
    for i in 1...steps {
        let aMid = (toDouble(i) - 0.5) * 2.0 * DASH_PI / toDouble(steps)
        let aEnd = toDouble(i) * 2.0 * DASH_PI / toDouble(steps)
        let rMid = baseR + amp * dSin(aMid * toDouble(lobes) + phase) * 1.18
        let rEnd = baseR + amp * dSin(aEnd * toDouble(lobes) + phase)
        p.quadTo(cx + rMid * dCos(aMid), cy + rMid * dSin(aMid), cx + rEnd * dCos(aEnd), cy + rEnd * dSin(aEnd))
    }
    p.close()
    return p
}

private func gokuSpiritBombSpeedometer(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let m = f.ctx.metrics
    let t = f.ctx.now
    let fx = f.ctx.fx
    let cx = f.orbCenterX
    let cy = f.orbCenterY
    let r = f.orbRadius

    let regen = fx.loadRegenFrac > fx.loadOutFrac
    let ki = dClamp(f.state.kiNorm, 0.0, 1.0)
    let speedFrac = dClamp(fx.speedFrac, 0.0, 1.0)
    let orbPrimary = regen ? gokuSenzuGreen : (g.index <= 1 ? gokuGenkiCyan : g.primary)
    let orbSecondary = regen ? rgba(167.0, 243.0, 208.0) : g.secondary
    let energy = dClamp(0.46 + 0.54 * ki + 0.35 * fx.nitroMix, 0.38, 1.35)
    let pulse = 1.0 + 0.016 * dSin(t * (4.0 + 2.4 * ki))

    // A. Inward-spiraling Genki (元气) light particles gathered from the cosmos into the sphere
    for i in 0..<18 {
        let p = dRem(t * (0.34 + 0.30 * ki + 0.14 * hashUnit(i, 17)) + hashUnit(i, 67), 1.0)
        let inv = 1.0 - p
        let dist = r * (1.02 + 0.88 * inv * inv)
        let angle = hashUnit(i, 31) * 2.0 * DASH_PI + p * 1.10 * (i % 2 == 0 ? 1.0 : -1.0)
        let gx = cx + dist * dCos(angle)
        let gy = cy + dist * dSin(angle)
        let alpha = dSin(p * DASH_PI) * (0.55 + 0.45 * dMin(1.0, energy))
        let rad = mPx(m, 1.7 + 2.5 * hashUnit(i, 23))
        let col = i % 3 == 0 ? g.coreWhite : orbSecondary
        c.drawRadialGlow(cx: gx, cy: gy, radius: rad * 3.2,
                         innerColor: withAlpha(col, 0.62 * alpha), outerColor: withAlpha(orbPrimary, 0.0))
        c.fillCircle(cx: gx, cy: gy, radius: rad, color: withAlpha(g.coreWhite, 0.90 * alpha))
    }

    // B. Outer Plasma Corona Glow + 2 Organic Boiling Plasma Aura Waves (genuine anime Spirit Bomb feel!)
    c.drawRadialGradient(
        cx: cx, cy: cy, radius: r * 1.44 * pulse,
        colors: [
            withAlpha(orbPrimary, 0.40 * dMin(1.0, energy)),
            withAlpha(orbPrimary, 0.14 * dMin(1.0, energy)),
            withAlpha(orbPrimary, 0.0)
        ],
        locations: [0.0, 0.56, 1.0]
    )

    let waveAmp = r * (0.045 + 0.035 * ki)
    let waveOuter = gokuBoilingCoronaPath(cx, cy, r * 1.05 * pulse, waveAmp, 10, t * (2.6 + 3.0 * ki))
    c.fillPath(path: waveOuter, color: withAlpha(orbPrimary, 0.22 * dMin(1.0, energy)))
    let waveInner = gokuBoilingCoronaPath(cx, cy, r * 1.01 * pulse, waveAmp * 0.72, 12, -t * (3.4 + 3.5 * ki))
    c.strokePath(path: waveInner, color: withAlpha(orbSecondary, 0.42 * dMin(1.0, energy)), lineWidth: mLine(m, 2.2))

    // C. Counter-rotating Outer Orbital Containment Arcs (capped at 1.14R so zero overlap!)
    let spin1 = dRem(t * (26.0 + 90.0 * speedFrac), 360.0)
    let spin2 = dRem(-t * (18.0 + 58.0 * speedFrac), 360.0)
    for i in 0..<3 {
        let a1 = spin1 + toDouble(i) * 120.0
        c.drawArc(cx: cx, cy: cy, radius: r * 1.11, startDeg: a1, endDeg: a1 + 42.0,
                  color: withAlpha(orbSecondary, 0.34 + 0.26 * ki), lineWidth: mLine(m, 1.8), cap: DashLineCap.round)
    }
    for i in 0..<2 {
        let a2 = spin2 + toDouble(i) * 180.0
        c.drawArc(cx: cx, cy: cy, radius: r * 1.14, startDeg: a2, endDeg: a2 + 26.0,
                  color: withAlpha(g.coreWhite, 0.24 + 0.22 * ki), lineWidth: mLine(m, 1.3), cap: DashLineCap.round)
    }

    // D. 3D Luminous Translucent Energy Sphere Body (dark center for 10:1 digit contrast + blazing Fresnel rim)
    c.drawRadialGradient(
        cx: cx, cy: cy, radius: r * 0.96 * pulse,
        colors: [
            rgba(5.0, 12.0, 24.0, 0.88),
            mixColor(rgba(5.0, 12.0, 24.0, 0.80), g.bgGlow, 0.56),
            withAlpha(orbPrimary, 0.56 * dMin(1.0, energy)),
            withAlpha(orbSecondary, 0.90 * dMin(1.0, energy))
        ],
        locations: [0.0, 0.58, 0.86, 1.0]
    )

    // Upper-left 3D spherical specular highlight crescent
    c.drawRadialGradient(
        cx: cx - r * 0.30, cy: cy - r * 0.32, radius: r * 0.54,
        colors: [
            withAlpha(g.coreWhite, 0.22 + 0.10 * ki),
            withAlpha(orbSecondary, 0.08),
            withAlpha(orbPrimary, 0.0)
        ],
        locations: [0.0, 0.50, 1.0]
    )

    // Swirling internal plasma currents inside the sphere
    let innerSpin = dRem(t * (40.0 + 105.0 * ki), 360.0)
    c.drawArc(cx: cx, cy: cy, radius: r * 0.85, startDeg: innerSpin, endDeg: innerSpin + 78.0,
              color: withAlpha(g.coreWhite, 0.28 + 0.22 * ki), lineWidth: mLine(m, 2.0), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: r * 0.77, startDeg: innerSpin + 165.0, endDeg: innerSpin + 235.0,
              color: withAlpha(orbSecondary, 0.24 + 0.20 * ki), lineWidth: mLine(m, 1.6), cap: DashLineCap.round)

    // Crackling plasma electric arcs hugging the sphere surface at high Ki / SSJ2+
    if ki > 0.22 || g.hasLightning {
        for i in 0..<4 {
            let phase = dRem(t * 4.2 + toDouble(i) * 0.37, 1.0)
            let flash = smoothstep(phase / 0.14) * (1.0 - smoothstep((phase - 0.18) / 0.32))
            if flash > 0.05 {
                let baseA = hashUnit(i, 53) * 2.0 * DASH_PI + t * 1.4
                let arcBolt = DashPath()
                arcBolt.moveTo(cx + r * 0.91 * dCos(baseA), cy + r * 0.91 * dSin(baseA))
                for seg in 1...4 {
                    let a = baseA + toDouble(seg) * 0.17
                    let rr = r * (0.90 + (seg % 2 == 0 ? 0.10 : -0.05))
                    arcBolt.lineTo(cx + rr * dCos(a), cy + rr * dSin(a))
                }
                c.strokePath(path: arcBolt, color: withAlpha(g.coreWhite, 0.86 * flash), lineWidth: mLine(m, 1.8), join: DashLineJoin.bevel)
            }
        }
    }

    // E. 270° Circular Speed & Ki Power Arc wrapped around the Spirit Bomb (135° -> 405°)
    let gaugeR = r * 1.02
    let startDeg = 135.0
    let totalSpan = 270.0
    c.drawArc(cx: cx, cy: cy, radius: gaugeR, startDeg: startDeg, endDeg: startDeg + totalSpan,
              color: withAlpha(orbPrimary, 0.18), lineWidth: mLine(m, 9.0), cap: DashLineCap.round)

    for i in 0...12 {
        let frac = toDouble(i) / 12.0
        let a = (startDeg + totalSpan * frac) * DASH_PI / 180.0
        let major = i % 3 == 0
        let innerR = gaugeR - mPx(m, major ? 11.0 : 6.5)
        let outerR = gaugeR - mPx(m, 2.0)
        let lit = frac <= dMax(speedFrac, ki * 0.85) + 0.02
        let col = lit ? withAlpha(g.coreWhite, major ? 0.82 : 0.45) : withAlpha(orbPrimary, major ? 0.34 : 0.18)
        c.drawLine(x1: cx + innerR * dCos(a), y1: cy + innerR * dSin(a),
                   x2: cx + outerR * dCos(a), y2: cy + outerR * dSin(a),
                   color: col, width: mLine(m, major ? 1.8 : 1.1))
    }

    let gaugeFill = dClamp(dMax(speedFrac, ki * 0.65), 0.02, 1.0)
    let endDeg = startDeg + totalSpan * gaugeFill
    c.drawArc(cx: cx, cy: cy, radius: gaugeR, startDeg: startDeg, endDeg: endDeg,
              color: withAlpha(orbPrimary, 0.36), lineWidth: mLine(m, 16.0), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: gaugeR, startDeg: startDeg, endDeg: endDeg,
              color: orbPrimary, lineWidth: mLine(m, 7.6), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: gaugeR, startDeg: startDeg, endDeg: endDeg,
              color: withAlpha(g.coreWhite, 0.90), lineWidth: mLine(m, 2.4), cap: DashLineCap.round)

    let tipA = endDeg * DASH_PI / 180.0
    let tipX = cx + gaugeR * dCos(tipA)
    let tipY = cy + gaugeR * dSin(tipA)
    c.drawRadialGlow(cx: tipX, cy: tipY, radius: mPx(m, 16.0),
                     innerColor: withAlpha(g.coreWhite, 0.96), outerColor: withAlpha(orbPrimary, 0.0))
    c.fillCircle(cx: tipX, cy: tipY, radius: mPx(m, 3.8), color: g.coreWhite)

    // F. Subtle Bottom Opening Battery Micro-Arc (54° -> 126°)
    var batFrac = 0.75
    if let pct = f.ctx.battery.percent {
        batFrac = dClamp(toDouble(pct) / 100.0, 0.0, 1.0)
    }
    let batColor = batFrac <= 0.20 ? gokuRed : (batFrac <= 0.35 ? gokuAmber : orbSecondary)
    c.drawArc(cx: cx, cy: cy, radius: gaugeR, startDeg: 54.0, endDeg: 126.0,
              color: withAlpha(orbSecondary, 0.16), lineWidth: mLine(m, 4.6), cap: DashLineCap.round)
    if batFrac > 0.01 {
        let span = 72.0 * batFrac
        c.drawArc(cx: cx, cy: cy, radius: gaugeR, startDeg: 126.0 - span, endDeg: 126.0,
                  color: batColor, lineWidth: mLine(m, 4.2), cap: DashLineCap.round)
    }

    // G. Crisp Speed & Battle Power Readout Inside the Sphere
    let bp = dLerp(g.bpBase, g.bpPeak, dClamp(0.25 + 0.75 * ki, 0.0, 1.0))
    let bpText = bp >= 1000000.0 ? "战力 \(fmt1(bp / 10000.0))万" : "战力 \(fmt0(bp))"
    gokuLabel(c, bpText, cx, cy - r * 0.56, dMin(mSp(m, 14.0), r * 0.115), orbSecondary, DashTextAlign.center)

    let speed = fmt0(dMax(0.0, f.ctx.s.speedKmh))
    let digitCount = toDouble(iMax(1, strLen(speed)))
    let maxPtByWidth = (r * 1.54) / (0.64 * digitCount)
    let speedPt = dMin(dMin(mSp(m, digitCount >= 3.0 ? 96.0 : 112.0), r * 0.84), maxPtByWidth)

    c.save()
    c.translate(dx: cx, dy: cy - r * 0.03)
    if g.index >= 4 {
        let shift = mPx(m, 2.8)
        c.drawText(text: speed, x: -shift, y: 0.0, size: speedPt, weight: DashFontWeight.heavy,
                   color: withAlpha(g.danger, 0.48), align: DashTextAlign.center, monoDigits: true)
        c.drawText(text: speed, x: shift, y: 0.0, size: speedPt, weight: DashFontWeight.heavy,
                   color: withAlpha(orbSecondary, 0.48), align: DashTextAlign.center, monoDigits: true)
    }
    c.drawText(text: speed, x: 0.0, y: 0.0, size: speedPt, weight: DashFontWeight.heavy,
               color: g.coreWhite, align: DashTextAlign.center, monoDigits: true,
               glowColor: withAlpha(orbPrimary, 0.90))
    c.restore()

    let mix = fx.powerMix
    let watts = f.ctx.s.vehiclePowerWatts ?? fx.lastValidPowerWatts
    let powerVal = mix >= 0.5 ? "\(fmt0(watts))W" : "\(fmtSigned2(f.ctx.s.longitudinalG))G"
    gokuLabel(c, "km/h", cx, cy + r * 0.44, dMin(mSp(m, 15.0), r * 0.125), withAlpha(g.coreWhite, 0.78), DashTextAlign.center)

    let powerLabel = regen ? "REC · \(powerVal)" : powerVal
    gokuLabel(c, powerLabel, cx, cy + r * 0.66, dMin(mSp(m, 17.5), r * 0.145),
              withAlpha(orbPrimary, dMax(0.45, dAbs(2.0 * mix - 1.0))), DashTextAlign.center)
}

// ============================================================================
// 4. LEFT-STAGE LIVE GOKU CHARACTER FX
// ============================================================================
private func gokuGroundVortex(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let t = f.ctx.now
    let m = f.ctx.metrics
    let energy = dClamp(0.45 + 0.55 * f.state.kiNorm + 0.35 * f.ctx.fx.nitroMix, 0.0, 1.35)
    let cx = rect.midX
    let baseY = dMin(f.bottomRail.minY - mHy(m, 3.0), rect.maxY - mHy(m, 2.0))

    c.save()
    c.translate(dx: cx, dy: baseY)
    c.scale(sx: 1.0, sy: 0.25)
    let poolR = rect.width * (0.68 + 0.08 * dSin(t * 7.2))
    c.drawRadialGradient(
        cx: 0.0, cy: 0.0, radius: poolR,
        colors: [
            withAlpha(g.coreWhite, 0.44 * g.auraIntensity * dMin(1.0, energy)),
            withAlpha(g.primary, 0.40 * g.auraIntensity * dMin(1.0, energy)),
            withAlpha(g.primary, 0.0)
        ],
        locations: [0.0, 0.48, 1.0]
    )
    if !g.isNimbus {
        for i in 0..<3 {
            let p = dRem(t * (0.95 + 0.25 * toDouble(g.index)) + toDouble(i) / 3.0, 1.0)
            let ringR = rect.width * (0.20 + 0.66 * gokuQuartOut(p))
            let a = (1.0 - p) * 0.72 * g.auraIntensity * dMin(1.0, energy)
            c.drawArc(cx: 0.0, cy: 0.0, radius: ringR, startDeg: 0.0, endDeg: 360.0,
                      color: withAlpha(g.secondary, a), lineWidth: mLine(m, 4.2 * (1.0 - p * 0.6)), cap: DashLineCap.round)
        }
    }
    c.restore()
}

private func gokuAuraBack(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let t = f.ctx.now
    let m = f.ctx.metrics
    let nitro = f.ctx.fx.nitroMix
    let intensity = dClamp((0.52 + 0.55 * f.state.kiNorm + 0.45 * nitro) * g.auraIntensity, 0.25, 1.45)
    let cx = rect.midX
    let cy = rect.maxY - rect.height * 0.48

    if g.isNimbus {
        let wind = DashPath()
        for i in 0..<8 {
            let p = dRem(t * (0.78 + 0.45 * f.ctx.fx.speedFrac) + hashUnit(i, 19), 1.0)
            let wx = rect.maxX - p * rect.width * 1.45
            let wy = rect.minY + rect.height * (0.18 + 0.68 * hashUnit(i, 37))
            let len = rect.width * (0.16 + 0.14 * hashUnit(i, 11))
            gokuStreak(wind, wx, wy, -len, mHy(m, 2.2) * dSin(t * 3.0 + toDouble(i)), mPx(m, 2.2))
        }
        c.fillPath(path: wind, color: rgba(254.0, 240.0, 138.0, 0.46))
        c.drawRadialGlow(
            cx: cx, cy: rect.maxY - rect.height * 0.22, radius: rect.width * 0.64,
            innerColor: rgba(250.0, 204.0, 21.0, 0.46),
            outerColor: rgba(250.0, 204.0, 21.0, 0.0)
        )
        return
    }

    let flicker = 0.86 + 0.14 * dSin(t * 22.0) * dCos(t * 13.0)
    c.drawRadialGradient(
        cx: cx, cy: cy, radius: rect.height * (0.62 + 0.06 * dSin(t * 8.5)),
        colors: [
            withAlpha(g.coreWhite, 0.28 * dMin(1.0, intensity) * flicker),
            withAlpha(g.primary, 0.44 * dMin(1.0, intensity) * flicker),
            withAlpha(g.primary, 0.0)
        ],
        locations: [0.0, 0.48, 1.0]
    )

    // Tall animated anime flames extending slightly above sprite top to dissolve any top crop seamlessly
    let tongues = 9
    for layer in 0..<2 {
        let isInner = layer == 1
        let flame = DashPath()
        let baseW = rect.width * (isInner ? 0.44 : 0.60) * (0.94 + 0.08 * flicker)
        let maxH = rect.height * (isInner ? 1.02 : 1.14) * (0.90 + 0.14 * dMin(1.1, intensity))
        flame.moveTo(cx - baseW, rect.maxY)
        for i in 0...tongues {
            let u = toDouble(i) / toDouble(tongues)
            let xOff = (u - 0.5) * 2.0 * baseW
            let arch = dSin(u * DASH_PI)
            let waveSpeed = isInner ? 13.5 : 9.8
            let wave = 0.5 + 0.5 * dSin(t * waveSpeed + toDouble(i) * 1.45 + (isInner ? 1.1 : 0.0))
            let peakH = maxH * (0.36 + 0.64 * arch) * (0.80 + 0.22 * wave)
            let tipX = cx + xOff * (0.84 + 0.14 * dSin(t * 6.5 + toDouble(i)))
            let tipY = rect.maxY - peakH
            let ctrlX = cx + xOff * 1.06
            let ctrlY = rect.maxY - peakH * 0.56
            flame.quadTo(ctrlX, ctrlY, tipX, tipY)
        }
        flame.lineTo(cx + baseW, rect.maxY)
        flame.close()
        let col = isInner
            ? withAlpha(g.secondary, 0.36 * dMin(1.0, intensity) * flicker)
            : withAlpha(g.primary, 0.32 * dMin(1.0, intensity) * flicker)
        c.fillPath(path: flame, color: col)
    }

    let streaks = DashPath()
    for i in 0..<14 {
        let rate = 0.85 + 0.18 * toDouble(g.index)
        let phase = dRem(t * rate + hashUnit(i, 31), 1.0)
        let spread = (hashUnit(i, 17) - 0.5) * rect.width * 0.96
        let y = rect.maxY - phase * rect.height * 1.10
        let len = rect.height * (0.14 + 0.15 * hashUnit(i, 43)) * dSin(phase * DASH_PI) * dMin(1.2, intensity)
        let sway = rect.width * 0.05 * dSin(t * 7.5 + toDouble(i))
        gokuStreak(streaks, cx + spread, y, sway, -len, mPx(m, 3.6 + 2.6 * hashUnit(i, 11)))
    }
    c.fillPath(path: streaks, color: withAlpha(g.secondary, 0.48 * dMin(1.0, intensity)))
}

private func gokuPortrait(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let m = f.ctx.metrics
    let t = f.ctx.now
    let nitro = f.ctx.fx.nitroMix
    let energy = dClamp(0.42 + 0.58 * f.state.kiNorm + 0.40 * nitro, 0.0, 1.35)

    c.save()
    c.clipRect(rect: DashRect(x: f.stage.workRect.x, y: f.topBar.maxY, width: f.stage.workRect.width, height: f.bottomRail.minY - f.topBar.maxY))

    let breathFreq = 2.5 + 0.55 * toDouble(g.index)
    let breathAmp = g.isNimbus ? 0.012 : (0.019 + 0.004 * toDouble(g.index))
    let breath = 1.0 + breathAmp * dSin(t * breathFreq)
    let swayDeg = g.isNimbus
        ? 4.4 * dSin(t * 1.65)
        : (1.0 + 0.25 * toDouble(g.index)) * dSin(t * (1.8 + 0.3 * toDouble(g.index)))

    if !g.isNimbus {
        let haloPulse = 1.036 + 0.024 * dSin(t * (9.2 + 1.5 * toDouble(g.index)))
        let haloAlpha = dClamp((0.20 + 0.22 * energy + 0.12 * dSin(t * 16.0)) * g.auraIntensity, 0.14, 0.52)
        c.drawImage(
            name: g.assetName,
            cx: rect.midX,
            cy: rect.maxY,
            width: rect.width * haloPulse,
            height: rect.height * haloPulse,
            anchorX: 0.5,
            anchorY: 1.0,
            rotationDeg: swayDeg,
            scaleY: breath,
            alpha: haloAlpha,
            additive: true
        )
    }

    c.setShadow(blur: rect.height * (0.026 + 0.020 * energy), color: withAlpha(g.primary, 0.72 + 0.24 * dMin(1.0, energy)))
    c.drawImage(
        name: g.assetName,
        cx: rect.midX,
        cy: rect.maxY,
        width: rect.width,
        height: rect.height,
        anchorX: 0.5,
        anchorY: 1.0,
        rotationDeg: swayDeg,
        scaleY: breath,
        alpha: 1.0,
        additive: false
    )
    c.clearShadow()

    let highlightAlpha = g.isNimbus ? 0.0 : dClamp(0.06 + 0.12 * f.state.kiNorm + 0.26 * nitro + 0.05 * dSin(t * 14.0), 0.0, 0.40)
    if highlightAlpha > 0.03 {
        c.drawImage(
            name: g.assetName,
            cx: rect.midX,
            cy: rect.maxY,
            width: rect.width,
            height: rect.height,
            anchorX: 0.5,
            anchorY: 1.0,
            rotationDeg: swayDeg,
            scaleY: breath,
            alpha: highlightAlpha,
            additive: true
        )
    }

    // Soft bottom blend into ground vortex
    let fadeH = mHy(m, 16.0)
    let fade = DashRect(x: f.stage.workRect.x, y: f.bottomRail.minY - fadeH, width: f.leftHero.width + mWx(m, 20.0), height: fadeH)
    c.fillLinearGradient(rect: fade, x1: 0.0, y1: fade.minY, x2: 0.0, y2: fade.maxY,
                         colors: [withAlpha(gokuNight, 0.0), withAlpha(gokuNight, 0.84)])
    c.restore()
}

private func gokuAuraFront(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let m = f.ctx.metrics
    let t = f.ctx.now
    let energy = dClamp(0.55 + 0.45 * f.state.kiNorm + 0.35 * f.ctx.fx.nitroMix, 0.0, 1.35)

    if !g.isNimbus {
        let sparkCount = g.index >= 4 ? 14 : 9
        for i in 0..<sparkCount {
            let rise = dRem(t * (0.58 + 0.14 * toDouble(g.index)) + hashUnit(i, 71), 1.0)
            let sx = rect.midX + (hashUnit(i, 23) - 0.5) * rect.width * 1.00 + mPx(m, 9.0) * dSin(rise * 3.0 * DASH_PI + toDouble(i))
            let sy = rect.maxY - rise * rect.height * 0.98
            let a = dSin(rise * DASH_PI) * 0.84 * dMin(1.0, energy)
            let r = mPx(m, 1.7 + 2.3 * hashUnit(i, 37))
            let col = i % 3 == 0 ? g.coreWhite : g.secondary
            c.fillCircle(cx: sx, cy: sy, radius: r, color: withAlpha(col, a))
        }
    }

    if g.hasDebris {
        for i in 0..<7 {
            let rise = dRem(t * (0.28 + 0.06 * hashUnit(i, 19)) + hashUnit(i, 59), 1.0)
            let side = i % 2 == 0 ? -1.0 : 1.0
            let rx = rect.midX + side * rect.width * (0.34 + 0.22 * hashUnit(i, 47)) + mPx(m, 4.0) * dSin(t * 5.0 + toDouble(i))
            let ry = rect.maxY - mHy(m, 10.0) - rise * rect.height * 0.65
            let sz = mPx(m, 2.8 + 3.0 * hashUnit(i, 13))
            let a = dSin(rise * DASH_PI) * 0.84
            let rock = DashPath()
            rock.moveTo(rx - sz, ry)
            rock.lineTo(rx - sz * 0.3, ry - sz * 0.85)
            rock.lineTo(rx + sz * 0.9, ry - sz * 0.25)
            rock.lineTo(rx + sz * 0.4, ry + sz * 0.75)
            rock.close()
            c.fillPath(path: rock, color: rgba(46.0, 52.0, 66.0, a))
            c.strokePath(path: rock, color: withAlpha(g.secondary, 0.78 * a), lineWidth: mLine(m, 1.2))
        }
    }

    if g.hasLightning {
        for i in 0..<6 {
            let phase = dRem(t * 3.6 + toDouble(i) * 0.29, 1.0)
            let flash = smoothstep(phase / 0.12) * (1.0 - smoothstep((phase - 0.15) / 0.30))
            if flash > 0.04 {
                let side = i % 2 == 0 ? -1.0 : 1.0
                let startX = rect.midX + side * rect.width * (0.14 + 0.24 * hashUnit(i, 23))
                let startY = rect.minY + rect.height * (0.10 + 0.56 * hashUnit(i, 41))
                let bolt = DashPath()
                bolt.moveTo(startX, startY)
                var px = startX
                var py = startY
                for seg in 1...5 {
                    let s = toDouble(seg)
                    let jitter = (seg % 2 == 0 ? 1.0 : -1.0) * mPx(m, 12.0 + 6.0 * dSin(t * 42.0 + s + toDouble(i)))
                    px += side * mPx(m, 9.0) + jitter * 0.72
                    py += mPx(m, 17.0)
                    bolt.lineTo(px, py)
                }
                let arcColor = g.index == 3 ? rgba(96.0, 165.0, 250.0) : g.secondary
                c.strokePath(path: bolt, color: withAlpha(arcColor, 0.50 * flash * dMin(1.0, energy)), lineWidth: mLine(m, 5.8), join: DashLineJoin.bevel)
                c.strokePath(path: bolt, color: withAlpha(g.coreWhite, 0.96 * flash * dMin(1.0, energy)), lineWidth: mLine(m, 1.8), join: DashLineJoin.bevel)
            }
        }
    }

    if g.hasStardust {
        for i in 0..<22 {
            let rise = dRem(t * 0.42 + hashUnit(i, 53), 1.0)
            let sx = rect.midX + (hashUnit(i, 19) - 0.5) * rect.width * 1.10 + mPx(m, 10.0) * dSin(rise * 2.5 * DASH_PI + toDouble(i))
            let sy = rect.maxY - rise * rect.height * 1.00
            let alpha = dSin(rise * DASH_PI) * (0.58 + 0.42 * dMin(1.0, energy))
            let rad = mPx(m, 1.7 + 2.6 * hashUnit(i, 29))
            let col = i % 3 == 0 ? g.secondary : g.coreWhite
            c.fillCircle(cx: sx, cy: sy, radius: rad, color: withAlpha(col, alpha))
        }
    }
}

// ============================================================================
// 5. RIGHT OPEN TELEMETRY (Restrained Mini Dragon Radar + 7-Dragon-Ball Battery)
// ============================================================================
private func gokuRightOpenHud(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect) {
    let m = f.ctx.metrics
    let compact = box.height < mHy(m, 210.0)
    if compact {
        gokuDragonBallBattery(c, f, g, box, true)
        return
    }

    let radarH = box.height * 0.48
    let radarBox = DashRect(x: box.x, y: box.y, width: box.width, height: radarH)
    gokuDragonRadarWidget(c, f, g, radarBox)

    let gap = mHy(m, 14.0)
    let batBox = DashRect(x: box.x, y: radarBox.maxY + gap, width: box.width, height: box.maxY - radarBox.maxY - gap)
    gokuDragonBallBattery(c, f, g, batBox, false)
}

private func gokuDragonRadarWidget(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect) {
    let ctx = f.ctx
    let m = ctx.metrics
    let t = ctx.now
    let nav = ctx.effectiveNav
    let simpleNav = (m.isCompactScreen || nav.simpleMode) && ctx.signals.isNavActive

    // Intentionally restrained radius so the Center Spirit Bomb stays the undisputed focal sphere
    let dishR = dMin(box.width * 0.33, box.height * 0.38)
    let cx = box.minX + box.width * 0.56
    let cy = box.midY - mHy(m, 2.0)

    c.drawRadialGradient(
        cx: cx, cy: cy, radius: dishR * 1.12,
        colors: [
            rgba(8.0, 32.0, 24.0, 0.72),
            rgba(6.0, 20.0, 18.0, 0.80),
            rgba(4.0, 10.0, 14.0, 0.0)
        ],
        locations: [0.0, 0.84, 1.0]
    )
    c.drawArc(cx: cx, cy: cy, radius: dishR, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(g.primary, 0.64), lineWidth: mLine(m, 2.0), cap: DashLineCap.round)

    let nubW = dishR * 0.28
    let nubH = mHy(m, 5.5)
    let nub = DashPath()
    nub.addRoundedRect(DashRect(x: cx - nubW * 0.5, y: cy - dishR - nubH * 0.85, width: nubW, height: nubH), nubH * 0.4)
    c.fillPath(path: nub, color: withAlpha(g.primary, 0.78))

    let clipCircle = DashPath()
    clipCircle.addRoundedRect(DashRect(x: cx - dishR, y: cy - dishR, width: dishR * 2.0, height: dishR * 2.0), dishR)
    c.save()
    c.clipPath(path: clipCircle)

    let gridColor = withAlpha(gokuRadarGreen, 0.22)
    let step = dishR * 0.38
    for i in -3...3 {
        let d = toDouble(i) * step
        c.drawLine(x1: cx + d, y1: cy - dishR, x2: cx + d, y2: cy + dishR, color: gridColor, width: mLine(m, 1.0))
        c.drawLine(x1: cx - dishR, y1: cy + d, x2: cx + dishR, y2: cy + d, color: gridColor, width: mLine(m, 1.0))
    }
    c.drawArc(cx: cx, cy: cy, radius: dishR * 0.42, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(gokuRadarGreen, 0.26), lineWidth: mLine(m, 1.0), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: dishR * 0.78, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(gokuRadarGreen, 0.20), lineWidth: mLine(m, 1.0), cap: DashLineCap.round)

    if simpleNav {
        let glyphScale = dishR * 0.036
        drawNavTurnGlyph(canvas: c, cx: cx, cy: cy - dishR * 0.16, scale: glyphScale, maneuver: nav.maneuver, color: g.coreWhite)
        let distance = nav.maneuver == NavigationManeuver.arrive ? nav.remainingDistanceMeters : nav.nextTurnDistanceMeters
        if distance > 0.0 {
            let value = distance >= 1000.0 ? "\(fmt1(distance / 1000.0)) km" : "\(fmt0(distance)) m"
            gokuLabel(c, value, cx, cy + dishR * 0.44, dMin(mSp(m, 17.5), dishR * 0.34), g.secondary, DashTextAlign.center)
        }
    } else {
        let ping = dRem(t * 0.65, 1.0)
        c.drawArc(cx: cx, cy: cy, radius: dishR * ping, startDeg: 0.0, endDeg: 360.0,
                  color: withAlpha(gokuRadarGreen, (1.0 - ping) * 0.50), lineWidth: mLine(m, 1.5), cap: DashLineCap.round)

        let sweepA = t * 1.85
        c.drawLine(x1: cx, y1: cy, x2: cx + dishR * dCos(sweepA), y2: cy + dishR * dSin(sweepA),
                   color: withAlpha(gokuRadarGreen, 0.60), width: mLine(m, 1.4))

        let ptr = DashPath()
        let ps = dishR * 0.12
        ptr.moveTo(cx, cy - ps * 1.15)
        ptr.lineTo(cx + ps * 0.85, cy + ps * 0.85)
        ptr.lineTo(cx, cy + ps * 0.45)
        ptr.lineTo(cx - ps * 0.85, cy + ps * 0.85)
        ptr.close()
        c.fillPath(path: ptr, color: gokuRed)

        let litCount = g.index == 7 ? 7 : iClamp(g.index + 1, 1, 7)
        for i in 0..<7 {
            let bx = cx + gokuRadarBlipsX[i] * dishR
            let by = cy + gokuRadarBlipsY[i] * dishR
            let lit = i < litCount
            let pulse = 0.65 + 0.35 * dSin(t * 5.2 + toDouble(i) * 0.9)
            let br = mPx(m, lit ? 3.8 : 2.2)
            if lit {
                c.drawRadialGlow(cx: bx, cy: by, radius: br * 2.8,
                                 innerColor: withAlpha(gokuDragonGold, 0.78 * pulse),
                                 outerColor: withAlpha(gokuDragonGold, 0.0))
                c.fillCircle(cx: bx, cy: by, radius: br, color: withAlpha(gokuDragonGold, 0.96))
            } else {
                c.fillCircle(cx: bx, cy: by, radius: br, color: withAlpha(gokuRadarGreen, 0.30))
            }
        }
    }
    c.restore()

    let capText = simpleNav ? "RADAR NAV" : "龙珠雷达 · \(g.index == 7 ? 7 : g.index + 1)★"
    gokuLabel(c, capText, cx, cy + dishR + mHy(m, 13.0), mSp(m, 11.0), withAlpha(g.secondary, 0.84), DashTextAlign.center)
}

private func gokuDragonBallBattery(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect, _ compact: Bool) {
    let ctx = f.ctx
    let m = ctx.metrics
    guard ctx.signals.hasVehicleBattery || ctx.battery.voltageText != nil else { return }

    let padL = box.minX + mWx(m, 4.0)
    let padR = box.maxX - mWx(m, 6.0)
    let h = box.height

    c.fillRect(
        rect: DashRect(x: box.maxX - mWx(m, 2.5), y: box.minY + h * 0.14, width: mWx(m, 2.5), height: h * 0.72),
        color: withAlpha(g.secondary, 0.70)
    )

    gokuLabel(c, "CAPSULE ENERGY", padR, box.minY + mHy(m, compact ? 12.0 : 14.0),
              mSp(m, 10.5), withAlpha(g.primary, 0.86), DashTextAlign.right)

    let hasPct = ctx.battery.percent != nil
    let main = hasPct ? ctx.battery.percentText : (ctx.battery.voltageText ?? "")
    let pt = dMin(dMin(mSp(m, compact ? 46.0 : 56.0), h * 0.42), (padR - padL) / (0.60 * toDouble(iMax(1, strLen(main)))))
    c.drawText(text: main, x: padR, y: box.minY + h * (compact ? 0.46 : 0.42), size: pt, weight: DashFontWeight.heavy,
               color: g.coreWhite, align: DashTextAlign.right, monoDigits: true, glowColor: withAlpha(g.secondary, 0.65))

    let infoY = box.minY + h * (compact ? 0.74 : 0.69)
    let infoPt = dMin(mSp(m, 15.0), (padR - padL) * 0.095)
    if let km = ctx.s.vehicleRangeKm {
        if km >= 0.0 {
            gokuLabel(c, "\(fmt0(km)) km", padL, infoY, infoPt, g.primary)
        }
    }
    if hasPct {
        if let voltage = ctx.battery.voltageText {
            gokuLabel(c, voltage, padR, infoY, infoPt, g.secondary, DashTextAlign.right)
        }
    }

    // 7 Glowing Mini Dragon Balls (1★..7★) as the iconic Dragon Ball battery reserve indicator!
    if let pct = ctx.battery.percent {
        let count = 7
        let totalW = padR - padL
        let step = totalW / toDouble(count)
        let ballR = dMin(step * 0.38, mPx(m, compact ? 7.5 : 9.0))
        let ballY = box.maxY - ballR - mHy(m, compact ? 4.0 : 6.0)
        let litCount = roundInt(toDouble(pct) * toDouble(count) / 100.0)
        for i in 0..<count {
            let bx = padL + step * (toDouble(i) + 0.5)
            let lit = i < litCount
            gokuDragonBallOrb(c, bx, ballY, ballR, i + 1, lit, lit ? gokuDragonGold : g.primary, 1.0)
        }
    }
}

// ============================================================================
// 6. SLIM TOP HEADER
// ============================================================================
private func gokuTireLevel(_ pressure: Double?, _ temp: Double?) -> Int {
    let p = pressure ?? 2.4
    let heat = temp ?? 25.0
    if p < 1.55 || p > 3.35 || heat >= 62.0 {
        return 2
    }
    if p < 1.85 || p > 3.10 || heat >= 52.0 {
        return 1
    }
    return 0
}

private func gokuWeatherPath(_ kind: String) -> DashPath {
    let p = DashPath()
    if kind == "晴" {
        p.addRoundedRect(DashRect(x: -4.3, y: -4.3, width: 8.6, height: 8.6), 4.3)
        for i in 0..<8 {
            let a = toDouble(i) * DASH_PI / 4.0
            p.moveTo(7.4 * dCos(a), 7.4 * dSin(a))
            p.lineTo(10.0 * dCos(a), 10.0 * dSin(a))
        }
    } else if kind == "风" {
        p.moveTo(-9.5, -2.0)
        p.lineTo(2.0, -2.0)
        p.quadTo(11.0, -2.0, 7.0, -7.0)
        p.moveTo(-7.0, 2.5)
        p.lineTo(4.0, 2.5)
        p.quadTo(11.0, 2.5, 7.0, 7.0)
    } else if kind == "气温" {
        p.moveTo(-2.5, 1.5)
        p.lineTo(-2.5, -6.5)
        p.quadTo(-2.5, -11.0, 1.2, -9.0)
        p.quadTo(2.5, -8.2, 2.5, -6.5)
        p.lineTo(2.5, 1.5)
        p.quadTo(8.0, 9.5, 0.0, 9.5)
        p.quadTo(-8.0, 9.5, -2.5, 1.5)
        p.close()
    } else {
        let base = (kind == "阴" || kind == "多云") ? 5.5 : 1.5
        p.moveTo(-5.8, base)
        p.quadTo(-12.0, base - 0.2, -9.0, base - 5.0)
        p.quadTo(-7.8, base - 7.0, -5.2, base - 6.2)
        p.quadTo(-2.5, base - 13.8, 3.0, base - 10.0)
        p.quadTo(5.0, base - 8.6, 5.1, base - 6.3)
        p.quadTo(10.0, base - 6.5, 10.0, base - 2.8)
        p.quadTo(9.8, base, 6.1, base)
        p.close()
        if kind == "雷" {
            p.moveTo(1.7, 3.2)
            p.lineTo(-2.5, 6.8)
            p.lineTo(1.1, 6.8)
            p.lineTo(-1.8, 10.2)
        } else if kind == "雪" {
            for i in 0..<3 {
                let a = DASH_PI * (0.5 + toDouble(i) / 3.0)
                p.moveTo(-3.4 * dCos(a), 7.0 - 3.4 * dSin(a))
                p.lineTo(3.4 * dCos(a), 7.0 + 3.4 * dSin(a))
            }
        } else if kind == "雨" {
            for i in 0..<3 {
                let x = -4.5 + 5.0 * toDouble(i)
                p.moveTo(x, 4.5)
                p.lineTo(x - 2.0, 8.8)
            }
        } else if kind == "雾" {
            p.moveTo(-7.8, 5.0)
            p.lineTo(5.3, 5.0)
            p.moveTo(-4.7, 9.0)
            p.lineTo(8.3, 9.0)
        }
    }
    return p
}

private struct GokuWeatherGlyph {
    let terms: [String]
    let path: DashPath
}

private let gokuWeatherGlyphs = [
    GokuWeatherGlyph(terms: ["雷"], path: gokuWeatherPath("雷")),
    GokuWeatherGlyph(terms: ["雪", "冰雹", "冰粒"], path: gokuWeatherPath("雪")),
    GokuWeatherGlyph(terms: ["雨"], path: gokuWeatherPath("雨")),
    GokuWeatherGlyph(terms: ["雾", "霾", "沙", "尘"], path: gokuWeatherPath("雾")),
    GokuWeatherGlyph(terms: ["多云", "少云", "晴间云"], path: gokuWeatherPath("多云")),
    GokuWeatherGlyph(terms: ["阴", "云"], path: gokuWeatherPath("阴")),
    GokuWeatherGlyph(terms: ["晴"], path: gokuWeatherPath("晴")),
    GokuWeatherGlyph(terms: ["风", "飓", "龙卷"], path: gokuWeatherPath("风"))
]
private let gokuThermometer = gokuWeatherPath("气温")

private func gokuWeatherIcon(_ condition: String) -> DashPath {
    for glyph in gokuWeatherGlyphs {
        for term in glyph.terms {
            if condition.contains(term) {
                return glyph.path
            }
        }
    }
    return gokuThermometer
}

private func gokuTopHeader(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let ctx = f.ctx
    let m = ctx.metrics
    let bar = f.topBar

    var left = bar.minX + mWx(m, 18.0)
    var right = bar.maxX - mWx(m, 18.0)
    if let fk = ctx.screen.floatingKeepout {
        if fk.minY < bar.maxY && fk.maxY > bar.minY {
            if fk.midX > bar.midX {
                right = fk.minX - mWx(m, 10.0)
            } else {
                left = fk.maxX + mWx(m, 10.0)
            }
        }
    }

    let cy = bar.midY
    let clockPt = mSp(m, 18.0)
    gokuLabel(c, snapshotClockText(ctx.s), left, cy, clockPt, g.coreWhite)
    var lx = left + clockPt * 2.85 + mWx(m, 10.0)

    let orbR = mPx(m, 6.8)
    gokuDragonBallOrb(c, lx + orbR, cy, orbR, 4, true, g.primary, 1.0)
    lx += orbR * 2.5

    gokuLabel(c, "\(g.cnTitle) · \(g.code)", lx, cy, mSp(m, 14.5), g.secondary)

    var rx = right
    let weather = ctx.s.weather
    if weather.hasData {
        if let deg = weather.temperatureC {
            let tempTxt = "\(fmt0(deg))°C"
            let pt = mSp(m, 16.5)
            gokuLabel(c, tempTxt, rx, cy, pt, g.coreWhite, DashTextAlign.right)
            rx -= pt * (0.62 * toDouble(strLen(tempTxt))) + mWx(m, 6.0)
        }
        let iconSz = mSp(m, 16.0)
        c.save()
        c.translate(dx: rx - iconSz * 0.55, dy: cy)
        c.scale(sx: iconSz / 20.0, sy: iconSz / 20.0)
        c.strokePath(path: gokuWeatherIcon(weather.conditionText), color: g.secondary, lineWidth: 2.1,
                     cap: DashLineCap.round, join: DashLineJoin.round)
        c.restore()
        rx -= iconSz * 1.25 + mWx(m, 10.0)
    }

    let tripTxt = "TRIP \(fmt1(ctx.s.displayedTripDistanceKm))km"
    let tripPt = mSp(m, 14.5)
    gokuLabel(c, tripTxt, rx, cy, tripPt, withAlpha(g.coreWhite, 0.86), DashTextAlign.right)
    rx -= tripPt * (0.58 * toDouble(strLen(tripTxt))) + mWx(m, 12.0)

    let tires = ctx.s.tirePressure
    if hasPriorityTirePressure(ctx) && tires.hasSamples && (rx - lx) > mWx(m, 190.0) {
        var tireStr = ""
        if let fp = tires.frontPressureBar {
            tireStr = "F \(fmt1(fp))"
        }
        if let rp = tires.rearPressureBar {
            if !tireStr.isEmpty {
                tireStr = "\(tireStr) · R \(fmt1(rp))"
            } else {
                tireStr = "R \(fmt1(rp))"
            }
        }
        if !tireStr.isEmpty {
            let lvl = iMax(gokuTireLevel(tires.frontPressureBar, tires.frontTemperatureC),
                           gokuTireLevel(tires.rearPressureBar, tires.rearTemperatureC))
            let tCol = lvl == 2 ? gokuRed : (lvl == 1 ? gokuAmber : gokuSenzuGreen)
            gokuLabel(c, tireStr, rx, cy, mSp(m, 14.0), tCol, DashTextAlign.right)
        }
    }
}

// ============================================================================
// 7. SLIM BOTTOM 8-FORM EVOLUTION TRACK
// ============================================================================
private func gokuBottomEvolutionRail(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let m = f.ctx.metrics
    let rail = f.bottomRail
    let ki = dClamp(f.state.kiNorm, 0.0, 1.0)
    let regen = f.ctx.fx.loadRegenFrac > 0.08
    let beamColor = regen ? gokuSenzuGreen : g.primary

    var left = rail.minX + mWx(m, 18.0)
    var right = rail.maxX - mWx(m, 18.0)
    if let fk = f.ctx.screen.floatingKeepout {
        if fk.maxY > rail.minY && fk.minY < rail.maxY {
            if fk.midX > rail.midX {
                right = fk.minX - mWx(m, 10.0)
            } else {
                left = fk.maxX + mWx(m, 10.0)
            }
        }
    }

    let w = dMax(100.0, right - left)

    let lineY = rail.minY + mHy(m, 3.0)
    c.drawLine(x1: left, y1: lineY, x2: right, y2: lineY, color: withAlpha(beamColor, 0.18), width: mLine(m, 2.0))
    let fillX = left + w * dClamp(0.06 + 0.94 * ki, 0.06, 1.0)
    c.drawLine(x1: left, y1: lineY, x2: fillX, y2: lineY, color: beamColor, width: mLine(m, 2.6))
    c.drawRadialGlow(cx: fillX, cy: lineY, radius: mPx(m, 10.0),
                     innerColor: withAlpha(g.coreWhite, 0.90), outerColor: withAlpha(beamColor, 0.0))

    let trackY = rail.minY + mHy(m, 19.0)
    let step = w / 8.0
    for i in 0..<8 {
        let st = gokuStages[i]
        let sx = left + step * (toDouble(i) + 0.5)
        let isActive = i == g.index
        let isPast = i < g.index

        if isActive {
            let pillW = step * 0.84
            let pillH = mHy(m, 18.0)
            let pr = DashRect(x: sx - pillW * 0.5, y: trackY - pillH * 0.5, width: pillW, height: pillH)
            let pp = DashPath()
            pp.addRoundedRect(pr, pillH * 0.46)
            c.fillPath(path: pp, color: withAlpha(g.primary, 0.26))
            c.strokePath(path: pp, color: g.primary, lineWidth: mLine(m, 1.3))
            gokuLabel(c, st.shortCn, sx, trackY, mSp(m, 11.5), g.coreWhite, DashTextAlign.center)
        } else {
            let col = isPast ? withAlpha(gokuDragonGold, 0.82) : withAlpha(g.coreWhite, 0.34)
            gokuLabel(c, st.shortCn, sx, trackY, mSp(m, 11.0), col, DashTextAlign.center)
        }
    }
}

// ============================================================================
// 8. TRANSFORMATION BURST FLASH
// ============================================================================
private func gokuTransitionFlash(_ c: DashCanvas, _ f: GokuFrame, _ old: GokuStagePalette,
                                 _ new: GokuStagePalette, _ portrait: DashRect, _ p: Double) {
    let m = f.ctx.metrics
    let cx = f.orbCenterX
    let cy = f.orbCenterY
    let flashPeak = 0.32
    let flashEnv = p < flashPeak
        ? smoothstep(p / flashPeak)
        : 1.0 - smoothstep((p - flashPeak) / (1.0 - flashPeak))

    let wave = gokuQuartOut(p)
    let ringR = f.orbRadius * 0.65 + gokuDistance(f.screen.width, f.screen.height) * 0.56 * wave
    c.drawArc(cx: cx, cy: cy, radius: ringR, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(new.primary, 0.64 * (1.0 - p)), lineWidth: mLine(m, 14.0 * (1.0 - p * 0.65)), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: ringR * 0.84, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(new.coreWhite, 0.86 * (1.0 - p)), lineWidth: mLine(m, 3.6), cap: DashLineCap.round)

    c.drawRadialGradient(
        cx: portrait.midX, cy: portrait.midY, radius: mPx(m, 230.0 + 130.0 * wave),
        colors: [
            withAlpha(new.coreWhite, 0.80 * flashEnv),
            withAlpha(new.primary, 0.44 * flashEnv),
            withAlpha(new.primary, 0.0)
        ],
        locations: [0.0, 0.45, 1.0]
    )

    let titleAlpha = dClamp(dMin(p / 0.18, (1.0 - p) / 0.30), 0.0, 1.0)
    if titleAlpha > 0.02 {
        let bannerY = f.topBar.maxY + mHy(m, 20.0)
        gokuLabel(c, "★ \(new.cnTitle) · \(new.engTag) ★", cx, bannerY, mSp(m, 17.5),
                  withAlpha(new.coreWhite, titleAlpha), DashTextAlign.center)
    }
}
