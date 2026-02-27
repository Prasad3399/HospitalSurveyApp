//
//  HospitalSurveyAppApp.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//

import SwiftUI
import CoreData

@main
struct HospitalSurveyAppApp: App {

    let coreDataManager = CoreDataManager.shared

    var body: some Scene {
        WindowGroup {
            NavigationView {
                SurveyFormView()
            }
            .environment(
                \.managedObjectContext,
                coreDataManager.persistentContainer.viewContext
            )
        }
    }
}
