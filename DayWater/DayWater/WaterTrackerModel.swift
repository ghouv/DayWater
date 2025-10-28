import Foundation
import SwiftUI

struct WaterIntake: Identifiable, Codable {
    var id = UUID()
    let amount: Int // ml
    let timestamp: Date
}

class WaterTrackerModel: ObservableObject {
    @Published var dailyGoal: Int = 2000        //목표 섭취량
    @Published var records: [WaterIntake] = []  // 기록 리스트
    @Published var lastResetDate: Date = Calendar.current.startOfDay(for: Date())
    @Published var unitMl: Int = 200       // 기본 200ml

    //누적 섭취량 계ㅅ산
    var totalIntake: Int {
        records.reduce(0) { $0 + $1.amount }
    }
    
    //ㅈ날짜 기준 자동 데이터 초기화
    func resetDailyIfNeeded() {
            let today = Calendar.current.startOfDay(for: Date())
            if lastResetDate < today {
                // 새로운 날짜이면 기록 초기화
                records.removeAll()
                lastResetDate = today
                // UserDefaults 저장 (앱 재실행 시에도 확인)
                UserDefaults.standard.set(today, forKey: "lastResetDate")
            }
        }
}
