import SwiftUI

struct SettingsView: View {
    @Binding var dailyGoal: Int
    @ObservedObject var model: WaterTrackerModel

    var body: some View {
        VStack(spacing: 20) {
            Text("목표 섭취량 설정")
                .font(.headline)
            
            Stepper(value: $dailyGoal, in: 500...5000, step: 100) {
                Text("\(dailyGoal) ml")
            }
            .padding()

            Divider().padding()
            
            Text("물 한 번에 추가할 용량")
                .font(.headline)
            Stepper(value: $model.unitMl, in: 50...1000, step: 50) {
                Text("\(model.unitMl) ml")
            }
            .padding()

            Divider().padding()
            
            //오늘 기록 초기화 버튼
            Button(action: {
                model.records.removeAll()
                model.lastResetDate = Calendar.current.startOfDay(for: Date())
                UserDefaults.standard.set(model.lastResetDate, forKey: "lastResetDate")
            }) {
                Text("오늘 기록 초기화")
                    .foregroundColor(.red)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
            }
            
            Spacer()
        }
        .padding()
    }
}
