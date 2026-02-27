//
//  SurveyCache.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//

//Data In Cache

import Foundation

class SurveyCache {

    static let shared = SurveyCache()

    private var queue: [Survey] = []

    private init() {}

    // Add survey
    func add(_ survey: Survey) {
        queue.append(survey)
    }

    // Remove first survey
    func remove() -> Survey? {
        guard !queue.isEmpty else { return nil }
        return queue.removeFirst()
    }

    // Check empty
    var isEmpty: Bool {
        queue.isEmpty
    }

    // Count
    var count: Int {
        queue.count
    }

    // Remove all
    func removeAll() {
        queue.removeAll()
    }
}
