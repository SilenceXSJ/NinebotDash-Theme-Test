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
// shortTag: 八形态气焰
// subtitle: 孙悟空八大形态 · 随实时功率动态觉醒
// description: 根据电摩实时输出功率在八大经典形态间动态切换：小时候（筋斗云）、长大黑发、超赛1、超赛2、超赛3、超赛神·红、超赛蓝与自在极意。支持迟滞防抖、跨阶瞬切、动能回收惯性、氮气爆发超频与无遮挡角色全屏动态气焰。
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
    let cnTitle: String
    let engTag: String
    let assetName: String
    let threshold: Double
    let primary: DashColor
    let secondary: DashColor
    let danger: DashColor
    let bgGlow: DashColor
    let coreWhite: DashColor
    let powerBadge: String
    let footerStatus: String
    let kiBase: Double
    let portraitH: Double
    let portraitAspect: Double
    let hasLightning: Bool
    let hasEnergyOrb: Bool
    let hasStardust: Bool
    let isNimbus: Bool
}

private let gokuSpriteAspect = 600.0 / 720.0

private let gokuStages: [GokuStagePalette] = [
    GokuStagePalette(
        index: 0, code: "KID", cnTitle: "小 时 候", engTag: "NIMBUS",
        assetName: "goku_stage_1", threshold: 0.00,
        primary: rgba(56.0, 189.0, 248.0), secondary: rgba(250.0, 204.0, 21.0), danger: rgba(251.0, 146.0, 60.0),
        bgGlow: rgba(20.0, 74.0, 118.0), coreWhite: rgba(242.0, 250.0, 255.0),
        powerBadge: "筋斗云巡航 // STANDBY", footerStatus: "SON GOKU // KID NIMBUS",
        kiBase: 0.14, portraitH: 376.0, portraitAspect: gokuSpriteAspect,
        hasLightning: false, hasEnergyOrb: false, hasStardust: false, isNimbus: true
    ),
    GokuStagePalette(
        index: 1, code: "BASE", cnTitle: "长 大 黑 发", engTag: "TURTLE GI",
        assetName: "goku_stage_2", threshold: 0.08,
        primary: rgba(34.0, 197.0, 94.0), secondary: rgba(134.0, 239.0, 172.0), danger: rgba(249.0, 115.0, 22.0),
        bgGlow: rgba(16.0, 82.0, 48.0), coreWhite: rgba(240.0, 255.0, 246.0),
        powerBadge: "常态输出 // BASE", footerStatus: "SON GOKU // BASE FORM",
        kiBase: 0.28, portraitH: 386.0, portraitAspect: gokuSpriteAspect,
        hasLightning: false, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 2, code: "SSJ1", cnTitle: "超 赛 1", engTag: "SUPER SAIYAN",
        assetName: "goku_stage_3", threshold: 0.22,
        primary: rgba(250.0, 204.0, 21.0), secondary: rgba(254.0, 240.0, 138.0), danger: rgba(249.0, 115.0, 22.0),
        bgGlow: rgba(128.0, 92.0, 12.0), coreWhite: rgba(255.0, 252.0, 235.0),
        powerBadge: "黄金气焰 // SSJ 1", footerStatus: "SON GOKU // SUPER SAIYAN",
        kiBase: 0.44, portraitH: 392.0, portraitAspect: gokuSpriteAspect,
        hasLightning: false, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 3, code: "SSJ2", cnTitle: "超 赛 2", engTag: "SPARK AURA",
        assetName: "goku_stage_4", threshold: 0.38,
        primary: rgba(234.0, 179.0, 8.0), secondary: rgba(96.0, 165.0, 250.0), danger: rgba(255.0, 92.0, 56.0),
        bgGlow: rgba(112.0, 78.0, 14.0), coreWhite: rgba(248.0, 252.0, 255.0),
        powerBadge: "电弧激荡 // SSJ 2", footerStatus: "SON GOKU // SUPER SAIYAN 2",
        kiBase: 0.58, portraitH: 394.0, portraitAspect: gokuSpriteAspect,
        hasLightning: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 4, code: "SSJ3", cnTitle: "超 赛 3", engTag: "OVERDRIVE",
        assetName: "goku_stage_5", threshold: 0.54,
        primary: rgba(249.0, 115.0, 22.0), secondary: rgba(253.0, 224.0, 71.0), danger: rgba(239.0, 68.0, 68.0),
        bgGlow: rgba(146.0, 52.0, 12.0), coreWhite: rgba(255.0, 246.0, 228.0),
        powerBadge: "炽烈爆气 // SSJ 3", footerStatus: "SON GOKU // SUPER SAIYAN 3",
        kiBase: 0.72, portraitH: 398.0, portraitAspect: gokuSpriteAspect,
        hasLightning: true, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 5, code: "SSG", cnTitle: "超 赛 神 · 红", engTag: "SAIYAN GOD",
        assetName: "goku_stage_6", threshold: 0.68,
        primary: rgba(220.0, 38.0, 38.0), secondary: rgba(251.0, 113.0, 133.0), danger: rgba(255.0, 184.0, 48.0),
        bgGlow: rgba(138.0, 18.0, 28.0), coreWhite: rgba(255.0, 242.0, 244.0),
        powerBadge: "神之红焰 // SSG RED", footerStatus: "SON GOKU // SUPER SAIYAN GOD",
        kiBase: 0.84, portraitH: 394.0, portraitAspect: gokuSpriteAspect,
        hasLightning: false, hasEnergyOrb: false, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 6, code: "SSB", cnTitle: "超 赛 蓝", engTag: "KAMEHAMEHA",
        assetName: "goku_stage_7", threshold: 0.81,
        primary: rgba(6.0, 182.0, 212.0), secondary: rgba(56.0, 189.0, 248.0), danger: rgba(129.0, 140.0, 248.0),
        bgGlow: rgba(8.0, 96.0, 136.0), coreWhite: rgba(236.0, 252.0, 255.0),
        powerBadge: "神蓝蓄能 // SSB BLUE", footerStatus: "SON GOKU // SUPER SAIYAN BLUE",
        kiBase: 0.93, portraitH: 396.0, portraitAspect: gokuSpriteAspect,
        hasLightning: false, hasEnergyOrb: true, hasStardust: false, isNimbus: false
    ),
    GokuStagePalette(
        index: 7, code: "UI", cnTitle: "自 在 极 意", engTag: "ULTRA INSTINCT",
        assetName: "goku_stage_8", threshold: 0.92,
        primary: rgba(226.0, 232.0, 240.0), secondary: rgba(167.0, 139.0, 250.0), danger: rgba(56.0, 189.0, 248.0),
        bgGlow: rgba(68.0, 52.0, 128.0), coreWhite: rgba(252.0, 253.0, 255.0),
        powerBadge: "极限领域 // ULTRA INSTINCT", footerStatus: "SON GOKU // ULTRA INSTINCT",
        kiBase: 1.00, portraitH: 400.0, portraitAspect: gokuSpriteAspect,
        hasLightning: false, hasEnergyOrb: false, hasStardust: true, isNimbus: false
    )
]

private let gokuBlack = rgba(4.0, 6.0, 10.0)
private let gokuGreen = rgba(24.0, 255.0, 138.0)
private let gokuRed = rgba(255.0, 44.0, 58.0)
private let gokuAmber = rgba(255.0, 154.0, 36.0)
private let gokuTransitionSec = 0.42
private let gokuHoldLockSec = 0.55
private let gokuHysteresis = 0.028

private struct GokuState {
    let activeIndex: Int
    let previousIndex: Int
    let transRemainSec: Double
    let holdSec: Double
    let kiNorm: Double
}

private struct GokuFrame {
    let ctx: DashThemeContext
    let stage: ResponsiveStage
    let screen: DashRect
    let preferredPortraitX: Double
    let portraitLane: DashRect
    let heroY: Double
    let footerY: Double
    let deck: DashRect
    let pocket: DashRect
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

private func gokuPolygon(_ x: Double, _ y: Double, _ radius: Double, _ n: Int, _ angle: Double) -> DashPath {
    let path = DashPath()
    for i in 0..<n {
        let a = angle + toDouble(i) * 2.0 * DASH_PI / toDouble(n)
        let px = x + radius * dCos(a)
        let py = y + radius * dSin(a)
        if i == 0 {
            path.moveTo(px, py)
        } else {
            path.lineTo(px, py)
        }
    }
    path.close()
    return path
}

private func gokuContour(_ xy: [Double], _ closed: Bool = true) -> DashPath {
    let path = DashPath()
    var i = 0
    while i + 1 < xy.count {
        if i == 0 {
            path.moveTo(xy[i], xy[i + 1])
        } else {
            path.lineTo(xy[i], xy[i + 1])
        }
        i += 2
    }
    if closed {
        path.close()
    }
    return path
}

private func gokuStripe(_ c: DashCanvas, _ box: DashRect, _ ink: DashColor, _ pitch: Double, _ scroll: Double) {
    c.save()
    c.clipRect(rect: box)
    let path = DashPath()
    var x = box.minX - box.height - pitch + dRem(scroll, pitch)
    while x < box.maxX + pitch {
        path.moveTo(x, box.maxY)
        path.lineTo(x + box.height, box.minY)
        path.lineTo(x + box.height + pitch * 0.48, box.minY)
        path.lineTo(x + pitch * 0.48, box.maxY)
        path.close()
        x += pitch
    }
    c.fillPath(path: path, color: ink)
    c.restore()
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

private func gokuHoneycomb() -> [DashPath] {
    var layers: [DashPath] = []
    while layers.count < 8 {
        layers.append(DashPath())
    }
    for col in -12...12 {
        for row in -11...11 {
            let x = toDouble(col) * 33.0
            let y = (toDouble(row) + (col % 2 == 0 ? 0.0 : 0.5)) * 38.105
            let falloff = dMax(0.0, 1.0 - gokuDistance(x, y) / 375.0)
            if falloff > 0.0 {
                layers[iClamp(floorInt(8.0 * falloff * falloff), 0, 7)].addPath(gokuPolygon(x, y, 22.0, 6, 0.0))
            }
        }
    }
    return layers
}

private let gokuCells = gokuHoneycomb()

// Pack (activeStage, prevStage, transRemainMs, holdMs) into reactiveFX.ambientPhase so
// each renderer instance (live dashboard vs gallery preview) keeps independent state.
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
    // Hysteresis prevents rapid flicker when hovering near a power boundary.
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
    let left = stage.navDockedLeft
    let footerY = work.maxY - mHy(m, 62.0)
    let panelH = footerY - work.minY
    let deckW = work.width * 0.318
    let pad = mWx(m, 24.0)
    let deckX = left ? work.minX + pad : work.maxX - pad - deckW
    let deck = DashRect(x: deckX, y: work.minY, width: deckW, height: panelH)
    let pocketW = work.width * 0.229
    let pocketX = left ? work.maxX - pad - pocketW : work.minX + pad
    var pocketTop = work.minY + panelH * 0.63
    var pocketEnd = footerY - mHy(m, 8.0)
    let preferredX = work.midX + (left ? mWx(m, 56.0) : -mWx(m, 56.0))
    let portraitMinX = left ? deck.maxX : pocketX + pocketW
    let portraitMaxX = left ? pocketX : deck.minX
    var lane = DashRect(x: portraitMinX, y: work.minY, width: portraitMaxX - portraitMinX, height: work.height)
    if let fk = ctx.screen.floatingKeepout {
        lane = gokuAvoidOverlay(lane, fk)
        if ctx.screen.floatingAnchor == KeepoutAnchor.topLeft || ctx.screen.floatingAnchor == KeepoutAnchor.topRight {
            pocketTop = dMax(pocketTop, fk.maxY + mHy(m, 12.0))
        } else if ctx.screen.floatingAnchor == KeepoutAnchor.bottomRight || ctx.screen.floatingAnchor == KeepoutAnchor.bottomLeft {
            pocketTop = work.minY + mHy(m, 24.0)
            pocketEnd = dMin(pocketEnd, fk.minY - mHy(m, 12.0))
        }
    }
    for mask in ctx.screen.extraKeepouts {
        lane = gokuAvoidOverlay(lane, mask)
    }
    let margin = mPx(m, 6.0)
    let nav = ctx.effectiveNav
    let mapMode = !m.isCompactScreen && !nav.simpleMode && nav.status == NavigationStatus.navigating
    let pocket = DashRect(x: pocketX, y: pocketTop, width: pocketW, height: dMin(mHy(m, 126.0), pocketEnd - pocketTop))
    return GokuFrame(
        ctx: ctx,
        stage: stage,
        screen: DashRect(x: 0.0, y: 0.0, width: ctx.screen.width, height: ctx.screen.height),
        preferredPortraitX: preferredX,
        portraitLane: lane.insetBy(dx: margin, dy: margin),
        heroY: work.minY + panelH * 0.505,
        footerY: footerY,
        deck: deck,
        pocket: pocket,
        mapMix: mapMode ? stage.navMixEase : 0.0,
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
    let displayStage = changing && transP < 0.34 ? previous : current

    var shakeX = 0.0
    var shakeY = 0.0
    var zoom = 1.0
    if changing {
        let up = state.activeIndex > state.previousIndex
        let powerAmp = up ? 1.0 : 0.45
        let settle = gokuQuartOut(dClamp((transP - 0.34) / 0.66, 0.0, 1.0))
        zoom = transP < 0.34 ? dLerp(1.0, 1.04, transP / 0.34) : dLerp(1.09, 1.0, settle)
        let shakeDecay = (1.0 - transP) * (1.0 - transP) * powerAmp
        let amp = mPx(ctx.metrics, 6.2) * shakeDecay
        shakeX = amp * dSin(ctx.now * 108.0)
        shakeY = amp * dCos(ctx.now * 124.0)
    } else if displayStage.index >= 4 && state.kiNorm > 0.65 {
        let hum = mPx(ctx.metrics, 0.75) * smoothstep((state.kiNorm - 0.65) / 0.35)
        shakeX = hum * dSin(ctx.now * 46.0)
        shakeY = hum * dCos(ctx.now * 53.0)
    }

    let portrait = gokuPortraitRect(frame, displayStage, zoom)
    canvas.save()
    canvas.translate(dx: shakeX, dy: shakeY)
    gokuBackdrop(canvas, frame, displayStage, portrait)
    canvas.restore()

    canvas.save()
    canvas.clipOutKeepouts()
    canvas.save()
    canvas.translate(dx: shakeX, dy: shakeY)
    gokuWatermark(canvas, frame, displayStage, portrait.midX)
    gokuAuraBack(canvas, frame, displayStage, portrait)
    gokuPortrait(canvas, frame, displayStage, portrait)
    gokuAuraFront(canvas, frame, displayStage, portrait)
    canvas.restore()

    let dock = frame.stage.navSlot.rect
    if frame.mapMix > 0.015 {
        let visible = DashRect(x: dock.x, y: dock.y, width: dock.width, height: dock.height * frame.mapMix)
        let slot = SlotPlacement(rect: visible, alpha: frame.mapMix, scale: frame.stage.navSlot.scale)
        let pal = DashThemePalette(
            isDark: true, bgPrimary: gokuBlack, surfaceFill: displayStage.bgGlow, surfaceStroke: displayStage.primary,
            trackFill: displayStage.bgGlow, textPrimary: displayStage.coreWhite, textSecondary: displayStage.secondary,
            textMuted: displayStage.primary, accentPrimary: displayStage.primary, accentSecondary: displayStage.secondary,
            accentWarn: gokuAmber, accentDanger: gokuRed, accentRegen: gokuGreen
        )
        drawNavViewportWidget(canvas: canvas, slot: slot, slideOffsetX: frame.stage.navSlideOffsetX,
                              ctx: frame.ctx, pal: pal, frameStyle: NavFrameStyle.seamlessVignette)
    }

    let deckTop = dLerp(frame.deck.y, dock.maxY + mHy(ctx.metrics, 5.0), frame.mapMix)
    let deck = DashRect(x: frame.deck.x, y: deckTop, width: frame.deck.width, height: frame.footerY - deckTop)
    gokuDriveDeck(canvas, frame, displayStage, deck)
    gokuPocket(canvas, frame, displayStage)
    gokuFooter(canvas, frame, displayStage)

    if changing {
        gokuTransitionFlash(canvas, frame, previous, current, portrait, transP)
    }
    canvas.restore()
}

private func gokuPortraitRect(_ f: GokuFrame, _ g: GokuStagePalette, _ zoom: Double) -> DashRect {
    let m = f.ctx.metrics
    let lane = f.portraitLane
    let t = f.ctx.now
    let floatAmp = g.isNimbus ? mHy(m, 5.2) : mHy(m, 2.2)
    let floatFreq = g.isNimbus ? 1.85 : (2.1 + 0.35 * toDouble(g.index))
    let bob = floatAmp * dSin(t * floatFreq)
    let bottom = dMin(f.footerY - floatAmp, lane.maxY - floatAmp)
    let fitHeight = dMin(lane.width / g.portraitAspect, bottom - floatAmp - lane.minY)
    let height = dMax(0.0, dMin(mHy(m, g.portraitH) * zoom, fitHeight))
    let width = height * g.portraitAspect
    let x = dClamp(f.preferredPortraitX - width * 0.5, lane.minX, lane.maxX - width)
    let y = bottom + bob - height
    return DashRect(x: x, y: y, width: width, height: height)
}

private func gokuBackdrop(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ portrait: DashRect) {
    let m = f.ctx.metrics
    let t = f.ctx.now
    let w = f.screen.width
    let h = f.screen.height
    let centerX = portrait.midX
    let energy = 0.45 + 0.55 * f.state.kiNorm

    c.fillRect(rect: f.screen, color: gokuBlack)
    c.drawRadialGradient(
        cx: centerX, cy: f.heroY, radius: mPx(m, 470.0),
        colors: [
            withAlpha(g.bgGlow, 0.70 + 0.14 * energy + 0.06 * dSin(t * 3.0)),
            withAlpha(g.bgGlow, 0.36),
            withAlpha(gokuBlack, 0.0)
        ],
        locations: [0.0, 0.50, 1.0]
    )

    // Subtle edge ki rim on high forms (SSJ3 and above)
    if g.index >= 4 {
        let edge = mWx(m, 130.0)
        let alpha = (0.12 + 0.07 * dSin(t * 5.2)) * energy
        let glow = withAlpha(g.primary, alpha)
        let clear = withAlpha(g.primary, 0.0)
        c.fillLinearGradient(rect: DashRect(x: 0.0, y: 0.0, width: edge, height: h),
                             x1: 0.0, y1: 0.0, x2: edge, y2: 0.0, colors: [glow, clear])
        c.fillLinearGradient(rect: DashRect(x: w - edge, y: 0.0, width: edge, height: h),
                             x1: w - edge, y1: 0.0, x2: w, y2: 0.0, colors: [clear, glow])
    }

    // Fine tactical grid
    let grid = DashPath()
    let step = mPx(m, 34.0)
    var gx = 0.0
    while gx <= w {
        grid.moveTo(gx, 0.0)
        grid.lineTo(gx, h)
        gx += step
    }
    var gy = 0.0
    while gy <= h {
        grid.moveTo(0.0, gy)
        grid.lineTo(w, gy)
        gy += step
    }
    c.strokePath(path: grid, color: withAlpha(g.secondary, 0.032 + 0.014 * energy), lineWidth: mPx(m, 0.85))

    // Honeycomb + geometric octagon ki reticle behind Goku (matching 756 2.PNG aesthetic)
    c.save()
    c.translate(dx: centerX, dy: f.heroY)
    c.scale(sx: m.geomScale, sy: m.geomScale)
    for i in 0..<8 {
        c.strokePath(path: gokuCells[i], color: withAlpha(g.primary, 0.025 + toDouble(i) * 0.022), lineWidth: 0.9)
    }
    gokuReticle(c, g, t, energy, m)
    c.restore()

    // Top & bottom hazard/energy rails
    let rail = mHy(m, g.index >= 5 ? 7.5 : 5.5)
    let rate = 18.0 + 10.0 * toDouble(g.index)
    let scroll = mWx(m, t * rate)
    gokuStripe(c, DashRect(x: 0.0, y: 0.0, width: w, height: rail), withAlpha(g.primary, 0.86), mWx(m, 18.0), scroll)
    gokuStripe(c, DashRect(x: 0.0, y: h - rail, width: w, height: rail), withAlpha(g.primary, 0.88), mWx(m, 18.0), -scroll)
}

private func gokuReticle(_ c: DashCanvas, _ g: GokuStagePalette, _ t: Double, _ energy: Double, _ m: DashScaleMetrics) {
    let speed = 0.32 + 0.10 * toDouble(g.index)
    let rot = dRem(t * speed, 2.0 * DASH_PI)
    let pulse = 1.0 + 0.022 * dSin(t * (2.5 + 0.5 * toDouble(g.index))) * energy

    let ticks = DashPath()
    for i in 0..<64 {
        let a = rot + toDouble(i) * DASH_PI / 32.0
        let r = i % 4 == 0 ? 172.0 : 180.0
        ticks.moveTo(r * dCos(a), r * dSin(a))
        ticks.lineTo(186.0 * dCos(a), 186.0 * dSin(a))
    }
    c.strokePath(path: ticks, color: withAlpha(g.primary, 0.55), lineWidth: mLine(m, 1.5) / m.geomScale)

    for i in 0..<4 {
        let angle = -rot * 0.72 * 180.0 / DASH_PI + 90.0 * toDouble(i)
        c.drawArc(cx: 0.0, cy: 0.0, radius: 196.0 * pulse, startDeg: angle, endDeg: angle + 50.0,
                  color: withAlpha(g.primary, 0.24), lineWidth: 9.5, cap: DashLineCap.butt)
        c.drawArc(cx: 0.0, cy: 0.0, radius: 196.0 * pulse, startDeg: angle, endDeg: angle + 50.0,
                  color: withAlpha(g.primary, 0.86), lineWidth: 4.0, cap: DashLineCap.butt)
    }

    let outer = gokuPolygon(0.0, 0.0, 168.0 * pulse, 8, rot + DASH_PI / 8.0)
    c.strokePath(path: outer, color: withAlpha(g.primary, 0.28), lineWidth: 11.0)
    c.strokePath(path: outer, color: withAlpha(g.primary, 0.96), lineWidth: 3.6)
    c.strokePath(path: outer, color: withAlpha(g.coreWhite, 0.90), lineWidth: 1.5)

    let inner = gokuPolygon(0.0, 0.0, 150.0, 8, -rot * 0.65)
    c.strokePath(path: inner, color: withAlpha(g.secondary, 0.22), lineWidth: 5.5)
    c.strokePath(path: inner, color: withAlpha(g.secondary, 0.82), lineWidth: 2.1)
}

private func gokuWatermark(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ centerX: Double) {
    let m = f.ctx.metrics
    let sign = f.stage.navDockedLeft ? 1.0 : -1.0
    gokuLabel(c, "悟", centerX - sign * mWx(m, 132.0), f.heroY - mHy(m, 88.0),
              mSp(m, 86.0), withAlpha(g.primary, 0.11), DashTextAlign.center)
    gokuLabel(c, "空", centerX - sign * mWx(m, 132.0), f.heroY + mHy(m, 12.0),
              mSp(m, 86.0), withAlpha(g.primary, 0.11), DashTextAlign.center)
    gokuLabel(c, g.code, centerX + sign * mWx(m, 128.0), f.heroY + mHy(m, 34.0),
              mSp(m, 76.0), withAlpha(g.secondary, 0.11), DashTextAlign.center)
}

private func gokuAuraBack(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let t = f.ctx.now
    let nitro = f.ctx.fx.nitroMix
    let intensity = dClamp(0.45 + 0.55 * f.state.kiNorm + 0.35 * nitro, 0.0, 1.35)
    let cx = rect.midX
    let cy = rect.maxY - rect.height * 0.48

    c.drawRadialGlow(
        cx: cx, cy: cy, radius: rect.height * (0.48 + 0.06 * dSin(t * 4.2)),
        innerColor: withAlpha(g.primary, 0.30 * dMin(1.0, intensity)),
        outerColor: withAlpha(g.primary, 0.0)
    )

    if g.isNimbus {
        // Warm golden glow beneath the Flying Nimbus cloud
        c.drawRadialGlow(
            cx: cx, cy: rect.maxY - rect.height * 0.18, radius: rect.width * 0.56,
            innerColor: rgba(250.0, 204.0, 21.0, 0.34),
            outerColor: rgba(250.0, 204.0, 21.0, 0.0)
        )
        return
    }

    // Rising ki flame streaks behind Goku for Adult / Super Saiyan / God / UI stages
    let count = g.index >= 4 ? 14 : 9
    let streaks = DashPath()
    for i in 0..<count {
        let seed = toDouble(i)
        let rate = 0.55 + 0.12 * toDouble(g.index)
        let phase = dRem(t * rate + hashUnit(i, 31), 1.0)
        let spread = (hashUnit(i, 17) - 0.5) * rect.width * 0.88
        let y = rect.maxY - phase * rect.height * 0.96
        let len = rect.height * (0.10 + 0.12 * hashUnit(i, 43)) * dSin(phase * DASH_PI) * intensity
        let sway = rect.width * 0.04 * dSin(t * 5.0 + seed)
        gokuStreak(streaks, cx + spread, y, sway, -len, mPx(f.ctx.metrics, 3.2 + 2.2 * hashUnit(i, 11)))
    }
    c.fillPath(path: streaks, color: withAlpha(g.secondary, 0.36 * dMin(1.0, intensity)))
}

private func gokuPortrait(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let m = f.ctx.metrics
    let t = f.ctx.now
    let nitro = f.ctx.fx.nitroMix

    c.save()
    c.clipRect(rect: DashRect(x: f.stage.workRect.x, y: f.stage.workRect.y, width: f.stage.workRect.width, height: f.deck.height))

    let breath = g.isNimbus ? 1.0 : (1.0 + 0.008 * dSin(t * (2.4 + 0.4 * toDouble(g.index))))
    let swayDeg = g.isNimbus ? 1.8 * dSin(t * 1.45) : 0.0

    c.setShadow(blur: rect.height * (0.022 + 0.015 * nitro), color: withAlpha(g.primary, 0.65 + 0.25 * nitro))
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

    if nitro > 0.05 {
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
            alpha: 0.26 * nitro,
            additive: true
        )
    }

    // Soft bottom vignette into the footer bar
    let fadeH = mHy(m, 26.0)
    let fade = DashRect(x: f.stage.workRect.x, y: f.footerY - fadeH, width: f.stage.workRect.width, height: fadeH)
    c.fillLinearGradient(rect: fade, x1: 0.0, y1: fade.minY, x2: 0.0, y2: fade.maxY,
                         colors: [withAlpha(gokuBlack, 0.0), withAlpha(gokuBlack, 0.92)])
    c.restore()
}

private func gokuAuraFront(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ rect: DashRect) {
    guard rect.height > 0.0 else { return }
    let m = f.ctx.metrics
    let t = f.ctx.now
    let energy = 0.55 + 0.45 * f.state.kiNorm

    // SSJ2 & SSJ3 crackling electric lightning arcs
    if g.hasLightning {
        let boltCount = g.index == 3 ? 5 : 4
        for i in 0..<boltCount {
            let phase = dRem(t * 2.8 + toDouble(i) * 0.37, 1.0)
            let flash = smoothstep(phase / 0.14) * (1.0 - smoothstep((phase - 0.18) / 0.34))
            if flash > 0.04 {
                let side = i % 2 == 0 ? -1.0 : 1.0
                let startX = rect.midX + side * rect.width * (0.28 + 0.16 * hashUnit(i, 23))
                let startY = rect.minY + rect.height * (0.16 + 0.55 * hashUnit(i, 41))
                let bolt = DashPath()
                bolt.moveTo(startX, startY)
                var px = startX
                var py = startY
                for seg in 1...4 {
                    let s = toDouble(seg)
                    let jitter = (seg % 2 == 0 ? 1.0 : -1.0) * mPx(m, 11.0 + 6.0 * dSin(t * 32.0 + s + toDouble(i)))
                    px += side * mPx(m, 12.0) + jitter * 0.65
                    py += mPx(m, 18.0)
                    bolt.lineTo(px, py)
                }
                let arcColor = g.index == 3 ? rgba(96.0, 165.0, 250.0) : g.secondary
                c.strokePath(path: bolt, color: withAlpha(arcColor, 0.38 * flash * energy), lineWidth: mLine(m, 4.8), join: DashLineJoin.bevel)
                c.strokePath(path: bolt, color: withAlpha(g.coreWhite, 0.92 * flash * energy), lineWidth: mLine(m, 1.7), join: DashLineJoin.bevel)
            }
        }
    }

    // Super Saiyan Blue Kamehameha charging orb glow
    if g.hasEnergyOrb {
        let orbX = rect.minX + rect.width * 0.39
        let orbY = rect.minY + rect.height * 0.58
        let pulse = 1.0 + 0.16 * dSin(t * 11.5)
        let r = rect.width * 0.18 * pulse
        c.drawRadialGradient(
            cx: orbX, cy: orbY, radius: r,
            colors: [
                rgba(240.0, 253.0, 255.0, 0.78 * energy),
                rgba(56.0, 189.0, 248.0, 0.36 * energy),
                rgba(6.0, 182.0, 212.0, 0.0)
            ],
            locations: [0.0, 0.42, 1.0]
        )
    }

    // Ultra Instinct rising silver-violet stardust & heat-haze rings
    if g.hasStardust {
        for i in 0..<18 {
            let rise = dRem(t * 0.34 + hashUnit(i, 53), 1.0)
            let sx = rect.midX + (hashUnit(i, 19) - 0.5) * rect.width * 1.05 + mPx(m, 8.0) * dSin(rise * 2.0 * DASH_PI + toDouble(i))
            let sy = rect.maxY - rise * rect.height * 0.98
            let alpha = dSin(rise * DASH_PI) * (0.45 + 0.55 * energy)
            let rad = mPx(m, 1.6 + 2.4 * hashUnit(i, 29))
            let col = i % 3 == 0 ? g.secondary : g.coreWhite
            c.fillCircle(cx: sx, cy: sy, radius: rad, color: withAlpha(col, alpha))
        }
    }
}

private func gokuTransitionFlash(_ c: DashCanvas, _ f: GokuFrame, _ old: GokuStagePalette,
                                 _ new: GokuStagePalette, _ portrait: DashRect, _ p: Double) {
    let m = f.ctx.metrics
    let cx = portrait.midX
    let cy = portrait.midY
    let flashPeak = 0.34
    let flashEnv = p < flashPeak
        ? smoothstep(p / flashPeak)
        : 1.0 - smoothstep((p - flashPeak) / (1.0 - flashPeak))

    // Expanding ki shockwave ring
    let wave = gokuQuartOut(p)
    let ringR = mPx(m, 34.0) + gokuDistance(f.screen.width, f.screen.height) * 0.54 * wave
    c.drawArc(cx: cx, cy: cy, radius: ringR, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(new.primary, 0.52 * (1.0 - p)), lineWidth: mLine(m, 12.0 * (1.0 - p * 0.65)), cap: DashLineCap.round)
    c.drawArc(cx: cx, cy: cy, radius: ringR * 0.86, startDeg: 0.0, endDeg: 360.0,
              color: withAlpha(new.coreWhite, 0.78 * (1.0 - p)), lineWidth: mLine(m, 3.2), cap: DashLineCap.round)

    // Core energy burst masking the sprite swap
    c.drawRadialGradient(
        cx: cx, cy: cy, radius: mPx(m, 260.0 + 160.0 * wave),
        colors: [
            withAlpha(new.coreWhite, 0.82 * flashEnv),
            withAlpha(new.primary, 0.44 * flashEnv),
            withAlpha(new.primary, 0.0)
        ],
        locations: [0.0, 0.45, 1.0]
    )

    // Radial speed-lines burst
    let streaks = DashPath()
    for i in 0..<14 {
        let a = toDouble(i) * 2.0 * DASH_PI / 14.0 + 0.17 * toDouble(new.index)
        let innerR = mPx(m, 40.0 + 180.0 * wave)
        let len = mPx(m, 65.0 + 55.0 * hashUnit(i, 61)) * (1.0 - p * 0.4)
        gokuStreak(streaks, cx + innerR * dCos(a), cy + innerR * dSin(a), len * dCos(a), len * dSin(a), mPx(m, 2.6))
    }
    c.fillPath(path: streaks, color: withAlpha(new.secondary, 0.68 * flashEnv))

    // Non-blocking transformation banner above portrait
    let titleAlpha = dClamp(dMin(p / 0.18, (1.0 - p) / 0.30), 0.0, 1.0)
    if titleAlpha > 0.02 {
        let bannerY = f.stage.workRect.minY + mHy(m, 42.0)
        gokuLabel(c, "\(new.cnTitle)  //  \(new.engTag)", cx, bannerY, mSp(m, 19.0),
                  withAlpha(new.coreWhite, titleAlpha), DashTextAlign.center)
    }
}

private func gokuSignalColor(_ g: GokuStagePalette, _ frac: Double) -> DashColor {
    return frac > 0.78 ? g.danger : (frac > 0.42 ? g.primary : g.secondary)
}

private func gokuDriveDeck(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect) {
    let m = f.ctx.metrics
    let fx = f.ctx.fx
    let ki = dClamp(dMax(f.state.kiNorm, g.kiBase * 0.35 + 0.65 * f.state.kiNorm), 0.0, 1.0)

    // Header slanted 16-segment Ki bar + stage nameplate
    let headerAlpha = 1.0 - smoothstep(f.mapMix / 0.32)
    if headerAlpha > 0.05 {
        let barY = box.y + mHy(m, 10.0)
        let titleY = box.y + mHy(m, 44.0)
        let segs = 16
        let step = (box.width * 0.96) / toDouble(segs)
        let barH = mHy(m, 16.0)
        let lit = roundInt(ki * toDouble(segs))
        for i in 0..<segs {
            let x = box.x + toDouble(i) * step
            let tile = gokuContour([x + step * 0.24, barY, x + step * 0.94, barY, x + step * 0.70, barY + barH, x, barY + barH])
            let col = gokuSignalColor(g, toDouble(i) / toDouble(segs))
            c.fillPath(path: tile, color: i < lit ? withAlpha(col, 0.96 * headerAlpha) : withAlpha(g.primary, 0.16 * headerAlpha))
        }
        let mark = DashRect(x: box.x, y: titleY - mHy(m, 8.0), width: box.width * 0.135, height: mHy(m, 16.0))
        gokuStripe(c, mark, withAlpha(g.primary, 0.96 * headerAlpha), mWx(m, 9.0), mWx(m, f.ctx.now * 26.0))
        gokuLabel(c, g.cnTitle, box.x + box.width * 0.175, titleY, dMin(mSp(m, 18.5), box.width * 0.070),
                  withAlpha(g.primary, headerAlpha))
        gokuLabel(c, "// \(g.code)", box.x + box.width * 0.62, titleY, dMin(mSp(m, 17.0), box.width * 0.062),
                  withAlpha(g.secondary, headerAlpha))
    }

    // Curved 24-segment vertical load / regen arc + bold speed readout
    let scale = dMin(box.width / 270.0, f.deck.height / 370.0)
    let arcR = 152.0 * scale * dLerp(1.0, 0.59, f.mapMix)
    let arcX = box.x + box.width * dLerp(162.0 / 270.0, 0.44, f.mapMix)
    let arcY = box.y + box.height * 0.438
    gokuLoadArc(c, f, g, arcX, arcY, arcR)

    let cx = box.x + box.width * dLerp(158.0 / 270.0, 0.54, f.mapMix)
    let speed = fmt0(dMax(0.0, f.ctx.s.speedKmh))
    let base = strLen(speed) >= 3 ? 104.0 : 124.0
    let cy = arcY - mHy(m, 16.0) * (1.0 - f.mapMix)
    let wide = strLen(speed) >= 3 ? 0.96 : 1.08
    let pt = dMin(mSp(m, base), dMin(box.height * 0.64, box.width / (0.72 * toDouble(strLen(speed)))))
    let readY = dMin(box.maxY - mHy(m, 16.0), cy + pt * 0.62)

    c.save()
    c.translate(dx: cx, dy: cy)
    c.scale(sx: wide, sy: 1.0)
    c.drawText(text: "88", x: 0.0, y: 0.0, size: pt, weight: DashFontWeight.heavy,
               color: withAlpha(g.primary, 0.08), align: DashTextAlign.center, monoDigits: true)
    if g.index >= 4 {
        let shift = mPx(m, 3.0)
        c.drawText(text: speed, x: -shift, y: 0.0, size: pt, weight: DashFontWeight.heavy,
                   color: withAlpha(g.danger, 0.55), align: DashTextAlign.center, monoDigits: true)
        c.drawText(text: speed, x: shift, y: 0.0, size: pt, weight: DashFontWeight.heavy,
                   color: withAlpha(g.secondary, 0.52), align: DashTextAlign.center, monoDigits: true)
    }
    c.drawText(text: speed, x: 0.0, y: 0.0, size: pt, weight: DashFontWeight.heavy, color: g.coreWhite,
               align: DashTextAlign.center, monoDigits: true, glowColor: withAlpha(g.primary, 0.80))
    c.restore()

    gokuLoadText(c, f, g, cx, readY)

    // Bottom dynamic Ki spectrum & oscilloscope when map is closed
    if f.mapMix < 0.12 {
        gokuKiSpectrum(c, f, g, box, ki, 1.0 - f.mapMix / 0.12)
    }
}

private func gokuLoadArc(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ x: Double, _ y: Double, _ outer: Double) {
    let fx = f.ctx.fx
    let regen = fx.loadRegenFrac > fx.loadOutFrac
    let level = regen ? fx.loadRegenFrac : dMax(fx.loadOutFrac, f.state.kiNorm)
    let lit = roundInt(dClamp(level, 0.0, 1.0) * 24.0)
    c.drawArc(cx: x, cy: y, radius: outer * 158.0 / 152.0, startDeg: 134.5, endDeg: 225.5,
              color: withAlpha(g.primary, 0.40), lineWidth: mLine(f.ctx.metrics, 1.5), cap: DashLineCap.butt)
    let inner = outer * 129.0 / 152.0
    for i in 0..<24 {
        let a = 2.35 + 1.58 * toDouble(i) / 24.0 + 0.008
        let b = a + 1.58 / 24.0 - 0.016
        let p = DashPath()
        p.moveTo(x + outer * dCos(a), y + outer * dSin(a))
        p.lineTo(x + outer * dCos(b), y + outer * dSin(b))
        p.lineTo(x + inner * dCos(b), y + inner * dSin(b))
        p.lineTo(x + inner * dCos(a), y + inner * dSin(a))
        p.close()
        let color = regen ? gokuGreen : gokuSignalColor(g, toDouble(i) / 24.0)
        let on = regen ? 23 - i < lit : i < lit
        c.fillPath(path: p, color: on ? withAlpha(color, 0.96) : withAlpha(g.primary, 0.18))
    }
}

private func gokuLoadText(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ center: Double, _ y: Double) {
    let m = f.ctx.metrics
    let mix = f.ctx.fx.powerMix
    let watts = f.ctx.s.vehiclePowerWatts ?? f.ctx.fx.lastValidPowerWatts
    let value = mix >= 0.5 ? "\(fmt0(watts))W" : "\(fmtSigned2(f.ctx.s.longitudinalG))G"
    let pt = mSp(m, 23.0)
    let gap = mPx(m, 12.0)
    let tail = pt * 0.68 * toDouble(iMax(6, strLen(value)))
    let safeEnd = f.deck.maxX - mPx(m, 4.0)
    let x = dMin(center, safeEnd - gap - tail)

    gokuLabel(c, "km/h", x - gap, y, mSp(m, 21.0), g.coreWhite, DashTextAlign.right)

    let regen = f.ctx.fx.loadRegenFrac > f.ctx.fx.loadOutFrac
    let accent = regen ? gokuGreen : g.primary
    let r = mPx(m, 7.0)
    if regen {
        c.drawArc(cx: x, cy: y, radius: r, startDeg: -60.0, endDeg: 246.0, color: accent, lineWidth: mLine(m, 2.2), cap: DashLineCap.round)
        c.drawLine(x1: x - r * 0.45, y1: y - r, x2: x - r * 0.85, y2: y - r * 0.48, color: accent, width: mLine(m, 2.1))
    } else {
        let bolt = DashPath()
        bolt.moveTo(x + r * 0.75, y - r * 1.45)
        bolt.lineTo(x - r, y + r * 0.12)
        bolt.lineTo(x - r * 0.06, y + r * 0.12)
        bolt.lineTo(x - r * 0.42, y + r * 1.45)
        bolt.lineTo(x + r, y - r * 0.20)
        bolt.lineTo(x + r * 0.14, y - r * 0.20)
        bolt.close()
        c.fillPath(path: bolt, color: accent)
    }
    gokuLabel(c, value, x + gap, y, pt, withAlpha(accent, dAbs(2.0 * mix - 1.0)))
}

private func gokuKiSpectrum(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette, _ box: DashRect, _ ki: Double, _ alpha: Double) {
    let m = f.ctx.metrics
    let x = box.x + box.width * 0.02
    let w = box.width * 0.94
    let h = box.height
    let intensity = 0.42 + 0.58 * ki

    for i in 0..<18 {
        let wave = 0.5 + 0.5 * dSin(f.ctx.now * (5.2 + 0.6 * toDouble(g.index)) + toDouble(i) * 0.72)
        let barH = h * 0.095 * (0.22 + 0.78 * wave) * intensity
        let bar = DashRect(x: x + toDouble(i) * w / 18.0, y: box.y + h * 0.785 - barH, width: w / 18.0 * 0.76, height: barH)
        let col = wave > 0.68 ? g.danger : (i % 4 == 0 ? g.secondary : g.primary)
        c.fillRect(rect: bar, color: withAlpha(col, 0.94 * alpha))
    }

    let scope = DashRect(x: x, y: box.y + h * 0.804, width: w, height: h * 0.094)
    let phase = f.ctx.now * (4.5 + 0.8 * toDouble(g.index))
    let wave = DashPath()
    let echo = DashPath()
    for i in 0...72 {
        let u = toDouble(i) / 72.0
        let env = dSin(u * DASH_PI) * scope.height * 0.46 * intensity
        let px = scope.x + u * scope.width
        let py = scope.midY + env * dSin(u * DASH_PI * 6.0 - phase)
        let py2 = scope.midY + env * 0.70 * dCos(u * DASH_PI * 4.5 + phase * 0.85)
        if i == 0 {
            wave.moveTo(px, py)
            echo.moveTo(px, py2)
        } else {
            wave.lineTo(px, py)
            echo.lineTo(px, py2)
        }
    }
    c.drawLine(x1: scope.minX, y1: scope.midY, x2: scope.maxX, y2: scope.midY, color: withAlpha(g.primary, 0.24 * alpha), width: mLine(m, 1.3))
    c.strokePath(path: echo, color: withAlpha(g.secondary, 0.78 * alpha), lineWidth: mLine(m, 1.8))
    c.strokePath(path: wave, color: withAlpha(g.primary, alpha), lineWidth: mLine(m, 2.2))

    gokuLabel(c, "KI \(fmt1(ki * 100.0))% // \(g.engTag)", x + w * 0.5, box.y + h * 0.935,
              mSp(m, 12.5), withAlpha(g.primary, 0.90 * alpha), DashTextAlign.center)
}

private func gokuPocket(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let ctx = f.ctx
    let m = ctx.metrics
    let box = f.pocket
    let nav = ctx.effectiveNav

    if (m.isCompactScreen || nav.simpleMode) && ctx.signals.isNavActive {
        let scale = dMin(box.width * 0.17, box.height * 0.30)
        drawNavTurnGlyph(canvas: c, cx: box.x + scale, cy: box.midY, scale: scale / 11.0, maneuver: nav.maneuver, color: g.secondary)
        let distance = nav.maneuver == NavigationManeuver.arrive ? nav.remainingDistanceMeters : nav.nextTurnDistanceMeters
        if distance > 0.0 {
            let value = distance >= 1000.0 ? "\(fmt1(distance / 1000.0)) km" : "\(fmt0(distance)) m"
            gokuLabel(c, value, box.maxX, box.midY, dMin(mSp(m, 34.0), box.width * 0.17), g.coreWhite, DashTextAlign.right)
        }
        if let voltage = ctx.battery.voltageText {
            gokuLabel(c, voltage, box.maxX, box.y + box.height * 0.85, mSp(m, 18.0), g.primary, DashTextAlign.right)
        }
        return
    }

    guard ctx.signals.hasVehicleBattery || ctx.battery.voltageText != nil else { return }
    let x = box.maxX
    let h = box.height
    gokuLabel(c, g.powerBadge, x, box.y + h * 0.065, dMin(mSp(m, 14.5), box.width * 0.075), g.primary, DashTextAlign.right)

    let hasPct = ctx.battery.percent != nil
    let main = hasPct ? ctx.battery.percentText : (ctx.battery.voltageText ?? "")
    let pt = dMin(dMin(mSp(m, 72.0), h * 0.58), box.width / (0.64 * toDouble(iMax(1, strLen(main)))))
    c.save()
    c.translate(dx: x, dy: box.y + h * 0.41)
    c.scale(sx: 0.90, sy: 1.04)
    c.drawText(text: main, x: 0.0, y: 0.0, size: pt, weight: DashFontWeight.heavy, color: g.coreWhite,
               align: DashTextAlign.right, monoDigits: true, glowColor: withAlpha(g.primary, 0.80))
    c.restore()

    let detailY = box.y + h * 0.74
    let detailPt = dMin(mSp(m, 21.5), box.width * 0.114)
    var rangeEnd = x
    if hasPct {
        if let voltage = ctx.battery.voltageText {
            gokuLabel(c, voltage, x, detailY, detailPt, g.secondary, DashTextAlign.right)
            rangeEnd -= detailPt * (0.65 * toDouble(strLen(voltage)) + 0.5)
        }
    }
    if let km = ctx.s.vehicleRangeKm {
        if km >= 0.0 {
            gokuLabel(c, "\(fmt0(km)) km", rangeEnd, detailY, detailPt, g.primary, DashTextAlign.right)
        }
    }
    if let pct = ctx.battery.percent {
        let step = box.width * 0.0485
        let start = x - 20.0 * step
        for i in 0..<20 {
            let color = i < 4 ? g.danger : (i < 13 ? g.primary : g.secondary)
            c.fillRect(
                rect: DashRect(x: start + step * toDouble(i), y: box.y + h * 0.885, width: step * 0.76, height: h * 0.105),
                color: i < roundInt(toDouble(pct) / 5.0) ? withAlpha(color, 0.96) : withAlpha(g.primary, 0.16)
            )
        }
    }
}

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

private func gokuWheel(_ c: DashCanvas, _ m: DashScaleMetrics, _ label: String, _ p: Double?, _ temp: Double?,
                       _ x: Double, _ y: Double, _ stacked: Bool, _ g: GokuStagePalette) -> Double {
    guard p != nil || temp != nil else { return x }
    let level = gokuTireLevel(p, temp)
    let color = level == 2 ? gokuRed : (level == 1 ? gokuAmber : gokuGreen)
    let pt = dClamp(mSp(m, 18.0), 16.5, 18.5)
    let py = stacked && temp != nil ? y - mHy(m, 8.0) : y
    c.fillCircle(cx: x + mPx(m, 3.5), cy: py, radius: mPx(m, 3.5), color: color)
    let tagX = x + mWx(m, 11.0)
    gokuLabel(c, label, tagX, py, mSp(m, 16.5), g.primary)
    var end = tagX + mSp(m, 13.5)
    if let pressure = p {
        gokuLabel(c, fmt1(pressure), end, py, pt, level > 0 ? color : g.coreWhite)
        end += pt * 1.74
    }
    if let degrees = temp {
        let txt = "\(fmt0(degrees))°C"
        let size = mSp(m, 16.5)
        let tx = stacked ? tagX : end + mWx(m, 4.0)
        gokuLabel(c, txt, tx, stacked ? y + mHy(m, 14.0) : y, size, level > 0 ? color : withAlpha(g.coreWhite, 0.78))
        end = dMax(end, tx + toDouble(strLen(txt)) * size * 0.62)
    }
    return end + mWx(m, 12.0)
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

private func gokuFooter(_ c: DashCanvas, _ f: GokuFrame, _ g: GokuStagePalette) {
    let ctx = f.ctx
    let m = ctx.metrics
    let work = f.stage.workRect
    let top = f.footerY
    let h = work.maxY - top - mHy(m, 6.5)
    let rect = DashRect(x: work.minX, y: top, width: work.width, height: h)

    c.fillRect(rect: rect, color: rgba(4.0, 6.0, 10.0, 0.90))
    c.drawLine(x1: rect.minX, y1: top, x2: rect.maxX, y2: top, color: withAlpha(g.primary, 0.28), width: mLine(m, 4.8))
    c.drawLine(x1: rect.minX, y1: top, x2: rect.maxX, y2: top, color: g.primary, width: mLine(m, 2.0))

    if g.index >= 4 {
        let track = DashRect(x: rect.minX, y: top - mHy(m, 2.5), width: rect.width, height: mHy(m, 4.0))
        let sweep = dRem(ctx.now * 0.36, 1.0)
        let cx = rect.minX + sweep * rect.width
        let reach = rect.width * 0.16
        c.fillLinearGradient(rect: track, x1: cx - reach, y1: top, x2: cx + reach, y2: top,
                             colors: [withAlpha(g.secondary, 0.0), g.secondary, g.coreWhite, withAlpha(g.secondary, 0.0)],
                             locations: [0.0, 0.47, 0.52, 1.0])
    }

    let cap = mWx(m, 16.0)
    gokuStripe(c, DashRect(x: work.minX, y: top + 2.0, width: cap, height: h - 2.0), withAlpha(g.primary, 0.84), mPx(m, 11.0), mPx(m, ctx.now * 25.0))
    gokuStripe(c, DashRect(x: work.maxX - cap, y: top + 2.0, width: cap, height: h - 2.0), withAlpha(g.primary, 0.84), mPx(m, 11.0), -mPx(m, ctx.now * 25.0))

    var left = work.minX + mWx(m, 26.0)
    var right = work.maxX - mWx(m, 26.0)
    if let fk = ctx.screen.floatingKeepout {
        if fk.maxY > top && fk.minY < work.maxY {
            if fk.midX > work.midX {
                right = fk.minX - mWx(m, 9.0)
            } else {
                left = fk.maxX + mWx(m, 9.0)
            }
        }
    }

    let y = top + h * 0.51
    let tight = m.isCompactScreen || (right - left) / m.geomScale < 715.0
    let clockPt = mSp(m, 22.0)
    gokuLabel(c, snapshotClockText(ctx.s), left, y, clockPt, g.coreWhite)
    var x = left + clockPt * 2.79 + mWx(m, 10.0)
    let divider = withAlpha(g.primary, 0.55)
    c.drawLine(x1: x, y1: y - mHy(m, 10.0), x2: x, y2: y + mHy(m, 10.0), color: divider, width: mLine(m, 1.5))
    x += mWx(m, 10.0)

    let trip = "\(fmt1(ctx.s.displayedTripDistanceKm)) km"
    let tripPt = mSp(m, 19.5)
    let tagPt = mSp(m, 16.5)
    if tight {
        gokuLabel(c, "TRIP", x, y - mHy(m, 12.0), tagPt * 0.85, g.primary)
        gokuLabel(c, trip, x, y + mHy(m, 10.0), tripPt, g.coreWhite)
    } else {
        gokuLabel(c, "TRIP", x, y, tagPt, g.primary)
        x += tagPt * 2.68
        gokuLabel(c, trip, x, y, tripPt, g.coreWhite)
    }
    x += tripPt * (0.56 * toDouble(strLen(trip))) + mWx(m, 13.0)

    let tires = ctx.s.tirePressure
    if hasPriorityTirePressure(ctx) && tires.hasSamples {
        c.drawLine(x1: x, y1: y - mHy(m, 10.0), x2: x, y2: y + mHy(m, 10.0), color: divider, width: mLine(m, 1.5))
        x += mWx(m, 10.0)
        x = gokuWheel(c, m, "F", tires.frontPressureBar, tires.frontTemperatureC, x, y, tight, g)
        x = gokuWheel(c, m, "R", tires.rearPressureBar, tires.rearTemperatureC, x, y, tight, g)
    }

    let room = right - x
    guard room > 0.0 else { return }
    let statusUnits = 0.63 * toDouble(strLen(g.footerStatus))
    let statusPt = dMin(mSp(m, 16.5), room / statusUnits)
    var statusY = y

    let weather = ctx.s.weather
    if weather.hasData {
        var temperature = ""
        if let degrees = weather.temperatureC {
            temperature = "\(fmt0(degrees))°C"
        }
        let units = temperature.isEmpty ? 1.20 : 1.43 + 0.72 * toDouble(strLen(temperature))
        let weatherPt = dMin(mSp(m, 21.0), h * 0.44)
        let gap = mWx(m, 10.0)
        var start = x + gap
        var weatherY = y
        var size = weatherPt
        if room >= weatherPt * units + statusPt * statusUnits + 2.0 * gap {
            c.drawLine(x1: x, y1: y - mHy(m, 10.0), x2: x, y2: y + mHy(m, 10.0), color: divider, width: mLine(m, 1.5))
        } else {
            size = dMin(weatherPt, room / units)
            start = right - size * units
            weatherY = top + h * 0.32
            statusY = top + h * 0.75
        }
        c.save()
        c.translate(dx: start + size * 0.60, dy: weatherY)
        c.scale(sx: size / 20.0, sy: size / 20.0)
        c.strokePath(path: gokuWeatherIcon(weather.conditionText), color: g.coreWhite, lineWidth: 2.1,
                     cap: DashLineCap.round, join: DashLineJoin.round)
        c.restore()
        if !temperature.isEmpty {
            gokuLabel(c, temperature, start + size * 1.43, weatherY, size, g.coreWhite)
        }
    }
    gokuLabel(c, g.footerStatus, right, statusY, statusPt, g.secondary, DashTextAlign.right)
}
