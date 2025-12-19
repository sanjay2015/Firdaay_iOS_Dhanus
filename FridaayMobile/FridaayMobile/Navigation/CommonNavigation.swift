////
////  CommonNavigation.swift
////  FridaayMobile
////
////  Created by InovatrikPc on 12/09/23.
////
//
//import SwiftUI
//
//
//public enum Screens:Int{
//    case splashScreen = 100
//    case signin = 101
//    case signup = 102
//    case otpverify = 103
//}
//
//typealias AssocType = View
//public typealias ScreenNaviagtionCallBack = (Binding<Screens>,  any View)->Void
//
//public var naviagtionTo: ScreenNaviagtionCallBack?
//
//struct CommonNavigation: View {
//    
//    @Binding  var screenName:Screens
//    @State var navEnable:Bool = false
//    @State var currentView: AnyView = AnyView(Text(""))
//    @State var viewToDisplay:any AssocType = Text("")
//    public typealias ScreenNaviagtionMutableCallBack = (Binding<Screens>,inout CommonNavigation)->Void
//    
//    mutating func performMutatingMethod(screenName:Binding<Screens>,callback:ScreenNaviagtionMutableCallBack){
//        callback(screenName,&self)
//    }
//    
//    init(screenIndex: Int, navEnable: Bool) {
//screenName = Screens(rawValue: screenIndex) ?? .splashScreen
//       
//        self.navEnable = navEnable
//       // naviagtionTo = updateScreen
//        print(" naviation updated state \(naviagtionTo != nil) ")
//       
//    }
//    mutating func updateScreen(screenName:Binding<Screens>){
//      
//        self._screenName = screenName
//        navEnable = true
//        //currentView = AnyView(view)
//        print("values update scree called \(screenName) afte update \(screenName)")
//        
//    }
//    var body: some View {
//        switch screenName {
//        case .splashScreen:
//            ContentView()
//        case .signin:
//            LoginView()
//        case .signup:
//            SignUpView()
//        case .otpverify:
//            OtpVerifyView(emailAddress: "raj@Raj")
//        }
//       
//    }
//    
//  func  getCurrentView(screenName:Screens)->AnyView
//    {
//        switch screenName {
//        case .splashScreen:
//          return currentView
//        case .signin:
//            return  currentView
//
//        case .signup:
//            return   currentView
//
//        case .otpverify:
//            return   currentView
//        default:
//            Text("No View Found").foregroundColor(.black)
//
//        }
//       
//    }
//    
//}
//
//struct CommonNavigation_Previews: PreviewProvider {
// 
//    static var previews: some View {
//    CommonNavigation(screenIndex:  102,navEnable:true )
//    }
//}
//
//func CommonNavigationTrigger(){
//    
//}
//
