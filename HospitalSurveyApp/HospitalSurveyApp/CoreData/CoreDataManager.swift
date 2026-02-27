//
//  CoreDataManager.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//


//Persistant Data Storage

import Foundation
import CoreData

class CoreDataManager {

    static let shared = CoreDataManager()

    // MARK: Persistent Container
    let persistentContainer: NSPersistentContainer

    init() {
        persistentContainer = NSPersistentContainer(name: "HospitalSurvey")
        persistentContainer.loadPersistentStores { _, error in
            if let error = error {
                fatalError("CoreData failed to load: \(error)")
            }
        }
    }

    // MARK: Context
    var context: NSManagedObjectContext {
        persistentContainer.viewContext
    }

    // MARK: Save Single Survey
    func saveSurvey(survey: Survey, context: NSManagedObjectContext? = nil) {

        let ctx = context ?? self.context

        let entity = SurveyEntity(context: ctx)

        entity.id = survey.id
        entity.name = survey.name
        entity.email = survey.email
        entity.phone = survey.phone
        entity.date = survey.date
        entity.service = Int32(survey.service)
        entity.support = Int32(survey.support)
        entity.satisfaction = Int32(survey.satisfaction)

        saveContext(ctx)
    }

    // MARK: Batch Save (For Queue)
    func saveBatch(surveys: [Survey]) {

        let ctx = context

        for survey in surveys {

            let entity = SurveyEntity(context: ctx)

            entity.id = survey.id
            entity.name = survey.name
            entity.email = survey.email
            entity.phone = survey.phone
            entity.date = survey.date
            entity.service = Int32(survey.service)
            entity.support = Int32(survey.support)
            entity.satisfaction = Int32(survey.satisfaction)
        }

        saveContext(ctx)
    }

    // MARK: Fetch All Surveys
    func fetchSurveys() -> [SurveyEntity] {

        let request: NSFetchRequest<SurveyEntity> = SurveyEntity.fetchRequest()
        request.sortDescriptors = [
            NSSortDescriptor(key: "date", ascending: false)
        ]

        do {
            return try context.fetch(request)
        } catch {
            print("Fetch error:", error)
            return []
        }
    }

    // MARK: Delete Survey
    func deleteSurvey(_ survey: SurveyEntity) {

        context.delete(survey)
        saveContext(context)
    }

    // MARK: Delete All (Optional)
    func deleteAll() {

        let fetchRequest: NSFetchRequest<NSFetchRequestResult> =
            SurveyEntity.fetchRequest()

        let batchDelete = NSBatchDeleteRequest(fetchRequest: fetchRequest)

        do {
            try context.execute(batchDelete)
            saveContext(context)
        } catch {
            print("Delete all error:", error)
        }
    }

    // MARK: Save Context Helper
    private func saveContext(_ context: NSManagedObjectContext) {

        if context.hasChanges {
            do {
                try context.save()
            } catch {
                print("Context save error:", error)
            }
        }
    }
}
