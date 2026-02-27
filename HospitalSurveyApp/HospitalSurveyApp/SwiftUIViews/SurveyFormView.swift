//
//  SurveyFormView.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//

//First Screen

import SwiftUI

struct SurveyFormView: View {

    @Environment(\.managedObjectContext) private var context

    private let coreData = CoreDataManager.shared

    @State private var name = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var date = Date()

    @State private var service = 0
    @State private var support = 0
    @State private var satisfaction = 0

    @State private var showAlert = false
    @State private var alertMessage = ""

    var body: some View {

        NavigationView {

            ScrollView {

                VStack(spacing: 25) {

                    // MARK: TextFields
                    Group {
                        TextField("Name", text: $name)
                            .font(.system(size: 18))
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)

                        TextField("Email", text: $email)
                            .font(.system(size: 18))
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)

                        TextField("Phone", text: $phone)
                            .keyboardType(.numberPad)
                            .font(.system(size: 18))
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(10)
                    }

                    // MARK: DatePicker
                    DatePicker("Date",
                               selection: $date,
                               displayedComponents: .date)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(10)

                    // MARK: Star Ratings with Titles
                    VStack(alignment: .leading, spacing: 5) {
                        Text("Service")
                            .font(.headline)
                        StarRatingView(rating: $service)
                    }

                    VStack(alignment: .leading, spacing: 5) {
                        Text("Support")
                            .font(.headline)
                        StarRatingView(rating: $support)
                    }

                    VStack(alignment: .leading, spacing: 5) {
                        Text("Satisfaction")
                            .font(.headline)
                        StarRatingView(rating: $satisfaction)
                    }

                    // MARK: Buttons with Icons Only
                    HStack(spacing: 30) {

                        Button {
                            storeInCache()
                        } label: {
                            Image(systemName: "tray.and.arrow.down")
                                .font(.title)
                                .frame(width: 60, height: 60)
                                .background(Color.blue.opacity(0.2))
                                .foregroundColor(.blue)
                                .clipShape(Circle())
                        }

                        Button {
                            saveDirectly()
                        } label: {
                            Image(systemName: "square.and.arrow.down")
                                .font(.title)
                                .frame(width: 60, height: 60)
                                .background(Color.green.opacity(0.2))
                                .foregroundColor(.green)
                                .clipShape(Circle())
                        }

                        NavigationLink {
                            SurveyListView()
                        } label: {
                            Image(systemName: "list.bullet")
                                .font(.title)
                                .frame(width: 60, height: 60)
                                .background(Color.orange.opacity(0.2))
                                .foregroundColor(.orange)
                                .clipShape(Circle())
                        }

                    }
                    .padding(.top, 20)

                }
                .padding()
            }
            .navigationTitle("Hospital Survey")
            .alert(alertMessage, isPresented: $showAlert) {
                Button("OK", role: .cancel) {}
            }
        }
    }

    // MARK: Cache Logic
    private func storeInCache() {

        guard validateFields() else { return }

        let survey = createSurvey()

        SurveyQueue.shared.enqueue(survey)

        if SurveyQueue.shared.count == 3 {

            let items = SurveyQueue.shared.dequeueAll()

            for survey in items {
                coreData.saveSurvey(survey: survey, context: context)
            }

            alertMessage = "3 Surveys Saved to CoreData (Batch)"
        } else {
            alertMessage = "Stored in Cache (\(SurveyQueue.shared.count)/3)"
        }

        showAlert = true
        clearFields()
    }

    // MARK: Direct Save
    private func saveDirectly() {

        guard validateFields() else { return }

        let survey = createSurvey()

        coreData.saveSurvey(survey: survey, context: context)

        alertMessage = "Saved directly to CoreData"
        showAlert = true
        clearFields()
    }

    // MARK: Helpers
    private func createSurvey() -> Survey {
        Survey(
            id: UUID(),
            name: name,
            email: email,
            phone: phone,
            date: date,
            service: service,
            support: support,
            satisfaction: satisfaction
        )
    }

    private func clearFields() {
        name = ""
        email = ""
        phone = ""
        service = 0
        support = 0
        satisfaction = 0
    }

    // MARK: Validation
    private func validateFields() -> Bool {

        // Name validation (letters only)
        let nameRegex = "^[a-zA-Z ]+$"
        if !NSPredicate(format: "SELF MATCHES %@", nameRegex).evaluate(with: name) {
            alertMessage = "Name should contain only letters"
            showAlert = true
            return false
        }

        // Email validation (@gmail.com only)
        if !email.hasSuffix("@gmail.com") {
            alertMessage = "Email must be a valid Gmail address"
            showAlert = true
            return false
        }

        // Phone validation (10 digits only)
        let phoneRegex = "^[0-9]{10}$"
        if !NSPredicate(format: "SELF MATCHES %@", phoneRegex).evaluate(with: phone) {
            alertMessage = "Phone number must be 10 digits"
            showAlert = true
            return false
        }

        // Ratings validation (all mandatory)
        if service == 0 || support == 0 || satisfaction == 0 {
            alertMessage = "All ratings must be given"
            showAlert = true
            return false
        }

        return true
    }
}
