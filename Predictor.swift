import Foundation

class Predictor {
    // Simple linear regression predictor
    // This provides a fallback implementation until a proper ML model is trained

    func predictStrengthGain(weeks: Double, currentProgress: Double) -> Double {
        // Simple linear model: gain = baseGainPerWeek * weeks + progressMultiplier * currentProgress
        // These coefficients can be tuned based on actual training data
        let baseGainPerWeek = 0.5  // Expected 0.5% gain per week
        let progressMultiplier = 0.02  // 2% of current progress contributes to future gain

        let predictedGain = (baseGainPerWeek * weeks) + (progressMultiplier * currentProgress)
        return max(0, predictedGain)  // Ensure non-negative prediction
    }

    func predictFutureWeight(weeks: Double, currentWeight: Double, avgGainPerWeek: Double) -> Double {
        // Predict future weight based on current trajectory
        return currentWeight + (avgGainPerWeek * weeks)
    }

    func estimateOneRepMax(weight: Double, reps: Int) -> Double {
        // Epley formula: 1RM = weight * (1 + reps/30)
        guard reps > 0 && reps < 30 else { return weight }
        return weight * (1 + Double(reps) / 30.0)
    }
}
