//
//  SurveyDetailViewController.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//

import UIKit

class SurveyDetailViewController: UIViewController {

    // MARK: Outlets
    
    @IBOutlet weak var nameLabel: UILabel!
    
    @IBOutlet weak var emailLabel: UILabel!
    
    @IBOutlet weak var phoneLabel: UILabel!
    
    @IBOutlet weak var dateLabel: UILabel!
    
    @IBOutlet weak var serviceLabel: UILabel!
    
    @IBOutlet weak var supportLabel: UILabel!
    
    @IBOutlet weak var satisfactionLabel: UILabel!
    
    
    var survey: Survey?

    override func viewDidLoad() {
        super.viewDidLoad()
        configureUI()
    }

    private func configureUI() {

        guard let survey = survey else { return }

        nameLabel.text = "Name: \(survey.name)"
        emailLabel.text = "Email: \(survey.email)"
        phoneLabel.text = "Phone: \(survey.phone)"
        dateLabel.text = "Date: \(survey.date.formatted(date: .abbreviated, time: .omitted))"
        serviceLabel.text = "Service: \(survey.service) /5 "
        supportLabel.text = "Support: \(survey.support) /5"
        satisfactionLabel.text = "Satisfaction: \(survey.satisfaction) /5"
    }
}
