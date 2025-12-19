//
//  Card.swift
//  OnBoardSwiftUI

import SwiftUI
import Foundation


struct ShowCaseListModel: Identifiable {
    var id  = UUID()
    var image : String
}

var showCaseListView:[ShowCaseListModel] = [

     
    ShowCaseListModel( image: "https://fridaay.s3.ap-south-1.amazonaws.com/poster/MaayakumariPosters/Maayakumari_720x1280.webp"),

    ShowCaseListModel(image: "https://fridaay.s3.ap-south-1.amazonaws.com/poster/Kirtan/Kirtan_720x1280.webp"),
 
    ShowCaseListModel( image: "https://fridaay.s3.ap-south-1.amazonaws.com/poster/Tirandaj_Shabor/Tirandaj_Shabor_720x1280.webp"),
 
    ShowCaseListModel( image: "https://fridaay.s3.ap-south-1.amazonaws.com/poster/Happy_Pill/Happy_Pill_720x1280.webp"),
    
    ShowCaseListModel( image: "https://fridaay.s3.ap-south-1.amazonaws.com/poster/Ajantrik/FilmPosters_Ajantrik_720x1280.webp"),

]


