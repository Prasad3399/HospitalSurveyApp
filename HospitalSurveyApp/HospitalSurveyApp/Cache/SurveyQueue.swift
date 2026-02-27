//
//  SurveyQueue.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 25/02/26.
//


//Save Data in Queue
import Foundation

class SurveyQueue {

    static let shared = SurveyQueue()

    private var queue: [Survey] = []

    func enqueue(_ survey: Survey) {
        queue.append(survey)
    }

    func dequeueAll() -> [Survey] {
        let items = queue
        queue.removeAll()
        return items
    }

    var count: Int {
        queue.count
    }

    func clear() {
        queue.removeAll()
    }
}
