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
// subtitle: 居中悟空主舞台 · 战斗力探测器 × 龙珠雷达 × 八形态爆气
// description: 原创七龙珠专属仪表布局。悟空居中主舞台，两侧对称气焰/电量双弧环抱；左侧战斗力探测器（Scouter）实时显示车速、功率与战斗力，右侧内置动态胶囊公司龙珠雷达与能量核心，顶部悬浮状态条集成时间/天气/里程/胎压，底部中心扩散龟派气功充能轨实时点亮小时候至自在极意八大形态。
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
        bgGlow: rgba(16.0, 66.0, 118.0), coreWhite: rgba(244.0, 251.0, 255.0),
        bpBase: 10.0, bpPeak: 260.0, portraitScale: 0.90,
        auraIntensity: 0.36, hasLightning: false, hasDebris: false, hasEnergyOrb: false, hasStardust: false, isNimbus: true
    ),
    GokuStagePalette(
        index: 1, code: "BASE", shortCn: "黑发", cnTitle: "长 大 黑 发", engTag: "BASE FORM",
        assetName: "goku_stage_2", threshold: 0.08,
        primary: rgba(34.0, 197.0, 94.0), secondary: rgba(134.0, 239.0, 172.0), danger: rgba(249.0, 115.0, 22.0),
        bgGlow: rgba(14.0, 74.0, 44.0), coreWhite: rgba(240.0, 255.0, 246.0),
        bpBase: 416.0, bpPeak: 9000.0, portraitScale: 0.95,
        auraIntensity: 0.54, hasLightning: false, hasDebris: false, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 2, code: "SSJ1", shortCn: "超1", cnTitle: "超 赛 1", engTag: "SUPER SAIYAN",
        assetName: "goku_stage_3", threshold: 0.22,
        primary: rgba(250.0, 204.0, 21.0), secondary: rgba(254.0, 240.0, 138.0), danger: rgba(249.0, 115.0, 22.0),
        bgGlow: rgba(132.0, 88.0, 10.0), coreWhite: rgba(255.0, 252.0, 232.0),
        bpBase: 15000.0, bpPeak: 150000.0, portraitScale: 0.97,
        auraIntensity: 0.78, hasLightning: false, hasDebris: false, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 3, code: "SSJ2", shortCn: "超2", cnTitle: "超 赛 2", engTag: "SUPER SAIYAN 2",
        assetName: "goku_stage_4", threshold: 0.38,
        primary: rgba(234.0, 179.0, 8.0), secondary: rgba(96.0, 165.0, 250.0), danger: rgba(255.0, 96.0, 48.0),
        bgGlow: rgba(114.0, 78.0, 14.0), coreWhite: rgba(248.0, 252.0, 255.0),
        bpBase: 180000.0, bpPeak: 360000.0, portraitScale: 0.98,
        auraIntensity: 0.90, hasLightning: true, hasDebris: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 4, code: "SSJ3", shortCn: "超3", cnTitle: "超 赛 3", engTag: "SUPER SAIYAN 3",
        assetName: "goku_stage_5", threshold: 0.54,
        primary: rgba(249.0, 115.0, 22.0), secondary: rgba(253.0, 224.0, 71.0), danger: rgba(239.0, 68.0, 68.0),
        bgGlow: rgba(148.0, 48.0, 10.0), coreWhite: rgba(255.0, 246.0, 226.0),
        bpBase: 400000.0, bpPeak: 800000.0, portraitScale: 1.00,
        auraIntensity: 1.02, hasLightning: true, hasDebris: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 5, code: "SSG", shortCn: "超神", cnTitle: "超 赛 神 · 红", engTag: "SAIYAN GOD",
        assetName: "goku_stage_6", threshold: 0.68,
        primary: rgba(220.0, 38.0, 38.0), secondary: rgba(251.0, 113.0, 133.0), danger: rgba(255.0, 184.0, 48.0),
        bgGlow: rgba(142.0, 16.0, 28.0), coreWhite: rgba(255.0, 242.0, 244.0),
        bpBase: 850000.0, bpPeak: 1400000.0, portraitScale: 0.98,
        auraIntensity: 0.98, hasLightning: false, hasDebris: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 6, code: "SSB", shortCn: "超蓝", cnTitle: "超 赛 蓝", engTag: "SUPER SAIYAN BLUE",
        assetName: "goku_stage_7", threshold: 0.81,
        primary: rgba(6.0, 182.0, 212.0), secondary: rgba(56.0, 189.0, 248.0), danger: rgba(129.0, 140.0, 248.0),
        bgGlow: rgba(8.0, 92.0, 138.0), coreWhite: rgba(236.0, 253.0, 255.0),
        bpBase: 1500000.0, bpPeak: 3200000.0, portraitScale: 0.99,
        auraIntensity: 1.10, hasLightning: false, hasDebris: true, hasEnergyOrb: true, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 7, code: "UI", shortCn: "极意", cnTitle: "自 在 极 意", engTag: "ULTRA INSTINCT",
        assetName: "goku_stage_8", threshold: 0.92,
        primary: rgba(226.0, 232.0, 240.0), secondary: rgba(167.0, 139.0, 250.0), danger: rgba(56.0, 189.0, 248.0),
        bgGlow: rgba(64.0, 44.0, 134.0), coreWhite: rgba(252.0, 253.0, 255.0),
        bpBase: 5000000.0, bpPeak: 9999999.0, portraitScale: 1.01,
        auraIntensity: 1.16, hasLightning: false, hasDebris: true, hasEnergyOrb: false, hasStardust: true, isNimbus: false
    )
]

private let gokuNight = rgba(5.0, 7.0, 14.0)
private let gokuGlassDark = rgba(8.0, 13.0, 24.0, 0.72)
private let gokuDragonOrange = rgba(251.0, 146.0, 60.0)
private let gokuDragonGold = rgba(250.0, 204.0, 21.0)
private let gokuDragonStarRed = rgba(220.0, 38.0, 38.0)
private let gokuRadarGreen = rgba(34.0, 224.0, 128.0)
private let gokuSenzuGreen = rgba(34.0, 245.0, 142.0)
private let gokuRed = rgba(255.0, 44.0, 58.0)
private let gokuAmber = rgba(255.0, 154.0, 36.0)
private let gokuTransitionSec = 0.44
private let gokuHoldLockSec = 0.55
private let gokuHysteresis = 0.028

// Fixed normalized (dx, dy) coordinates inside the Dragon Radar dish for the 7 Dragon Balls
private let gokuRadarBlipsX: [Double] = [0.00, -0.44, 0.46, -0.26, 0.34, -0.52, 0.16]
private let gokuRadarBlipsY: [Double] = [-0.52, -0.20, -0.24, 0.38, 0.32, 0.14, 0.54]

private struct GokuState {
    let activeIndex: Int
    let previousIndex: Int
    let transRemainSec: Double
    let holdSec: Double
    let kiNorm: Double
}

// Original Dragon Ball 4-Zone Architecture:
// 1. topBar (floating Scouter status header: clock, active form pill, weather, trip, tires)
// 2. centerStage (dead-center Goku arena + twin flanking Ki/Battery arcs)
// 3. leftWing (Scouter Speed & Battle Power visor)
// 4. rightWing (Capsule Corp Dragon Radar + Energy Core)
// 5. bottomRail (Center-out Kamehameha Ki Surge Bar + 8-Form Evolution Track)
private struct GokuFrame {
    let ctx: DashThemeContext
    let stage: ResponsiveStage
    let screen: DashRect
    let topBar: DashRect
    let bottomRail: DashRect
    let leftWing: DashRect
    let rightWing: DashRect
    let centerLane: DashRect
    let heroCenterX: Double
    let heroCenterY: Double
    let twinArcRadius: Double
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

private func gokuChamferPath(_ r: DashRect, _ cut: Double) -> DashPath {
    let c = dMin(cut, dMin(r.width * 0.35, r.height * 0.35))
    let p = DashPath()
    p.moveTo(r.minX + c, r.minY)
    p.lineTo(r.maxX - c, r.minY)
    p.lineTo(r.maxX, r.minY + c)
    p.lineTo(r.maxX, r.maxY - c)
    p.lineTo(r.maxX - c, r.maxY)
    p.lineTo(r.minX + c, r.maxY)
    p.lineTo(r.minX, r.maxY - c)
    p.lineTo(r.minX, r.minY + c)
    p.close()
    return p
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
        let starR = radius * (stars <= 1 ? 0.44 : 0.24)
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
                  color: withAlpha(accent, 0.34 * alpha), lineWidth: dMax(1.0, radius * 0.11), cap: DashLineCap.round)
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
    var raw: Double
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

private func gokuAvoidOverlay(_ lane: DashRect, _ mask: DashRect) -> DashRect {
    if mask.maxX <= lane.minX || mask.minX >= lane.maxX || mask.maxY <= lane.minY || mask.minY >= lane.maxY {
        return lane
    }
    let left = dMax(0.0, mask.minX - lane.minX)
    let right = dMax(0.0, lane.maxX - mask.maxX)
    let above = dMax(0.0, mask.minY - lane.minY)
    let below = dMax(0.0, lane.maxY - mask.maxY)
    if dMin(lane.height, dMax(left, right)) >= dMin(lane.width, dMax(above, below)) {
        let width = dMax(left, right)
        return DashRect(x: left >= right ? lane.x : lane.maxX - width, y: lane.y, width: width, height: lane.height)
    }
    let height = dMax(above, below)
    return DashRect(x: lane.x, y: above >= below ? lane.y : lane.maxY - height, width: lane.width, height: height)
}

private func gokuLayout(_ ctx: DashThemeContext, _ state: GokuState) -> GokuFrame {
    let stage = resolveResponsiveStage(ctx: ctx, policy: UpperLayoutPolicy.expandHeroWhenNoNav)
    let work = stage.workRect
    let m = ctx.metrics
    let nav = ctx.effectiveNav
    let mapMode = !m.isCompactScreen && !nav.simpleMode && nav.status == NavigationStatus.navigating
    let mapMix = mapMode ? stage.navMixEase : 0.0
    let navLeft = stage.navDockedLeft

    let padX = mWx(m, 18.0)
    let topH = mHy(m, 44.0)
    let bottomH = mHy(m, 46.0)
    let topBar = DashRect(x: work.minX, y: work.minY, width: work.width, height: topH)
    let bottomRail = DashRect(x: work.minX, y: work.maxY - bottomH, width: work.width, height: bottomH)

    let bodyTop = topBar.maxY + mHy(m, 6.0)
    let bodyBottom = bottomRail.minY - mHy(m, 6.0)
    let bodyH = dMax(120.0, bodyBottom - bodyTop)

    // Symmetrical 3-column Dragon Ball architecture: Left Scouter (29%) | Center Goku Arena (42%) | Right Radar & Capsule Core (29%)
    let wingW = work.width * 0.285
    let leftWing = DashRect(x: work.minX + padX, y: bodyTop, width: wingW, height: bodyH)
    let rightWing = DashRect(x: work.maxX - padX - wingW, y: bodyTop, width: wingW, height: bodyH)

    // When map is docked on one side, smoothly shift Goku slightly toward the open side
    let centerDefaultX = work.midX
    let shiftedX = navLeft ? (work.midX + work.width * 0.075) : (work.midX - work.width * 0.075)
    let heroCenterX = dLerp(centerDefaultX, shiftedX, mapMix)
    let heroCenterY = bodyTop + bodyH * 0.50

    var lane = DashRect(
        x: leftWing.maxX - mWx(m, 16.0),
        y: bodyTop - mHy(m, 4.0),
        width: (rightWing.minX + mWx(m, 16.0)) - (leftWing.maxX - mWx(m, 16.0)),
        height: bodyH + mHy(m, 6.0)
    )
    if let fk = ctx.screen.floatingKeepout {
        lane = gokuAvoidOverlay(lane, fk)
    }
    for mask in ctx.screen.extraKeepouts {
        lane = gokuAvoidOverlay(lane, mask)
    }

    let twinArcRadius = dMin(bodyH * 0.48, work.width * 0.215)

    return GokuFrame(
        ctx: ctx,
        stage: stage,
        screen: DashRect(x: 0.0, y: 0.0, width: ctx.screen.width, height: ctx.screen.height),
        topBar: topBar,
        bottomRail: bottomRail,
        leftWing: leftWing,
        rightWing: rightWing,
        centerLane: lane,
        heroCenterX: heroCenterX,
        heroCenterY: heroCenterY,
        twinArcRadius: twinArcRadius,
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
        zoom = transP < 0.32 ? dLerp(1.0, 1.07, transP / 0.32) : dLerp(1.13, 1.0, settle)
        let shakeDecay = (1.0 - transP) * (1.0 - transP) * powerAmp
        let amp = mPx(ctx.metrics, 9.0) * shakeDecay
        shakeX = amp * dSin(ctx.now * 116.0)
        shakeY = amp * dCos(ctx.now * 132.0)
    } else if displayStage.index >= 3 && state.kiNorm > 0.38 {
        let hum = mPx(ctx.metrics, 1.45) * smoothstep((state.kiNorm - 0.38) / 0.62)
        shakeX = hum * dSin(ctx.now * 54.0)
        shakeY = hum * dCos(ctx.now * 61.0)
    }

    let portrait = gokuPortraitRect(frame, displayStage, zoom)

    // 1. Full-bleed Dragon Ball cosmic backdrop + manga speed-lines + 4-Star celestial halo
    canvas.save()
    canvas.translate(dx: shakeX * 0.65, dy: shakeY * 0.65)
    gokuBackdrop(canvas, frame, displayStage, portrait)
    canvas.restore()

    // 2. Main clipped HUD + Center-Stage Goku Arena
    canvas.save()
    canvas.clipOutKeepouts()

    // Center-Stage Goku & multi-layer live aura FX
    canvas.save()
    canvas.translate(dx: shakeX, dy: shakeY)
    gokuTwinHaloArcs(canvas, frame, displayStage)
    gokuGroundVortex(canvas, frame, displayStage, portrait)
    gokuAuraBack(canvas, frame, displayStage, portrait)
    gokuPortrait(canvas, frame, displayStage, portrait)
    gokuAuraFront(canvas, frame, displayStage, portrait)
    canvas.restore()

    // Navigation viewport overlay when active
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

    // 3. Left Wing: Scouter Speed & Battle Power Visor (adapts below map if docked left)
    let leftBox: DashRect
    if frame.mapMix > 0.02 && frame.stage.navDockedLeft {
        let top = dLerp(frame.leftWing.minY, dock.maxY + mHy(ctx.metrics, 6.0), frame.mapMix)
        leftBox = DashRect(x: frame.leftWing.x, y: top, width: frame.leftWing.width, height: dMax(84.0, frame.bottomRail.minY - top - mHy(ctx.metrics, 6.0)))
    } else {
        leftBox = frame.leftWing
    }
    gokuLeftScouterWing(canvas, frame, displayStage, leftBox)

    // 4. Right Wing: Capsule Corp Dragon Radar + Energy Core (adapts below map if docked right)
    let rightBox: DashRect
    if frame.mapMix > 0.02 && !frame.stage.navDockedLeft {
        let top = dLerp(frame.rightWing.minY, dock.maxY + mHy(ctx.metrics, 6.0), frame.mapMix)
        rightBox = DashRect(x: frame.rightWing.x, y: top, width: frame.rightWing.width, height: dMax(84.0, frame.bottomRail.minY - top - mHy(ctx.metrics, 6.0)))
    } else {
        rightBox = frame.rightWing
    }
    gokuRightRadarWing(canvas, frame, displayStage, rightBox)

    // 5. Top Scouter HUD Header (replaces EVA's bottom footer)
    gokuTopScouterBar(canvas, frame, displayStage)

    // 6. Bottom Center-Out Kamehameha Ki Surge Rail + 8-Form Evolution Track
    gokuBottomKamehamehaRail(canvas, frame, displayStage)

    // 7. Transformation burst flash
    if changing {
        gokuTransitionFlash(canvas, frame, previous, current, portrait, transP)
    }
    canvas.restore()
}

private func gokuPortraitRect(_ f: GokuFrame, _ g: GokuStagePalette, _ zoom: Double) -> DashRect {
    let m = f.ctx.metrics
    let lane = f.centerLane
    let t = f.ctx.now

    // Expressive live motion: Flying Nimbus glides & banks; powered forms heave with breathing ki
    let floatAmp = g.isNimbus ? mHy(m, 14.0) : mHy(m, 4.8 + 0.85 * toDouble(g.index))
    let floatFreq = g.isNimbus ? 2.1 : (2.6 + 0.45 * toDouble(g.index))
    let bob = floatAmp * dSin(t * floatFreq)
    let driftX = g.isNimbus ? mWx(m, 9.0) * dCos(t * 1.35) : mWx(m, 2.0) * dSin(t * 3.1)

    let bottom = dMin(f.bottomRail.minY - mHy(m, 2.0), lane.maxY)
    let availH = dMax(60.0, bottom - lane.minY)
    let maxHByWidth = lane.width / gokuSpriteAspect
    let height = dMax(0.0, dMin(availH * g.portraitScale * zoom, maxHByWidth))
    let width = height * gokuSpriteAspect
    let x = dClamp(f.heroCenterX + driftX - width * 0.5, lane.minX, lane.maxX - width)
    let y = bottom + (g.isNimbus ? bob - mHy(m, 14.0) : bob * 0.42) - height
    return DashRect(x: x, y: y, width: width, height: height)
}

// ============================================================================
// 1. DRAGON BALL COSMIC BACKDROP (100% original Dragon Ball visual language)
// ============================================================================
private func gokuBackdrop(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ portrait: DashRect) {
    let m = f.ctx.metrics
    let t = f.ctx.now
    let w = f.screen.width
    let h = f.screen.height
    let cx = f.heroCenterX
    let cy = f.heroCenterY
    let energy = 0.48 + 0.52 * f.state.kiNorm + 0.28 * f.ctx.fx.nitroMix

    // Deep Namek / cosmic sky gradient
    c.fillLinearGradient(
        rect: f.screen, x1: 0.0, y1: 0.0, x2: 0.0, y2: h,
        colors: [rgba(4.0, 6.0, 14.0), rgba(7.0, 11.0, 22.0), mixColor(gokuNight, g.bgGlow, 0.36)],
        locations: [0.0, 0.58, 1.0]
    )

    // Central pulsing Ki aura atmosphere behind Goku
    let glowR = mPx(m, 440.0 + 55.0 * dSin(t * 3.8))
    c.drawRadialGradient(
        cx: cx, cy: cy, radius: glowR,
        colors: [
            withAlpha(g.bgGlow, 0.86 * dMin(1.0, energy)),
            withAlpha(g.primary, 0.24 * dMin(1.0, energy)),
            withAlpha(gokuNight, 0.0)
        ],
        locations: [0.0, 0.44, 1.0]
    )

    // Manga radial action speed-lines (集中线) radiating from Center-Stage Goku
    let maxR = gokuDistance(w, h) * 0.68
    let speedLines = DashPath()
    let lineCount = 40
    let spin = t * (0.16 + 0.38 * f.ctx.fx.speedFrac)
    for i in 0..<lineCount {
        let a = toDouble(i) * 2.0 * DASH_PI / toDouble(lineCount) + 0.025 * dSin(t * 9.0 + toDouble(i))
        let pulse = dRem(t * (1.2 + 0.85 * f.state.kiNorm) + hashUnit(i, 17), 1.0)
        let inner = maxR * (0.36 + 0.20 * hashUnit(i, 29) - 0.08 * pulse)
        let len = maxR * (0.26 + 0.20 * hashUnit(i, 41))
        let halfW = mPx(m, 1.0 + 1.8 * hashUnit(i, 13)) * (0.62 + 0.58 * energy)
        let sx = cx + (inner + len) * dCos(a + spin * 0.02)
        let sy = cy + (inner + len) * dSin(a + spin * 0.02)
        gokuStreak(speedLines, sx, sy, -len * dCos(a), -len * dSin(a), halfW)
    }
    c.fillPath(path: speedLines, color: withAlpha(g.primary, 0.05 + 0.075 * dMin(1.0, energy)))

    // Iconic 4-Star Dragon Ball celestial sphere directly behind center Goku
    let r = f.twinArcRadius * 0.82 * (1.0 + 0.022 * dSin(t * 3.2) * energy)
    let rot = dRem(t * (0.24 + 0.10 * toDouble(g.index)), 2.0 * DASH_PI)
    c.drawRadialGradient(
        cx: cx - r * 0.20, cy: cy - r * 0.20, radius: r,
        colors: [
            withAlpha(g.secondary, 0.15 * energy),
            withAlpha(g.primary, 0.08 * energy),
            withAlpha(g.primary, 0.0)
        ],
        locations: [0.0, 0.72, 1.0]
    )
    c.drawArc(cx: cx, cy: cy, radius: r, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(g.primary, 0.26), lineWidth: mLine(m, 1.8), cap: DashLineCap.round)
    let starDist = r * 0.42
    let starR = r * 0.145
    let starCol = withAlpha(g.index <= 2 ? gokuDragonStarRed : g.secondary, 0.17 + 0.08 * dSin(t * 2.4))
    for i in 0..<4 {
        let a = rot * 0.16 + DASH_PI * 0.25 + toDouble(i) * DASH_PI * 0.5
        c.fillPath(path: gokuStarPath(cx + starDist * dCos(a), cy + starDist * dSin(a), starR, starR * 0.44), color: starCol)
    }
}

// ============================================================================
// 2. CENTER-STAGE SYMMETRICAL TWIN FLANKING ARCS (Left = Ki Output, Right = Battery)
// ============================================================================
private func gokuTwinHaloArcs(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let m = f.ctx.metrics
    let fx = f.ctx.fx
    let cx = f.heroCenterX
    let cy = f.heroCenterY
    let r = f.twinArcRadius

    // Subtle outer orbital reticle ticks around Goku
    let rotDeg = dRem(f.ctx.now * 16.0, 360.0)
    for i in 0..<2 {
        let base = rotDeg + toDouble(i) * 180.0
        c.drawArc(cx: cx, cy: cy, radius: r * 1.07, startDeg: base, endDeg: base + 26.0,
                  color: withAlpha(g.secondary, 0.35), lineWidth: mLine(m, 1.6), cap: DashLineCap.round)
    }

    // LEFT FLANKING ARC: Ki Power Output / Senzu Regen (132° -> 228°)
    let regen = fx.loadRegenFrac > fx.loadOutFrac
    let kiLevel = dClamp(regen ? fx.loadRegenFrac : dMax(fx.loadOutFrac, f.state.kiNorm), 0.0, 1.0)
    let leftColor = regen ? gokuSenzuGreen : g.primary
    c.drawArc(cx: cx, cy: cy, radius: r, startDeg: 132.0, endDeg: 228.0,
              color: withAlpha(g.primary, 0.15), lineWidth: mLine(m, 9.0), cap: DashLineCap.round)
    if kiLevel > 0.01 {
        let span = 96.0 * kiLevel
        let startDeg = regen ? (228.0 - span) : 132.0
        let endDeg = regen ? 228.0 : (132.0 + span)
        c.drawArc(cx: cx, cy: cy, radius: r, startDeg: startDeg, endDeg: endDeg,
                  color: withAlpha(leftColor, 0.32), lineWidth: mLine(m, 16.0), cap: DashLineCap.round)
        c.drawArc(cx: cx, cy: cy, radius: r, startDeg: startDeg, endDeg: endDeg,
                  color: leftColor, lineWidth: mLine(m, 7.5), cap: DashLineCap.round)
        c.drawArc(cx: cx, cy: cy, radius: r, startDeg: startDeg, endDeg: endDeg,
                  color: withAlpha(g.coreWhite, 0.85), lineWidth: mLine(m, 2.4), cap: DashLineCap.round)
        let tipDeg = regen ? startDeg : endDeg
        let tipA = tipDeg * DASH_PI / 180.0
        c.drawRadialGlow(cx: cx + r * dCos(tipA), cy: cy + r * dSin(tipA), radius: mPx(m, 13.0),
                         innerColor: withAlpha(g.coreWhite, 0.90), outerColor: withAlpha(leftColor, 0.0))
    }

    // RIGHT FLANKING ARC: Capsule Battery Reserve (-48° -> +48°, filling bottom-up)
    var batFrac = 0.75
    if let pct = f.ctx.battery.percent {
        batFrac = dClamp(toDouble(pct) / 100.0, 0.0, 1.0)
    }
    let rightColor = batFrac <= 0.20 ? gokuRed : (batFrac <= 0.35 ? gokuAmber : g.secondary)
    c.drawArc(cx: cx, cy: cy, radius: r, startDeg: -48.0, endDeg: 48.0,
              color: withAlpha(g.secondary, 0.15), lineWidth: mLine(m, 9.0), cap: DashLineCap.round)
    if batFrac > 0.01 {
        let span = 96.0 * batFrac
        let startDeg = 48.0 - span
        let endDeg = 48.0
        c.drawArc(cx: cx, cy: cy, radius: r, startDeg: startDeg, endDeg: endDeg,
                  color: withAlpha(rightColor, 0.28), lineWidth: mLine(m, 15.0), cap: DashLineCap.round)
        c.drawArc(cx: cx, cy: cy, radius: r, startDeg: startDeg, endDeg: endDeg,
                  color: rightColor, lineWidth: mLine(m, 7.0), cap: DashLineCap.round)
        c.drawArc(cx: cx, cy: cy, radius: r, startDeg: startDeg, endDeg: endDeg,
                  color: withAlpha(g.coreWhite, 0.80), lineWidth: mLine(m, 2.2), cap: DashLineCap.round)
    }
}

// ============================================================================
// 3. LIVE GOKU CHARACTER STAGE (Vortex + Flames + Breathing + Rim Halo + Front FX)
// ============================================================================
private func gokuGroundVortex(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let t = f.ctx.now
    let m = f.ctx.metrics
    let energy = dClamp(0.45 + 0.55 * f.state.kiNorm + 0.35 * f.ctx.fx.nitroMix, 0.0, 1.35)
    let cx = rect.midX
    let baseY = dMin(f.bottomRail.minY - mHy(m, 4.0), rect.maxY - mHy(m, 3.0))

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
                      color: withAlpha(g.secondary, a), lineWidth: mLine(m, 4.5 * (1.0 - p * 0.6)), cap: DashLineCap.round)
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
    let cy = rect.maxY - rect.height * 0.46

    if g.isNimbus {
        let wind = DashPath()
        for i in 0..<9 {
            let p = dRem(t * (0.78 + 0.45 * f.ctx.fx.speedFrac) + hashUnit(i, 19), 1.0)
            let wx = rect.maxX - p * rect.width * 1.50
            let wy = rect.minY + rect.height * (0.18 + 0.68 * hashUnit(i, 37))
            let len = rect.width * (0.16 + 0.15 * hashUnit(i, 11))
            gokuStreak(wind, wx, wy, -len, mHy(m, 2.2) * dSin(t * 3.0 + toDouble(i)), mPx(m, 2.2))
        }
        c.fillPath(path: wind, color: rgba(254.0, 240.0, 138.0, 0.46))
        c.drawRadialGlow(
            cx: cx, cy: rect.maxY - rect.height * 0.22, radius: rect.width * 0.66,
            innerColor: rgba(250.0, 204.0, 21.0, 0.46),
            outerColor: rgba(250.0, 204.0, 21.0, 0.0)
        )
        return
    }

    let flicker = 0.86 + 0.14 * dSin(t * 22.0) * dCos(t * 13.0)
    c.drawRadialGradient(
        cx: cx, cy: cy, radius: rect.height * (0.60 + 0.06 * dSin(t * 8.5)),
        colors: [
            withAlpha(g.coreWhite, 0.30 * dMin(1.0, intensity) * flicker),
            withAlpha(g.primary, 0.46 * dMin(1.0, intensity) * flicker),
            withAlpha(g.primary, 0.0)
        ],
        locations: [0.0, 0.48, 1.0]
    )

    // Multi-tongue animated anime flame silhouette (outer + bright inner core)
    let tongues = 9
    for layer in 0..<2 {
        let isInner = layer == 1
        let flame = DashPath()
        let baseW = rect.width * (isInner ? 0.42 : 0.58) * (0.94 + 0.08 * flicker)
        let maxH = rect.height * (isInner ? 0.96 : 1.10) * (0.90 + 0.14 * dMin(1.1, intensity))
        flame.moveTo(cx - baseW, rect.maxY)
        for i in 0...tongues {
            let u = toDouble(i) / toDouble(tongues)
            let xOff = (u - 0.5) * 2.0 * baseW
            let arch = dSin(u * DASH_PI)
            let waveSpeed = isInner ? 13.5 : 9.8
            let wave = 0.5 + 0.5 * dSin(t * waveSpeed + toDouble(i) * 1.45 + (isInner ? 1.1 : 0.0))
            let peakH = maxH * (0.34 + 0.66 * arch) * (0.80 + 0.22 * wave)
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

    // Fast rising ki streaks behind body
    let streaks = DashPath()
    for i in 0..<16 {
        let rate = 0.85 + 0.18 * toDouble(g.index)
        let phase = dRem(t * rate + hashUnit(i, 31), 1.0)
        let spread = (hashUnit(i, 17) - 0.5) * rect.width * 1.00
        let y = rect.maxY - phase * rect.height * 1.08
        let len = rect.height * (0.14 + 0.16 * hashUnit(i, 43)) * dSin(phase * DASH_PI) * dMin(1.2, intensity)
        let sway = rect.width * 0.05 * dSin(t * 7.5 + toDouble(i))
        gokuStreak(streaks, cx + spread, y, sway, -len, mPx(m, 4.0 + 3.0 * hashUnit(i, 11)))
    }
    c.fillPath(path: streaks, color: withAlpha(g.secondary, 0.50 * dMin(1.0, intensity)))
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
        ? 4.6 * dSin(t * 1.65)
        : (1.1 + 0.28 * toDouble(g.index)) * dSin(t * (1.8 + 0.3 * toDouble(g.index)))

    // Expanding additive ki-halo silhouette behind sprite so edges radiate live energy
    if !g.isNimbus {
        let haloPulse = 1.036 + 0.026 * dSin(t * (9.2 + 1.5 * toDouble(g.index)))
        let haloAlpha = dClamp((0.20 + 0.22 * energy + 0.12 * dSin(t * 16.0)) * g.auraIntensity, 0.14, 0.54)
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

    // Main Goku sprite with dynamic ki glow
    c.setShadow(blur: rect.height * (0.028 + 0.020 * energy), color: withAlpha(g.primary, 0.74 + 0.24 * dMin(1.0, energy)))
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

    // Subtle pulsing energy highlight pass directly over Goku at high ki / nitro
    let highlightAlpha = g.isNimbus ? 0.0 : dClamp(0.06 + 0.12 * f.state.kiNorm + 0.26 * nitro + 0.05 * dSin(t * 14.0), 0.0, 0.42)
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

    // Soft bottom blend into ground ki vortex
    let fadeH = mHy(m, 18.0)
    let fade = DashRect(x: f.stage.workRect.x, y: f.bottomRail.minY - fadeH, width: f.stage.workRect.width, height: fadeH)
    c.fillLinearGradient(rect: fade, x1: 0.0, y1: fade.minY, x2: 0.0, y2: fade.maxY,
                         colors: [withAlpha(gokuNight, 0.0), withAlpha(gokuNight, 0.84)])
    c.restore()
}

private func gokuAuraFront(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let m = f.ctx.metrics
    let t = f.ctx.now
    let energy = dClamp(0.55 + 0.45 * f.state.kiNorm + 0.35 * f.ctx.fx.nitroMix, 0.0, 1.35)

    // Rising ki embers in front of Goku
    if !g.isNimbus {
        let sparkCount = g.index >= 4 ? 16 : 10
        for i in 0..<sparkCount {
            let rise = dRem(t * (0.58 + 0.14 * toDouble(g.index)) + hashUnit(i, 71), 1.0)
            let sx = rect.midX + (hashUnit(i, 23) - 0.5) * rect.width * 1.06 + mPx(m, 12.0) * dSin(rise * 3.0 * DASH_PI + toDouble(i))
            let sy = rect.maxY - rise * rect.height * 0.98
            let a = dSin(rise * DASH_PI) * 0.86 * dMin(1.0, energy)
            let r = mPx(m, 1.8 + 2.6 * hashUnit(i, 37))
            let col = i % 3 == 0 ? g.coreWhite : g.secondary
            c.fillCircle(cx: sx, cy: sy, radius: r, color: withAlpha(col, a))
        }
    }

    // Gravity-defying levitating pebbles rising around Goku (SSJ2+)
    if g.hasDebris {
        for i in 0..<8 {
            let rise = dRem(t * (0.28 + 0.06 * hashUnit(i, 19)) + hashUnit(i, 59), 1.0)
            let side = i % 2 == 0 ? -1.0 : 1.0
            let rx = rect.midX + side * rect.width * (0.34 + 0.26 * hashUnit(i, 47)) + mPx(m, 4.0) * dSin(t * 5.0 + toDouble(i))
            let ry = rect.maxY - mHy(m, 10.0) - rise * rect.height * 0.65
            let sz = mPx(m, 3.2 + 3.4 * hashUnit(i, 13))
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

    // Crackling blue-white electric lightning bolts (SSJ2 & SSJ3)
    if g.hasLightning {
        for i in 0..<7 {
            let phase = dRem(t * 3.6 + toDouble(i) * 0.29, 1.0)
            let flash = smoothstep(phase / 0.12) * (1.0 - smoothstep((phase - 0.15) / 0.30))
            if flash > 0.04 {
                let side = i % 2 == 0 ? -1.0 : 1.0
                let startX = rect.midX + side * rect.width * (0.14 + 0.28 * hashUnit(i, 23))
                let startY = rect.minY + rect.height * (0.10 + 0.56 * hashUnit(i, 41))
                let bolt = DashPath()
                bolt.moveTo(startX, startY)
                var px = startX
                var py = startY
                for seg in 1...5 {
                    let s = toDouble(seg)
                    let jitter = (seg % 2 == 0 ? 1.0 : -1.0) * mPx(m, 14.0 + 8.0 * dSin(t * 42.0 + s + toDouble(i)))
                    px += side * mPx(m, 11.0) + jitter * 0.72
                    py += mPx(m, 19.0)
                    bolt.lineTo(px, py)
                }
                let arcColor = g.index == 3 ? rgba(96.0, 165.0, 250.0) : g.secondary
                c.strokePath(path: bolt, color: withAlpha(arcColor, 0.50 * flash * dMin(1.0, energy)), lineWidth: mLine(m, 6.2), join: DashLineJoin.bevel)
                c.strokePath(path: bolt, color: withAlpha(g.coreWhite, 0.96 * flash * dMin(1.0, energy)), lineWidth: mLine(m, 2.0), join: DashLineJoin.bevel)
            }
        }
    }

    // Super Saiyan Blue blazing Kamehameha orb + converging rays
    if g.hasEnergyOrb {
        let orbX = rect.minX + rect.width * 0.34
        let orbY = rect.minY + rect.height * 0.58
        let pulse = 1.0 + 0.22 * dSin(t * 14.0)
        let r = rect.width * 0.22 * pulse
        c.drawRadialGradient(
            cx: orbX, cy: orbY, radius: r,
            colors: [
                rgba(248.0, 254.0, 255.0, 0.94 * dMin(1.0, energy)),
                rgba(56.0, 189.0, 248.0, 0.58 * dMin(1.0, energy)),
                rgba(6.0, 182.0, 212.0, 0.0)
            ],
            locations: [0.0, 0.42, 1.0]
        )
        let rays = DashPath()
        for i in 0..<8 {
            let a = toDouble(i) * DASH_PI / 4.0 + t * 2.8
            let outer = r * (1.25 + 0.35 * dSin(t * 9.0 + toDouble(i)))
            gokuStreak(rays, orbX + outer * dCos(a), orbY + outer * dSin(a),
                       -outer * 0.72 * dCos(a), -outer * 0.72 * dSin(a), mPx(m, 2.4))
        }
        c.fillPath(path: rays, color: rgba(224.0, 248.0, 255.0, 0.80))
    }

    // Ultra Instinct silver-violet stardust galaxy motes
    if g.hasStardust {
        for i in 0..<26 {
            let rise = dRem(t * 0.42 + hashUnit(i, 53), 1.0)
            let sx = rect.midX + (hashUnit(i, 19) - 0.5) * rect.width * 1.14 + mPx(m, 14.0) * dSin(rise * 2.5 * DASH_PI + toDouble(i))
            let sy = rect.maxY - rise * rect.height * 1.02
            let alpha = dSin(rise * DASH_PI) * (0.58 + 0.42 * dMin(1.0, energy))
            let rad = mPx(m, 1.8 + 3.0 * hashUnit(i, 29))
            let col = i % 3 == 0 ? g.secondary : g.coreWhite
            c.fillCircle(cx: sx, cy: sy, radius: rad, color: withAlpha(col, alpha))
        }
    }
}

// ============================================================================
// 4. LEFT WING: SCOUTER SPEED & BATTLE POWER VISOR (Original Chamfered Glass HUD)
// ============================================================================
private func gokuLeftScouterWing(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect) {
    let m = f.ctx.metrics
    let ki = dClamp(f.state.kiNorm, 0.0, 1.0)
    let compact = box.height < mHy(m, 220.0)

    // Chamfered Scouter visor glass card centered vertically in the left wing
    let cardH = compact ? box.height : dMin(box.height * 0.84, mHy(m, 296.0))
    let cardY = box.midY - cardH * 0.5
    let card = DashRect(x: box.x, y: cardY, width: box.width, height: cardH)
    let cut = mPx(m, 16.0)
    let shell = gokuChamferPath(card, cut)

    c.fillPath(path: shell, color: gokuGlassDark)
    c.strokePath(path: shell, color: withAlpha(g.primary, 0.55), lineWidth: mLine(m, 1.6))

    // Glowing Scouter accent bar along left edge
    c.fillRect(
        rect: DashRect(x: card.minX, y: card.minY + cut, width: mWx(m, 3.5), height: card.height - cut * 2.0),
        color: g.primary
    )

    let innerX = card.minX + mWx(m, 16.0)
    let innerMaxX = card.maxX - mWx(m, 14.0)

    // Header: Scouter triangular target marker + live Battle Power (战斗力)
    let bp = dLerp(g.bpBase, g.bpPeak, dClamp(0.25 + 0.75 * ki, 0.0, 1.0))
    let bpText = bp >= 1000000.0 ? "\(fmt1(bp / 10000.0))万" : fmt0(bp)
    let headerY = card.minY + mHy(m, compact ? 18.0 : 24.0)

    let tri = DashPath()
    let ts = mPx(m, 5.5)
    tri.moveTo(innerX, headerY - ts)
    tri.lineTo(innerX + ts * 1.4, headerY)
    tri.lineTo(innerX, headerY + ts)
    tri.close()
    c.fillPath(path: tri, color: g.secondary)

    gokuLabel(c, "SCOUTER", innerX + ts * 2.2, headerY, mSp(m, compact ? 12.0 : 13.5), withAlpha(g.primary, 0.92))
    gokuLabel(c, "战力 \(bpText)", innerMaxX, headerY, mSp(m, compact ? 13.5 : 15.5), g.secondary, DashTextAlign.right)

    // Subtle Scouter divider line
    let divY = headerY + mHy(m, compact ? 14.0 : 18.0)
    c.drawLine(x1: innerX, y1: divY, x2: innerMaxX, y2: divY, color: withAlpha(g.primary, 0.25), width: mLine(m, 1.0))

    // Giant kinetic Speed digits
    let speed = fmt0(dMax(0.0, f.ctx.s.speedKmh))
    let speedCenterY = compact ? (card.midY + mHy(m, 4.0)) : (card.minY + card.height * 0.48)
    let basePt = compact ? 74.0 : (strLen(speed) >= 3 ? 98.0 : 116.0)
    let pt = dMin(mSp(m, basePt), dMin(card.height * 0.52, (card.width - mWx(m, 24.0)) / (0.68 * toDouble(strLen(speed)))))

    c.save()
    c.translate(dx: card.midX, dy: speedCenterY)
    c.scale(sx: strLen(speed) >= 3 ? 0.94 : 1.04, sy: 1.0)
    if g.index >= 4 {
        let shift = mPx(m, 2.8)
        c.drawText(text: speed, x: -shift, y: 0.0, size: pt, weight: DashFontWeight.heavy,
                   color: withAlpha(g.danger, 0.48), align: DashTextAlign.center, monoDigits: true)
        c.drawText(text: speed, x: shift, y: 0.0, size: pt, weight: DashFontWeight.heavy,
                   color: withAlpha(g.secondary, 0.48), align: DashTextAlign.center, monoDigits: true)
    }
    c.drawText(text: speed, x: 0.0, y: 0.0, size: pt, weight: DashFontWeight.heavy, color: g.coreWhite,
               align: DashTextAlign.center, monoDigits: true, glowColor: withAlpha(g.primary, 0.82))
    c.restore()

    // Bottom Scouter Telemetry Row: km/h + Power (W / G) + Regen status
    let subY = card.maxY - mHy(m, compact ? 18.0 : 48.0)
    let regen = f.ctx.fx.loadRegenFrac > f.ctx.fx.loadOutFrac
    let loadAccent = regen ? gokuSenzuGreen : g.primary
    let mix = f.ctx.fx.powerMix
    let watts = f.ctx.s.vehiclePowerWatts ?? f.ctx.fx.lastValidPowerWatts
    let valText = mix >= 0.5 ? "\(fmt0(watts))W" : "\(fmtSigned2(f.ctx.s.longitudinalG))G"

    gokuLabel(c, "km/h", innerX, subY, mSp(m, compact ? 15.0 : 17.5), withAlpha(g.coreWhite, 0.78))
    gokuLabel(c, valText, innerMaxX, subY, mSp(m, compact ? 17.0 : 21.0),
              withAlpha(loadAccent, dMax(0.25, dAbs(2.0 * mix - 1.0))), DashTextAlign.right)

    // Mini Ki waveform bar inside Scouter bottom (when full height)
    if !compact {
        let barY = card.maxY - mHy(m, 22.0)
        let barW = innerMaxX - innerX
        let barH = mHy(m, 8.0)
        let barRect = DashRect(x: innerX, y: barY, width: barW, height: barH)
        let track = DashPath()
        track.addRoundedRect(barRect, barH * 0.5)
        c.fillPath(path: track, color: withAlpha(loadAccent, 0.16))

        let fillW = dMax(barH, barW * dClamp(ki, 0.04, 1.0))
        let fillRect = DashRect(x: innerX, y: barY, width: fillW, height: barH)
        let fillPath = DashPath()
        fillPath.addRoundedRect(fillRect, barH * 0.5)
        c.save()
        c.clipPath(path: fillPath)
        c.fillLinearGradient(
            rect: fillRect, x1: fillRect.minX, y1: fillRect.midY, x2: fillRect.maxX, y2: fillRect.midY,
            colors: [loadAccent, g.secondary, g.coreWhite],
            locations: [0.0, 0.75, 1.0]
        )
        c.restore()
    }
}

// ============================================================================
// 5. RIGHT WING: CAPSULE CORP DRAGON RADAR + ENERGY CORE (100% Original DB HUD)
// ============================================================================
private func gokuRightRadarWing(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect) {
    let ctx = f.ctx
    let m = ctx.metrics
    let compact = box.height < mHy(m, 220.0)
    let gap = mHy(m, 10.0)

    if compact {
        // Compact mode when nav map shares this side: show Capsule Battery Core cleanly
        gokuCapsuleBatteryCard(c, f, g, box, true)
        return
    }

    // Upper 54%: Iconic Capsule Corp Dragon Radar (龙珠雷达) — or Turn Nav Radar in simple/compact nav mode
    let radarH = box.height * 0.54
    let radarBox = DashRect(x: box.x, y: box.y, width: box.width, height: radarH)
    gokuDragonRadarWidget(c, f, g, radarBox)

    // Lower 46%: Capsule Corp Battery & Range Core
    let batBox = DashRect(x: box.x, y: radarBox.maxY + gap, width: box.width, height: box.maxY - radarBox.maxY - gap)
    gokuCapsuleBatteryCard(c, f, g, batBox, false)
}

private func gokuDragonRadarWidget(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect) {
    let ctx = f.ctx
    let m = ctx.metrics
    let t = ctx.now
    let nav = ctx.effectiveNav
    let simpleNav = (m.isCompactScreen || nav.simpleMode) && ctx.signals.isNavActive

    let dishR = dMin(box.width * 0.44, box.height * 0.46)
    let cx = box.midX
    let cy = box.midY + mHy(m, 4.0)

    // Outer Capsule Corp metallic bezel
    c.drawRadialGradient(
        cx: cx, cy: cy, radius: dishR * 1.12,
        colors: [
            rgba(8.0, 32.0, 24.0, 0.88),
            rgba(6.0, 22.0, 18.0, 0.92),
            rgba(4.0, 12.0, 14.0, 0.95)
        ],
        locations: [0.0, 0.78, 1.0]
    )
    c.drawArc(cx: cx, cy: cy, radius: dishR, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(g.primary, 0.78), lineWidth: mLine(m, 2.6), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: dishR * 1.07, startDeg: -60.0, endDeg: 60.0,
              color: withAlpha(g.secondary, 0.45), lineWidth: mLine(m, 1.8), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: dishR * 1.07, startDeg: 120.0, endDeg: 240.0,
              color: withAlpha(g.secondary, 0.45), lineWidth: mLine(m, 1.8), cap: DashLineCap.round)

    // Top Capsule button nub on the Dragon Radar
    let nubW = dishR * 0.28
    let nubH = mHy(m, 7.0)
    let nub = DashPath()
    nub.addRoundedRect(DashRect(x: cx - nubW * 0.5, y: cy - dishR - nubH * 0.85, width: nubW, height: nubH), nubH * 0.4)
    c.fillPath(path: nub, color: withAlpha(g.primary, 0.85))

    // Clip inside circular radar glass
    let clipCircle = DashPath()
    clipCircle.addRoundedRect(DashRect(x: cx - dishR, y: cy - dishR, width: dishR * 2.0, height: dishR * 2.0), dishR)
    c.save()
    c.clipPath(path: clipCircle)

    // Classic Dragon Radar orthogonal green grid
    let gridColor = withAlpha(gokuRadarGreen, 0.24)
    let step = dishR * 0.36
    for i in -3...3 {
        let d = toDouble(i) * step
        c.drawLine(x1: cx + d, y1: cy - dishR, x2: cx + d, y2: cy + dishR, color: gridColor, width: mLine(m, 1.0))
        c.drawLine(x1: cx - dishR, y1: cy + d, x2: cx + dishR, y2: cy + d, color: gridColor, width: mLine(m, 1.0))
    }
    c.drawArc(cx: cx, cy: cy, radius: dishR * 0.38, startDeg: 0.0, endDeg: 360.0, color: withAlpha(gokuRadarGreen, 0.28), lineWidth: mLine(m, 1.0), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: dishR * 0.74, startDeg: 0.0, endDeg: 360.0, color: withAlpha(gokuRadarGreen, 0.22), lineWidth: mLine(m, 1.0), cap: DashLineCap.round)

    if simpleNav {
        // Smart mode: Dragon Radar transforms into Turn-by-Turn Navigation Radar!
        let glyphScale = dishR * 0.036
        drawNavTurnGlyph(canvas: c, cx: cx, cy: cy - dishR * 0.16, scale: glyphScale, maneuver: nav.maneuver, color: g.coreWhite)
        let distance = nav.maneuver == NavigationManeuver.arrive ? nav.remainingDistanceMeters : nav.nextTurnDistanceMeters
        if distance > 0.0 {
            let value = distance >= 1000.0 ? "\(fmt1(distance / 1000.0)) km" : "\(fmt0(distance)) m"
            gokuLabel(c, value, cx, cy + dishR * 0.44, dMin(mSp(m, 20.0), dishR * 0.34), g.secondary, DashTextAlign.center)
        }
    } else {
        // Expanding circular radar ping wave
        let ping = dRem(t * 0.65, 1.0)
        c.drawArc(cx: cx, cy: cy, radius: dishR * ping, startDeg: 0.0, endDeg: 360.0,
                  color: withAlpha(gokuRadarGreen, (1.0 - ping) * 0.55), lineWidth: mLine(m, 1.8), cap: DashLineCap.round)

        // Rotating radar scanner needle
        let sweepA = t * 1.85
        c.drawLine(x1: cx, y1: cy, x2: cx + dishR * dCos(sweepA), y2: cy + dishR * dSin(sweepA),
                   color: withAlpha(gokuRadarGreen, 0.65), width: mLine(m, 1.6))

        // Center red Dragon Radar self-pointer triangle
        let ptr = DashPath()
        let ps = dishR * 0.11
        ptr.moveTo(cx, cy - ps * 1.15)
        ptr.lineTo(cx + ps * 0.85, cy + ps * 0.85)
        ptr.lineTo(cx, cy + ps * 0.45)
        ptr.lineTo(cx - ps * 0.85, cy + ps * 0.85)
        ptr.close()
        c.fillPath(path: ptr, color: gokuRed)

        // 7 pulsing golden Dragon Ball blips (lit count reflects current Goku stage: 1..7)
        let litCount = g.index == 7 ? 7 : iClamp(g.index + 1, 1, 7)
        for i in 0..<7 {
            let bx = cx + gokuRadarBlipsX[i] * dishR
            let by = cy + gokuRadarBlipsY[i] * dishR
            let lit = i < litCount
            let pulse = 0.65 + 0.35 * dSin(t * 5.2 + toDouble(i) * 0.9)
            let br = mPx(m, lit ? 4.4 : 2.6)
            if lit {
                c.drawRadialGlow(cx: bx, cy: by, radius: br * 3.0,
                                 innerColor: withAlpha(gokuDragonGold, 0.78 * pulse),
                                 outerColor: withAlpha(gokuDragonGold, 0.0))
                c.fillCircle(cx: bx, cy: by, radius: br, color: withAlpha(gokuDragonGold, 0.96))
            } else {
                c.fillCircle(cx: bx, cy: by, radius: br, color: withAlpha(gokuRadarGreen, 0.32))
            }
        }
    }
    c.restore()

    // Subtle label below the dish
    let capText = simpleNav ? "RADAR NAV" : "龙珠雷达 · \(g.index == 7 ? 7 : g.index + 1)★"
    gokuLabel(c, capText, cx, cy + dishR + mHy(m, 11.0), mSp(m, 11.5), withAlpha(g.secondary, 0.88), DashTextAlign.center)
}

private func gokuCapsuleBatteryCard(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect, _ compact: Bool) {
    let ctx = f.ctx
    let m = ctx.metrics
    guard ctx.signals.hasVehicleBattery || ctx.battery.voltageText != nil else { return }

    let cut = mPx(m, 14.0)
    let shell = gokuChamferPath(box, cut)
    c.fillPath(path: shell, color: gokuGlassDark)
    c.strokePath(path: shell, color: withAlpha(g.secondary, 0.48), lineWidth: mLine(m, 1.5))

    // Glowing right accent stripe (mirrors left Scouter visor)
    c.fillRect(
        rect: DashRect(x: box.maxX - mWx(m, 3.5), y: box.minY + cut, width: mWx(m, 3.5), height: box.height - cut * 2.0),
        color: g.secondary
    )

    let padL = box.minX + mWx(m, 14.0)
    let padR = box.maxX - mWx(m, 16.0)
    let h = box.height

    // Top Capsule Corp badge
    gokuLabel(c, "CAPSULE CORP", padL, box.minY + mHy(m, compact ? 16.0 : 19.0),
              mSp(m, 11.5), withAlpha(g.primary, 0.90))

    let hasPct = ctx.battery.percent != nil
    let main = hasPct ? ctx.battery.percentText : (ctx.battery.voltageText ?? "")
    let pt = dMin(dMin(mSp(m, compact ? 52.0 : 60.0), h * 0.44), (padR - padL) / (0.62 * toDouble(iMax(1, strLen(main)))))
    c.drawText(text: main, x: padR, y: box.minY + h * (compact ? 0.50 : 0.46), size: pt, weight: DashFontWeight.heavy,
               color: g.coreWhite, align: DashTextAlign.right, monoDigits: true, glowColor: withAlpha(g.secondary, 0.72))

    // Voltage + Range row
    let infoY = box.minY + h * (compact ? 0.80 : 0.73)
    let infoPt = dMin(mSp(m, 16.5), (padR - padL) * 0.088)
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

    // 7-Capsule Pill Battery Bar at bottom
    if let pct = ctx.battery.percent {
        let cells = 7
        let totalW = padR - padL
        let step = totalW / toDouble(cells)
        let pillH = mHy(m, compact ? 7.0 : 8.5)
        let pillY = box.maxY - mHy(m, compact ? 13.0 : 16.0)
        let litCells = roundInt(toDouble(pct) * toDouble(cells) / 100.0)
        for i in 0..<cells {
            let pr = DashRect(x: padL + step * toDouble(i) + step * 0.07, y: pillY, width: step * 0.84, height: pillH)
            let p = DashPath()
            p.addRoundedRect(pr, pillH * 0.48)
            let col = i == 0 ? g.danger : (i < 5 ? g.primary : g.secondary)
            c.fillPath(path: p, color: i < litCells ? withAlpha(col, 0.96) : withAlpha(g.primary, 0.16))
        }
    }
}

// ============================================================================
// 6. TOP FLOATING SCOUTER STATUS HEADER (Clock + Form Badge | Weather + Trip + Tires)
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

private func gokuTopScouterBar(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let ctx = f.ctx
    let m = ctx.metrics
    let bar = f.topBar

    // Subtle translucent Scouter top strip with bottom ki hairline
    c.fillLinearGradient(
        rect: bar, x1: 0.0, y1: bar.minY, x2: 0.0, y2: bar.maxY,
        colors: [rgba(4.0, 7.0, 16.0, 0.88), rgba(4.0, 7.0, 16.0, 0.42)],
        locations: [0.0, 1.0]
    )
    c.drawLine(x1: bar.minX, y1: bar.maxY, x2: bar.maxX, y2: bar.maxY, color: withAlpha(g.primary, 0.34), width: mLine(m, 1.4))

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

    // LEFT: Clock + 4-Star Dragon Ball + Active Form Pill
    let clockPt = mSp(m, 19.0)
    gokuLabel(c, snapshotClockText(ctx.s), left, cy, clockPt, g.coreWhite)
    var lx = left + clockPt * 2.85 + mWx(m, 10.0)

    let orbR = mPx(m, 7.5)
    gokuDragonBallOrb(c, lx + orbR, cy, orbR, 4, true, g.primary, 1.0)
    lx += orbR * 2.5

    let formText = "\(g.cnTitle) · \(g.code)"
    gokuLabel(c, formText, lx, cy, mSp(m, 15.5), g.secondary)

    // RIGHT: Weather + Trip + Tire Pressure (drawn right-to-left cleanly)
    var rx = right
    let weather = ctx.s.weather
    if weather.hasData {
        if let deg = weather.temperatureC {
            let tempTxt = "\(fmt0(deg))°C"
            let pt = mSp(m, 17.5)
            gokuLabel(c, tempTxt, rx, cy, pt, g.coreWhite, DashTextAlign.right)
            rx -= pt * (0.62 * toDouble(strLen(tempTxt))) + mWx(m, 6.0)
        }
        let iconSz = mSp(m, 17.0)
        c.save()
        c.translate(dx: rx - iconSz * 0.55, dy: cy)
        c.scale(sx: iconSz / 20.0, sy: iconSz / 20.0)
        c.strokePath(path: gokuWeatherIcon(weather.conditionText), color: g.secondary, lineWidth: 2.1,
                     cap: DashLineCap.round, join: DashLineJoin.round)
        c.restore()
        rx -= iconSz * 1.25 + mWx(m, 10.0)
    }

    // Trip distance
    let tripTxt = "TRIP \(fmt1(ctx.s.displayedTripDistanceKm))km"
    let tripPt = mSp(m, 15.5)
    gokuLabel(c, tripTxt, rx, cy, tripPt, withAlpha(g.coreWhite, 0.88), DashTextAlign.right)
    rx -= tripPt * (0.58 * toDouble(strLen(tripTxt))) + mWx(m, 12.0)

    // Tire pressure (if available & space permits)
    let tires = ctx.s.tirePressure
    if hasPriorityTirePressure(ctx) && tires.hasSamples && (rx - lx) > mWx(m, 200.0) {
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
            gokuLabel(c, tireStr, rx, cy, mSp(m, 15.0), tCol, DashTextAlign.right)
        }
    }
}

// ============================================================================
// 7. BOTTOM CENTER-OUT KAMEHAMEHA KI SURGE RAIL + 8-FORM EVOLUTION TRACK
// ============================================================================
private func gokuBottomKamehamehaRail(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let m = f.ctx.metrics
    let t = f.ctx.now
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
    let midX = left + w * 0.5

    // Center-Out Kamehameha Ki Energy Bar (radiates outward from Goku's feet!)
    let barH = mHy(m, 10.0)
    let barY = rail.minY + mHy(m, 6.0)
    let trackRect = DashRect(x: left, y: barY, width: w, height: barH)
    let trackPath = DashPath()
    trackPath.addRoundedRect(trackRect, barH * 0.5)
    c.fillPath(path: trackPath, color: withAlpha(beamColor, 0.16))
    c.strokePath(path: trackPath, color: withAlpha(beamColor, 0.42), lineWidth: mLine(m, 1.0))

    let halfSpan = dMax(barH * 1.2, (w * 0.5) * dClamp(0.08 + 0.92 * ki, 0.08, 1.0))
    let beamRect = DashRect(x: midX - halfSpan, y: barY, width: halfSpan * 2.0, height: barH)
    let beamPath = DashPath()
    beamPath.addRoundedRect(beamRect, barH * 0.5)
    c.save()
    c.clipPath(path: beamPath)
    c.fillLinearGradient(
        rect: beamRect, x1: beamRect.minX, y1: beamRect.midY, x2: beamRect.maxX, y2: beamRect.midY,
        colors: [beamColor, g.secondary, g.coreWhite, g.secondary, beamColor],
        locations: [0.0, 0.30, 0.50, 0.70, 1.0]
    )
    // Twin outward-traveling Ki pulses from center
    let pulse = dRem(t * 1.15, 1.0)
    let offset = pulse * halfSpan
    c.drawRadialGlow(cx: midX - offset, cy: beamRect.midY, radius: barH * 2.0,
                     innerColor: withAlpha(g.coreWhite, 0.85), outerColor: withAlpha(g.coreWhite, 0.0))
    c.drawRadialGlow(cx: midX + offset, cy: beamRect.midY, radius: barH * 2.0,
                     innerColor: withAlpha(g.coreWhite, 0.85), outerColor: withAlpha(g.coreWhite, 0.0))
    c.restore()

    // Central Kamehameha ignition core orb directly beneath Goku
    c.drawRadialGlow(cx: midX, cy: barY + barH * 0.5, radius: mPx(m, 16.0),
                     innerColor: withAlpha(g.coreWhite, 0.92), outerColor: withAlpha(beamColor, 0.0))

    // 8-Form Evolution Track directly below the Ki bar (小时候 -> 极意)
    let trackY = barY + barH + mHy(m, 16.0)
    let step = w / 8.0
    for i in 0..<8 {
        let st = gokuStages[i]
        let sx = left + step * (toDouble(i) + 0.5)
        let isActive = i == g.index
        let isPast = i < g.index

        if isActive {
            let pillW = step * 0.90
            let pillH = mHy(m, 20.0)
            let pr = DashRect(x: sx - pillW * 0.5, y: trackY - pillH * 0.5, width: pillW, height: pillH)
            let pp = DashPath()
            pp.addRoundedRect(pr, pillH * 0.45)
            c.fillPath(path: pp, color: withAlpha(g.primary, 0.28))
            c.strokePath(path: pp, color: g.primary, lineWidth: mLine(m, 1.4))
            gokuLabel(c, st.shortCn, sx, trackY, mSp(m, 12.5), g.coreWhite, DashTextAlign.center)
        } else {
            let col = isPast ? withAlpha(gokuDragonGold, 0.82) : withAlpha(g.coreWhite, 0.34)
            gokuLabel(c, st.shortCn, sx, trackY, mSp(m, 11.5), col, DashTextAlign.center)
        }
    }
}

// ============================================================================
// 8. TRANSFORMATION BURST FLASH
// ============================================================================
private func gokuTransitionFlash(_ c: DashCanvas, _ f: GokuFrame, _ old: GokuStagePalette,
                                 _ new: GokuStagePalette, _ portrait: DashRect, _ p: Double) {
    let m = f.ctx.metrics
    let cx = portrait.midX
    let cy = portrait.midY
    let flashPeak = 0.32
    let flashEnv = p < flashPeak
        ? smoothstep(p / flashPeak)
        : 1.0 - smoothstep((p - flashPeak) / (1.0 - flashPeak))

    let wave = gokuQuartOut(p)
    let ringR = mPx(m, 34.0) + gokuDistance(f.screen.width, f.screen.height) * 0.58 * wave
    c.drawArc(cx: cx, cy: cy, radius: ringR, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(new.primary, 0.64 * (1.0 - p)), lineWidth: mLine(m, 14.0 * (1.0 - p * 0.65)), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: ringR * 0.84, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(new.coreWhite, 0.86 * (1.0 - p)), lineWidth: mLine(m, 3.6), cap: DashLineCap.round)

    c.drawRadialGradient(
        cx: cx, cy: cy, radius: mPx(m, 280.0 + 180.0 * wave),
        colors: [
            withAlpha(new.coreWhite, 0.90 * flashEnv),
            withAlpha(new.primary, 0.54 * flashEnv),
            withAlpha(new.primary, 0.0)
        ],
        locations: [0.0, 0.45, 1.0]
    )

    let streaks = DashPath()
    for i in 0..<18 {
        let a = toDouble(i) * 2.0 * DASH_PI / 18.0 + 0.19 * toDouble(new.index)
        let innerR = mPx(m, 36.0 + 190.0 * wave)
        let len = mPx(m, 75.0 + 65.0 * hashUnit(i, 61)) * (1.0 - p * 0.4)
        gokuStreak(streaks, cx + innerR * dCos(a), cy + innerR * dSin(a), len * dCos(a), len * dSin(a), mPx(m, 3.0))
    }
    c.fillPath(path: streaks, color: withAlpha(new.secondary, 0.80 * flashEnv))

    let titleAlpha = dClamp(dMin(p / 0.18, (1.0 - p) / 0.30), 0.0, 1.0)
    if titleAlpha > 0.02 {
        let bannerY = f.topBar.maxY + mHy(m, 24.0)
        gokuLabel(c, "★ \(new.cnTitle) · \(new.engTag) ★", cx, bannerY, mSp(m, 19.0),
                  withAlpha(new.coreWhite, titleAlpha), DashTextAlign.center)
    }
}
