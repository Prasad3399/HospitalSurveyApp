//
//  SaveSurveyOperation.swift
//  HospitalSurveyApp
//

//Process for saving Operations

import Foundation

class SaveSurveyOperation {

    static let shared = SaveSurveyOperation()

    private let operationQueue = OperationQueue()

    private init() {

        operationQueue.name = "SurveyBatchSaveQueue"

        // Serial queue (important for CoreData safety)
        operationQueue.maxConcurrentOperationCount = 1
    }

    // MARK: - Batch Save Queue → CoreData

    func saveBatchToCoreData() {

        operationQueue.addOperation {

            print("Batch save started")

            var surveysToSave: [Survey] = []

            // Collect all cached surveys
            while !SurveyCache.shared.isEmpty {

                if let survey = SurveyCache.shared.remove() {
                    surveysToSave.append(survey)
                }
            }

            // Save all at once (better performance)
            if !surveysToSave.isEmpty {

                CoreDataManager.shared.saveBatch(surveys: surveysToSave)

                print("Saved \(surveysToSave.count) surveys to CoreData")
            }

            print("Batch save finished")
        }
    }
}
