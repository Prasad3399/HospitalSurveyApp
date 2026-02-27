//
//
//  SurveyListView.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//

//second Screen

import SwiftUI
import CoreData

struct SurveyListView: View {

    // Access CoreData context
    @Environment(\.managedObjectContext) private var context

    // Auto-updating fetch request
    @FetchRequest(
        sortDescriptors: [
            NSSortDescriptor(
                keyPath: \SurveyEntity.date,
                ascending: false
            )
        ],
        animation: .default
    )
    private var surveys: FetchedResults<SurveyEntity>

    var body: some View {

        List {

            ForEach(surveys, id: \.id) { entity in

                NavigationLink {

                    // Navigate to UIKit screen
                    SurveyDetailWrapper(
                        survey: convertToSurvey(entity)
                    )

                } label: {

                    VStack(alignment: .leading, spacing: 6) {

                        Text(entity.name ?? "")
                            .font(.headline)

                        Text(entity.email ?? "")
                            .foregroundColor(.gray)

                        Text(
                            entity.date ?? Date(),
                            style: .date
                        )
                        .font(.caption)
                        .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 4)
                }
            }
            .onDelete(perform: deleteSurvey)
        }
        .navigationTitle("Saved Surveys")
        .toolbar {
            EditButton()
        }
    }

    // MARK: Delete
    private func deleteSurvey(at offsets: IndexSet) {

        for index in offsets {
            context.delete(surveys[index])
        }

        do {
            try context.save()
        } catch {
            print("Delete error:", error)
        }
    }

    // MARK: Convert CoreData → Model
    private func convertToSurvey(_ entity: SurveyEntity) -> Survey {

        Survey(
            id: entity.id ?? UUID(),
            name: entity.name ?? "",
            email: entity.email ?? "",
            phone: entity.phone ?? "",
            date: entity.date ?? Date(),
            service: Int(entity.service),
            support: Int(entity.support),
            satisfaction: Int(entity.satisfaction)
        )
    }
}
