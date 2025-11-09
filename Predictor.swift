import CoreML

class Predictor {
    let model: LinearRegressor
    
    init() {
        let config = MLModelConfiguration()
        do {
            model = try LinearRegressor(configuration: config)
        } catch {
            fatalError("Failed to load model: \(error)")
        }
    }
    
    func predictStrengthGain(weeks: Double, currentProgress: Double) -> Double {
        let input = LinearRegressorInput(weeks: weeks, currentProgress: currentProgress)
        do {
            let output = try model.prediction(input: input)
            return output.gain
        } catch {
            print("Prediction error: \(error)")
            return 0
        }
    }
}

@objc class LinearRegressorInput: NSObject, MLFeatureProvider {
    var weeks: Double
    var currentProgress: Double
    
    init(weeks: Double, currentProgress: Double) {
        self.weeks = weeks
        self.currentProgress = currentProgress
    }
    
    var featureNames: Set<String> {
        return ["weeks", "currentProgress"]
    }
    
    func featureValue(for featureName: String) -> MLFeatureValue? {
        if featureName == "weeks" {
            return MLFeatureValue(double: weeks)
        } else if featureName == "currentProgress" {
            return MLFeatureValue(double: currentProgress)
        }
        return nil
    }
}
