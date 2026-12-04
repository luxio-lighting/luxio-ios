import SwiftUI

struct MemoryUsageView: View {
    let memory: DeviceMemoryUsage?
    let network: WifiStatus?
    let simulator: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            if let memory {
                let usage: [(name: String, bytes: Int, color: Color, estimated: Bool)] = [
                    ("Matter", memory.matter, Color(red: 0.68, green: 0.48, blue: 1), memory.matterEstimated),
                    ("Animations", memory.animations, Color(red: 0, green: 0.82, blue: 1), false),
                    ("LEDs", memory.leds, Color(red: 0.31, green: 1, blue: 0.50), false),
                    ("Controls", memory.controls, Color(red: 1, green: 0.72, blue: 0.30), false),
                    ("Wi-Fi", memory.wifi, Color(red: 0.30, green: 0.55, blue: 1), memory.wifiEstimated),
                    ("Bluetooth", memory.bluetooth, Color(red: 0.95, green: 0.45, blue: 0.90), memory.bluetoothEstimated),
                    ("HTTP API", memory.http, Color(red: 0.18, green: 0.85, blue: 0.71), memory.httpEstimated),
                    ("System", memory.system, Color(red: 0.98, green: 0.46, blue: 0.58), false)
                ] + (memory.hasPhysicalMemory ? [
                    ("Firmware Code", memory.code, Color(red: 0.96, green: 0.58, blue: 0.25), false),
                    ("Static Data", memory.staticData, Color(red: 0.63, green: 0.67, blue: 0.94), false),
                    ("Reserved", memory.reserved, Color(red: 0.55, green: 0.60, blue: 0.63), false)
                ] : [])
                let segments = usage.sorted {
                    $0.bytes == $1.bytes ? $0.name < $1.name : $0.bytes > $1.bytes
                } + [(name: "Free", bytes: memory.free, color: Color.white.opacity(0.18), estimated: false)]
                GeometryReader { geometry in
                    HStack(spacing: 0) {
                        ForEach(segments.indices, id: \.self) { index in
                            if segments[index].bytes > 0 {
                                Rectangle().fill(segments[index].color)
                                    .frame(width: geometry.size.width * CGFloat(segments[index].bytes) / CGFloat(memory.total))
                            }
                        }
                    }.clipShape(Capsule())
                }.frame(height: 18)
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Memory usage")
                    .accessibilityValue("\(Int((Double(memory.used) / Double(memory.total) * 100).rounded())) percent used")
                    .accessibilityIdentifier("memory-usage-bar")
                VStack(spacing: 12) {
                    ForEach(segments.indices, id: \.self) { index in
                        HStack(spacing: 10) {
                            Circle().fill(segments[index].color).frame(width: 9, height: 9).accessibilityHidden(true)
                            Text(segments[index].name)
                            Spacer(minLength: 12)
                            Text((segments[index].estimated ? "≈ " : "") + Int64(segments[index].bytes).formatted(.byteCount(style: .memory, spellsOutZero: false)))
                                .foregroundStyle(.secondary).monospacedDigit()
                        }.font(.subheadline)
                            .accessibilityElement(children: .combine)
                            .accessibilityIdentifier("memory-legend-\(index)")
                    }
                }
                Divider()
                HStack(alignment: .top) {
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Used").font(.caption).foregroundStyle(.secondary)
                        Text(Int64(memory.used).formatted(.byteCount(style: .memory, spellsOutZero: false))).font(.subheadline.weight(.semibold)).monospacedDigit()
                    }.frame(maxWidth: .infinity, alignment: .leading).accessibilityIdentifier("memory-used")
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Free").font(.caption).foregroundStyle(.secondary)
                        Text(Int64(memory.free).formatted(.byteCount(style: .memory, spellsOutZero: false))).font(.subheadline.weight(.semibold)).monospacedDigit()
                    }.frame(maxWidth: .infinity, alignment: .leading).accessibilityIdentifier("memory-free")
                    VStack(alignment: .leading, spacing: 5) {
                        Text(memory.hasPhysicalMemory ? "Total" : "Heap Total").font(.caption).foregroundStyle(.secondary)
                        Text(Int64(memory.total).formatted(.byteCount(style: .memory, spellsOutZero: false))).font(.subheadline.weight(.semibold)).monospacedDigit()
                    }.frame(maxWidth: .infinity, alignment: .leading).accessibilityIdentifier("memory-total")
                }
                if simulator {
                    Text("Simulator preview").font(.caption).foregroundStyle(.secondary)

                }
            } else {
                if let network {
                    LabeledContent("Free RAM", value: Int64(network.internalFree).formatted(.byteCount(style: .memory, spellsOutZero: false)))
                    if network.psramSize > 0 {
                        LabeledContent("Free PSRAM", value: Int64(network.psramFree).formatted(.byteCount(style: .memory, spellsOutZero: false)))
                    }
                }
                Text("Update Luxio’s firmware to see the memory breakdown.")
                    .font(.footnote).foregroundStyle(.secondary).accessibilityIdentifier("memory-update-required")
            }
        }.padding(.vertical, 8)
    }
}
