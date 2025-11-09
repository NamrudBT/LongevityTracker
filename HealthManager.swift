import HealthKit

class HealthManager: ObservableObject {
    let healthStore = HKHealthStore()
    @Published var heartRate: Double = 0
    @Published var bloodPressureSys: Double = 0
    @Published var bloodPressureDia: Double = 0
    @Published var restingHeartRate: Double = 0
    @Published var bodyWeight: Double = 0
    
    func requestAuthorization() {
        guard HKHealthStore.isHealthDataAvailable() else { return }
        let types: Set = [
            HKQuantityType(.heartRate),
            HKQuantityType(.bloodPressureSystolic),
            HKQuantityType(.bloodPressureDiastolic),
            HKQuantityType(.restingHeartRate),
            HKQuantityType(.bodyMass)
        ]
        healthStore.requestAuthorization(toShare: nil, read: types) { success, error in
            if let error = error {
                print("Authorization error: \(error)")
                return
            }
            if success {
                self.startQueries()
            }
        }
    }
    
    func startQueries() {
        startObserverQuery(for: .heartRate) { self.heartRate = $0 }
        startObserverQuery(for: .bloodPressureSystolic) { self.bloodPressureSys = $0 }
        startObserverQuery(for: .bloodPressureDiastolic) { self.bloodPressureDia = $0 }
        startObserverQuery(for: .restingHeartRate) { self.restingHeartRate = $0 }
        startObserverQuery(for: .bodyMass) { self.bodyWeight = $0 }
    }
    
    private func startObserverQuery(for typeId: HKQuantityTypeIdentifier, update: @escaping (Double) -> Void) {
        let type = HKQuantityType(typeId)
        let query = HKObserverQuery(sampleType: type, predicate: nil) { _, _, error in
            if let error = error {
                print("Observer query error: \(error)")
                return
            }
            self.fetchLatest(for: typeId) { update($0) }
        }
        healthStore.execute(query)
    }
    
    private func fetchLatest(for typeId: HKQuantityTypeIdentifier, completion: @escaping (Double) -> Void) {
        let type = HKQuantityType(typeId)
        let sort = NSSortDescriptor(key: HKSampleSortIdentifierStartDate, ascending: false)
        let query = HKSampleQuery(sampleType: type, predicate: nil, limit: 1, sortDescriptors: [sort]) { _, samples, error in
            if let error = error {
                print("Sample query error: \(error)")
                return
            }
            if let sample = samples?.first as? HKQuantitySample {
                let unit: HKUnit = typeId == .bodyMass ? .pound() : (typeId == .heartRate || typeId == .restingHeartRate ? .count().unitDivided(by: .minute()) : .millimeterOfMercury())
                let value = sample.quantity.doubleValue(for: unit)
                DispatchQueue.main.async {
                    completion(value)
                }
            } else {
                print("No sample found for \(typeId)")
            }
        }
        healthStore.execute(query)
    }
}
