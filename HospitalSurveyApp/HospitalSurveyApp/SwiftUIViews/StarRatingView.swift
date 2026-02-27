//  StarRatingView.swift
//  HospitalSurveyApp
//
//  Created by SINGAREDDY SATYA PRASAD REDDY on 25/02/26.
//

//Represent Stars

import SwiftUI

struct StarRatingView: View {

    @Binding var rating: Int
    var maxRating: Int = 5

    var body: some View {

        HStack(spacing: 8) {

            ForEach(1...maxRating, id: \.self) { index in

                Image(systemName: index <= rating ? "star.fill" : "star")
                    .resizable()
                    .frame(width: 28, height: 28)
                    .foregroundColor(.yellow)
                    .onTapGesture {
                        rating = index
                    }
            }
        }
    }
}
