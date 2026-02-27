//
//  Survey.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//

//Server Module File


import Foundation

struct Survey: Identifiable, Equatable {

    let id: UUID
    let name: String
    let email: String
    let phone: String
    let date: Date
    let service: Int
    let support: Int
    let satisfaction: Int
}
