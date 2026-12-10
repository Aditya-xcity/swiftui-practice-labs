import SwiftUI

struct LearnAlerts: View {
    @State private var isDownloaded = true
    @State private var showAlert = false
    var body: some View {
        VStack(spacing: 20) {
            Label(
                isDownloaded ? "Song downloaded" : "Song removed",
                systemImage: isDownloaded ? "music.note" : "trash")
            Button("Show Alert") {
                showAlert.toggle()
            }
        }
        .alert("Download Complete !", isPresented: $showAlert) {
            Button("Delete", role: .destructive) {
                isDownloaded = false
            }
            Button("Cancel", role: .cancel) {

            }
        } message: {
            Text("The song you have chosen is now downloaded on your device.🎧")
        }
    }
}

#Preview {
    LearnAlerts()
}
