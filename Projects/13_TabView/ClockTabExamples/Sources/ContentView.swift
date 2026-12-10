import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("World Clock", systemImage: "globe") { WorldClockView() }
            Tab("Alarms", systemImage: "alarm") { AlarmListView() }
            Tab("Stopwatch", systemImage: "stopwatch") { StopwatchView() }
            Tab("Timer", systemImage: "timer") { CountdownView() }
        }
    }
}

struct WorldClockView: View {
    private let cities = [
        ("New Delhi", "Asia/Kolkata"), ("London", "Europe/London"), ("New York", "America/New_York"),
        ("Tokyo", "Asia/Tokyo"),
    ]
    var body: some View {
        NavigationStack {
            TimelineView(.periodic(from: .now, by: 1)) { context in
                List(cities, id: \.0) { city in
                    LabeledContent(city.0) {
                        Text(
                            context.date,
                            format: Date.FormatStyle(
                                date: .omitted, time: .standard, timeZone: TimeZone(identifier: city.1) ?? .current)
                        )
                        .monospacedDigit()
                    }
                }
            }
            .navigationTitle("World Clock")
            .toolbar { NavigationLink("Examples") { TabExamplesView() } }
        }
    }
}

struct ClockAlarm: Identifiable, Codable {
    var id = UUID()
    var time: Date
    var enabled = true
}

struct AlarmListView: View {
    @AppStorage("clockAlarms") private var savedAlarms = Data()
    @State private var alarms: [ClockAlarm] = []
    @State private var time = Date()
    @State private var showingAdd = false
    var body: some View {
        NavigationStack {
            List {
                ForEach($alarms) { $alarm in
                    Toggle(isOn: $alarm.enabled) {
                        Text(alarm.time, style: .time).font(.title2).monospacedDigit()
                    }
                }
                .onDelete {
                    alarms.remove(atOffsets: $0)
                    save()
                }
                if alarms.isEmpty { Text("No alarms. Tap Add to save a time.").foregroundStyle(.secondary) }
                Section {
                    Text(
                        "Saved alarm times are for this clock exercise; they do not schedule system notifications."
                    ).font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Alarms")
            .toolbar { Button("Add", systemImage: "plus") { showingAdd = true } }
            .sheet(isPresented: $showingAdd) {
                NavigationStack {
                    Form { DatePicker("Time", selection: $time, displayedComponents: .hourAndMinute) }
                        .navigationTitle("New Alarm")
                        .toolbar {
                            ToolbarItem(placement: .cancellationAction) {
                                Button("Cancel") { showingAdd = false }
                            }
                            ToolbarItem(placement: .confirmationAction) {
                                Button("Save") {
                                    alarms.append(ClockAlarm(time: time))
                                    save()
                                    showingAdd = false
                                }
                            }
                        }
                }
            }
            .onAppear {
                if let restored = try? JSONDecoder().decode([ClockAlarm].self, from: savedAlarms) {
                    alarms = restored
                }
            }
            .onChange(of: alarms.map { $0.enabled }) { save() }
        }
    }
    private func save() { if let data = try? JSONEncoder().encode(alarms) { savedAlarms = data } }
}

struct StopwatchView: View {
    @State private var startedAt: Date?
    @State private var elapsed: TimeInterval = 0
    var body: some View {
        NavigationStack {
            TimelineView(.periodic(from: .now, by: 0.1)) { context in
                VStack(spacing: 32) {
                    let duration = elapsed + (startedAt.map { context.date.timeIntervalSince($0) } ?? 0)
                    Text(
                        String(
                            format: "%02d:%04.1f", Int(duration) / 60,
                            duration.truncatingRemainder(dividingBy: 60))
                    )
                    .font(.system(size: 56, design: .monospaced)).minimumScaleFactor(0.5)
                    HStack(spacing: 24) {
                        Button("Reset") {
                            startedAt = nil
                            elapsed = 0
                        }.buttonStyle(.bordered)
                        Button(startedAt == nil ? "Start" : "Stop") {
                            if let start = startedAt {
                                elapsed += Date().timeIntervalSince(start)
                                startedAt = nil
                            } else {
                                startedAt = Date()
                            }
                        }.buttonStyle(.borderedProminent)
                    }
                }.padding()
            }
            .navigationTitle("Stopwatch")
        }
    }
}

struct CountdownView: View {
    @State private var seconds = 60
    @State private var deadline: Date?
    @State private var showingFinished = false
    var body: some View {
        NavigationStack {
            TimelineView(.periodic(from: .now, by: 1)) { context in
                VStack(spacing: 28) {
                    if let deadline {
                        Text(deadline, style: .timer).font(.system(size: 56, design: .monospaced))
                            .onChange(of: context.date) {
                                if context.date >= deadline {
                                    self.deadline = nil
                                    showingFinished = true
                                }
                            }
                        Button("Cancel", role: .cancel) { self.deadline = nil }
                    } else {
                        Stepper("Duration: \(seconds) seconds", value: $seconds, in: 10...3600, step: 10)
                        Button("Start") { deadline = Date().addingTimeInterval(Double(seconds)) }.buttonStyle(
                            .borderedProminent)
                    }
                }.padding()
            }
            .navigationTitle("Timer")
            .alert("Timer finished", isPresented: $showingFinished) { Button("OK", role: .cancel) {} }
        }
    }
}

#Preview { ContentView() }
