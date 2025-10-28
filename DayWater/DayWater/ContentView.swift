import SwiftUI

struct ContentView: View
{
    @StateObject private var model = WaterTrackerModel()
    @State private var showSettings = false
    @Environment(\.scenePhase) private var scenePhase

    
    var body: some View
    {
        NavigationView
        {
            VStack (spacing: 20)
            {
                // 원형 진행률 그래프
                CircularProgressView(progress: Double(model.totalIntake) / Double(model.dailyGoal))
                        .padding()
                    Text("\(model.totalIntake)ml / \(model.dailyGoal)ml")
                        .font(.headline)
                //진행률 그래프
                ProgressView(value: Double(model.totalIntake), total: Double(model.dailyGoal))
                                .progressViewStyle(.linear)
                                .padding()
                            //현재 누적/목표치
                            Text("\(model.totalIntake)ml / \(model.dailyGoal)ml")
                                .font(.headline)
                
                //사용자 지정 단위 물 추가 버튼
                Button(action: {
                    model.records.append(WaterIntake(amount: model.unitMl, timestamp: Date()))
                }) {
                    Text("\(model.unitMl)ml 추가")
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                
                //시간별 기록 리스트
                List(model.records.reversed()) { record in
                    HStack {
                        Text("\(record.amount)ml")
                        Spacer()
                        Text(record.timestamp.formatted(date: .omitted, time: .shortened))
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
            .padding()
            .navigationBarTitle("DayWater", displayMode: .inline)
                        .navigationBarItems(trailing:
                            Button(action: {
                                showSettings = true
                            }) {
                                Image(systemName: "gearshape")
                                    .imageScale(.large)
                            }
                        )
                        .sheet(isPresented: $showSettings) {
                            SettingsView(dailyGoal: $model.dailyGoal, model: model)
                        }

            .onAppear {
                // 앱 실행 시 체크
                if let savedDate = UserDefaults.standard.object(forKey: "lastResetDate") as? Date {
                    model.lastResetDate = savedDate
                }
                model.resetDailyIfNeeded()
            }
            .onChange(of: scenePhase) { oldValue, newPhase in
                if newPhase == .active {
                    model.resetDailyIfNeeded()
                }
            }
        
        }
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}


