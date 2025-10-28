import SwiftUI

struct CircularProgressView: View {
    var progress: Double          // 0.0 ~ 1.0
    var lineWidth: CGFloat = 20

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.blue.opacity(0.2), lineWidth: lineWidth)
            Circle()
                .trim(from: 0.0, to: min(progress, 1.0))
                .stroke(Color.blue, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(Angle(degrees: -90))
                .animation(.easeInOut, value: progress)
            Text(String(format: "%.0f%%", min(progress, 1.0) * 100))
                .font(.title)
                .bold()
        }
        .frame(width: 160, height: 160)
    }
}
