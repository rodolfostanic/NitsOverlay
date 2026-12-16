import Cocoa
import SwiftUI

/// Neutral macOS-inspired dark slate/graphite backdrop.
struct NeutralMacOSBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 0.085, green: 0.095, blue: 0.115),
                    Color(red: 0.125, green: 0.140, blue: 0.175),
                    Color(red: 0.095, green: 0.105, blue: 0.130)
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            RadialGradient(
                colors: [Color(red: 0.24, green: 0.30, blue: 0.42).opacity(0.32), .clear],
                center: UnitPoint(x: 0.22, y: 0.18),
                startRadius: 10,
                endRadius: 360
            )
            RadialGradient(
                colors: [Color(red: 0.20, green: 0.25, blue: 0.34).opacity(0.26), .clear],
                center: UnitPoint(x: 0.82, y: 0.85),
                startRadius: 10,
                endRadius: 320
            )
        }
    }
}

struct ToggleMock: View {
    var isOn: Bool = true
    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
            Capsule()
                .fill(isOn ? Color(red: 0.04, green: 0.52, blue: 1.0) : Color.white.opacity(0.22))
                .frame(width: 44, height: 24)
            Circle()
                .fill(.white)
                .shadow(color: .black.opacity(0.2), radius: 2, y: 1)
                .frame(width: 20, height: 20)
                .padding(2)
        }
    }
}

struct SettingsScreenshot: View {
    let isPT: Bool
    let appIcon: NSImage

    var body: some View {
        ZStack {
            NeutralMacOSBackground()

            VStack(spacing: 0) {
                // Titlebar traffic lights
                HStack(spacing: 8) {
                    Circle().fill(Color(red: 1.0, green: 0.37, blue: 0.34)).frame(width: 12, height: 12)
                        .overlay(Circle().stroke(.black.opacity(0.2), lineWidth: 0.5))
                    Circle().fill(Color(red: 1.0, green: 0.74, blue: 0.18)).frame(width: 12, height: 12)
                        .overlay(Circle().stroke(.black.opacity(0.2), lineWidth: 0.5))
                    Circle().fill(Color.white.opacity(0.18)).frame(width: 12, height: 12)
                        .overlay(Circle().stroke(.white.opacity(0.12), lineWidth: 0.5))
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 14)
                .padding(.bottom, 6)

                VStack(spacing: 18) {
                    // Header
                    HStack(spacing: 14) {
                        Image(nsImage: appIcon)
                            .resizable()
                            .interpolation(.high)
                            .frame(width: 60, height: 60)
                        VStack(alignment: .leading, spacing: 3) {
                            Text("NitsOverlay")
                                .font(.system(size: 20, weight: .bold, design: .rounded))
                                .foregroundStyle(.white)
                            HStack(spacing: 6) {
                                Circle().fill(Color(red: 0.19, green: 0.85, blue: 0.45)).frame(width: 7, height: 7)
                                Text(isPT ? "Ativo em segundo plano" : "Running in background")
                            }
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.68))
                        }
                        Spacer()
                    }

                    // Options glass card
                    VStack(spacing: 0) {
                        optionRow(
                            icon: "sun.max",
                            color: .orange,
                            title: isPT ? "Ativar Overlay" : "Enable Overlay",
                            subtitle: isPT ? "Exibe nits e porcentagem junto à HUD de brilho" : "Shows nits and percentage on the brightness HUD"
                        ) {
                            ToggleMock(isOn: true)
                        }
                        Divider().background(.white.opacity(0.12)).padding(.horizontal, 14)
                        optionRow(
                            icon: "power",
                            color: Color(red: 0.22, green: 0.88, blue: 0.48),
                            title: isPT ? "Iniciar com o Sistema" : "Launch at Login",
                            subtitle: isPT ? "Abre em segundo plano no login" : "Starts in background at login"
                        ) {
                            ToggleMock(isOn: true)
                        }
                        Divider().background(.white.opacity(0.12)).padding(.horizontal, 14)
                        optionRow(
                            icon: "keyboard",
                            color: Color(red: 0.22, green: 0.88, blue: 0.48),
                            title: isPT ? "Teclas de Brilho" : "Brightness Keys",
                            subtitle: isPT ? "Monitoramento de Entrada ativo" : "Input Monitoring active"
                        ) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 16))
                                .foregroundStyle(Color(red: 0.22, green: 0.88, blue: 0.48))
                        }
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 18, style: .continuous)
                            .fill(.white.opacity(0.07))
                            .overlay(
                                RoundedRectangle(cornerRadius: 18, style: .continuous)
                                    .stroke(
                                        LinearGradient(
                                            colors: [.white.opacity(0.28), .white.opacity(0.08), .white.opacity(0.16)],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 0.8
                                    )
                            )
                    )

                    // Action buttons
                    HStack(spacing: 12) {
                        Text(isPT ? "Encerrar" : "Quit")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 34)
                            .background(
                                Capsule()
                                    .fill(.white.opacity(0.11))
                                    .overlay(
                                        Capsule().stroke(.white.opacity(0.22), lineWidth: 0.8)
                                    )
                            )

                        Text(isPT ? "Concluir" : "Done")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 34)
                            .background(
                                Capsule()
                                    .fill(
                                        LinearGradient(
                                            colors: [Color(red: 0.05, green: 0.56, blue: 1.0), Color(red: 0.02, green: 0.45, blue: 0.96)],
                                            startPoint: .top,
                                            endPoint: .bottom
                                        )
                                    )
                                    .overlay(
                                        Capsule().stroke(.white.opacity(0.32), lineWidth: 0.8)
                                    )
                            )
                    }

                    Text(isPT
                         ? "Ao concluir ou fechar, o app sai da Dock\ne continua em segundo plano."
                         : "When done or closed, the app leaves the Dock\nand keeps running in the background.")
                        .font(.caption2)
                        .foregroundStyle(.white.opacity(0.64))
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal, 22)
                .padding(.top, 12)
                .padding(.bottom, 22)
            }
            .frame(width: 440)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(Color(red: 0.16, green: 0.175, blue: 0.21).opacity(0.82))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24, style: .continuous)
                            .stroke(
                                LinearGradient(
                                    colors: [.white.opacity(0.38), .white.opacity(0.08), .white.opacity(0.20)],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                ),
                                lineWidth: 1.0
                            )
                    )
                    .shadow(color: .black.opacity(0.45), radius: 24, y: 12)
            )
            .padding(24)
        }
        .fixedSize()
        .preferredColorScheme(.dark)
    }

    @ViewBuilder
    private func optionRow<Accessory: View>(
        icon: String,
        color: Color,
        title: String,
        subtitle: String,
        @ViewBuilder accessory: () -> Accessory
    ) -> some View {
        HStack {
            HStack(spacing: 10) {
                Image(systemName: icon)
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(color)
                    .frame(width: 20)
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 13.5, weight: .semibold))
                        .foregroundStyle(.white)
                    Text(subtitle)
                        .font(.system(size: 11.5))
                        .foregroundStyle(.white.opacity(0.68))
                }
            }
            Spacer(minLength: 10)
            accessory()
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 13)
    }
}

/// Native macOS brightness pill (sun + 16-segment bar vertically centered)
/// with NitsOverlay labels aligned below the segmented bar.
struct HUDScreenshot: View {
    var body: some View {
        ZStack {
            NeutralMacOSBackground()

            ZStack {
                // Native HUD pill: sun icon and segmented bar are vertically centered
                HStack(spacing: 18) {
                    Image(systemName: "sun.max.fill")
                        .font(.system(size: 25, weight: .medium))
                        .foregroundStyle(.white)
                        .frame(width: 28)

                    HStack(spacing: 3) {
                        ForEach(0..<16, id: \.self) { idx in
                            RoundedRectangle(cornerRadius: 2, style: .continuous)
                                .fill(idx < 15 ? Color.white : Color.white.opacity(0.24))
                                .frame(height: 5.5)
                        }
                    }
                    .frame(width: 240)
                }
                .padding(.horizontal, 26)

                // NitsOverlay labels positioned below the segmented bar
                HStack {
                    Text("517 nits")
                    Spacer()
                    Text("94%")
                }
                .font(.system(size: 12, weight: .regular))
                .foregroundStyle(.white.opacity(0.95))
                .shadow(color: .black.opacity(0.4), radius: 2, y: 1)
                .frame(width: 240)
                .offset(x: 23, y: 17)
            }
            .frame(width: 344, height: 82)
            .background(
                Capsule()
                    .fill(Color(red: 0.17, green: 0.185, blue: 0.215).opacity(0.84))
                    .overlay(
                        Capsule()
                            .stroke(
                                LinearGradient(
                                    colors: [.white.opacity(0.46), .white.opacity(0.08), .white.opacity(0.22)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                ),
                                lineWidth: 1.0
                            )
                    )
                    .shadow(color: .black.opacity(0.45), radius: 16, y: 8)
            )
            .padding(18)
        }
        .frame(width: 380, height: 118)
        .preferredColorScheme(.dark)
    }
}

@MainActor func render<V: View>(_ view: V, to path: String) {
    let renderer = ImageRenderer(content: view)
    renderer.scale = 2.0
    guard let cg = renderer.cgImage else {
        print("Failed to render", path)
        return
    }
    let rep = NSBitmapImageRep(cgImage: cg)
    guard let data = rep.representation(using: .png, properties: [:]) else { return }
    try? data.write(to: URL(fileURLWithPath: path))
    print("Wrote", path, cg.width, "x", cg.height)
}

MainActor.assumeIsolated {
    let _ = NSApplication.shared
    let repo = CommandLine.arguments.count > 1 ? CommandLine.arguments[1] : FileManager.default.currentDirectoryPath
    let icon = NSImage(contentsOfFile: "\(repo)/AppIcon.icns")!
    render(SettingsScreenshot(isPT: false, appIcon: icon), to: "\(repo)/assets/settings.png")
    render(SettingsScreenshot(isPT: true, appIcon: icon), to: "\(repo)/assets/settings-pt.png")
    render(HUDScreenshot(), to: "\(repo)/assets/hud.png")
}
