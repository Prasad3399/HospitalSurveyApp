//
//  SurveyDetailWrapper.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 24/02/26.
//

//SwiftUI - Storyboard
import SwiftUI

struct SurveyDetailWrapper: UIViewControllerRepresentable {

    var survey: Survey

    func makeUIViewController(context: Context) -> SurveyDetailViewController {

        let storyboard = UIStoryboard(name: "SurveyDetail", bundle: nil)

        let vc = storyboard.instantiateViewController(
            withIdentifier: "SurveyDetailVC"
        ) as! SurveyDetailViewController

        vc.survey = survey

        return vc
    }

    func updateUIViewController(_ uiViewController: SurveyDetailViewController,
                                context: Context) {
    }
}
