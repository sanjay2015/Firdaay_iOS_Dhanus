//
//  SubscriptionView.swift
//  FridaayMobile
//
//  Created by Inovatrik on 09/01/24.
//

import SwiftUI
import FridaayOttCore
import WebKit


enum CurrencyType: String, CaseIterable, Identifiable {
    case gbp = "GBP"
    case usd = "USD"
    case aed = "AED"
    case aud = "AUD"
    case brl = "BRL"
    case eur = "EUR"
    case inr = "INR"

    var id: String { self.rawValue }

    var symbol: String {
        switch self {
        case .gbp:
            return "£"
        case .usd:
            return "$"
        case .aed:
            return "د.إ"
        case .aud:
            return "A$"
        case .brl:
            return "R$"
        case .eur:
            return "€"
        case .inr:
            return "₹"
        }
    }
}

struct SubscriptionView: View {
    @State var isChangeBoxShape = true
    @State var isLoadPaymentView = false
    @State var selectedIndex: Int = 0
    @State private var isLoadingRk = false
    @State var getProfPic = ""
    @State var selectedCurrency:CurrencyType
    
    @StateObject var subscriptionListViewModel: SubscriptionViewModel = SubscriptionViewModel()
    @Inject
    var userDefaults: UserDefaultSource?
    @Environment(\.presentationMode) var presentationMode: Binding<PresentationMode>
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @State var isNavigateToHome = false
    @State var profileImage:String = ""
    @State var profileName:String = ""
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            GeometryReader { geometry in
                ZStack(alignment: .top){
                    Color.black
                        .ignoresSafeArea()
                    VStack(alignment: .leading){
                        Button(action: {
                            if(appDelegate.appNotificationManager().notificationCode == 102){
                                isNavigateToHome = true
                            }else{
                                presentationMode.wrappedValue.dismiss()
                            }
                        }){
                            HStack(){
                                Image(systemName: "chevron.backward")
                                    .resizable()
                                    .scaledToFit()
                                    .foregroundColor(.white)
                                    .frame(width: 24,height: 24)
                                    .padding(.leading,15)
                                Text("Back")
                                    .foregroundStyle(.white)
                                    .font(.system(size: 24))
                                
                            }
                            NavigationLink("",destination: LandingUIView(profileImage,profileName),isActive: $isNavigateToHome)
                        }
                        .padding(.top,20)
                        .padding(.bottom,20)
                        ScrollView(showsIndicators: false){
                            VStack{
                                Text(LocalizedStringKey("action_choose_plan_head"))
                                    .foregroundStyle(.white)
                                    .font(.system(size: 32,weight: .semibold))
                                    .lineLimit(2)
                                    .multilineTextAlignment(.leading)
                                    .padding(.all,5)
                                    .padding(.bottom, 20)
                                VStack{
                                    HStack{
                                        Image(systemName: "checkmark")
                                            .resizable()
                                            .foregroundStyle(.blue)
                                            .frame(width: 25,height: 20,alignment: .leading)
                                            .scaledToFit()
                                        Text(LocalizedStringKey("action_ad_free_text"))
                                            .foregroundStyle(.white)
                                            .font(.system(size: 26,weight: .semibold))
                                            .padding(.leading,20)
                                        Spacer()
                                    }
                                    .padding(.top,5)
                                    HStack{
                                        Image(systemName: "checkmark")
                                            .resizable()
                                            .foregroundStyle(.blue)
                                            .frame(width: 25,height: 20,alignment: .leading)
                                            .scaledToFit()
                                        Text(LocalizedStringKey("action_recommendations_text"))
                                            .foregroundStyle(.white)
                                            .font(.system(size: 26,weight: .semibold))
                                            .padding(.leading,20)
                                        Spacer()
                                    }
                                    .padding(.top,5)
                                    HStack{
                                        Image(systemName: "checkmark")
                                            .resizable()
                                            .foregroundStyle(.blue)
                                            .frame(width: 25,height: 20,alignment: .leading)
                                            .scaledToFit()
                                        Text(LocalizedStringKey("action_change_cancel_plan_text"))
                                            .foregroundStyle(.white)
                                            .font(.system(size: 26,weight: .semibold))
                                            .padding(.leading,20)
                                        Spacer()
                                    }
                                    .padding(.top,5)
                                }
                                .padding(.leading,15)
                                .padding(.bottom,Constants.kHeight * 0.04)
                                ScrollView(.horizontal,showsIndicators: false){
                                    HStack{
                                        ForEach(0..<subscriptionListViewModel.getSubscriptionItemsListCount(),id: \.self) { qualityIndex in
                                            Button(action: {
                                                selectedIndex = qualityIndex
                                                isChangeBoxShape = true
                                                print("Quality Index -> \(qualityIndex) >>> ID -> \(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: qualityIndex))  >>> Token https://www.fridaay.com/#/payment?type=subscription&content_id=\(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: selectedIndex))&token=\(userDefaults?.accessToken ?? "")")
                                            }){
                                                VStack {
                                                    Text(subscriptionListViewModel.getSubscriptionTitle(parentIndex: qualityIndex))
                                                        .foregroundStyle(.white)
                                                        .font(.system(size: 24,weight: .semibold))
                                                        .frame(width: Constants.kWidth * 0.20,height: Constants.kHeight * 0.10)
                                                        .background(.blue)
                                                        .cornerRadius(10)
                                                    
                                                    
                                                    Spacer().frame(height: 0)
                                                    
                                                    Image(systemName: "arrowtriangle.down.fill")
                                                        .resizable()
                                                        .foregroundStyle(selectedIndex == qualityIndex ? .blue : .clear)
                                                        .frame(width: 50,height: 20)
                                                        .padding(.bottom,20)
                                                    
                                                    
                                                    
                                                    //                                        Text(subscriptionListViewModel.getSubscriptionVideoQuality(parentIndex: qualityIndex))
                                                    //                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                    //                                            .font(.system(size: 20,weight: .semibold))
                                                    //                                            .padding(.bottom,10)
                                                    //                                            .overlay(
                                                    //                                                VStack {
                                                    //                                                    Spacer()
                                                    //                                                    Rectangle().frame(width: Constants.kWidth, height: 2)
                                                    //                                                        .foregroundColor(.white)
                                                    //                                                }
                                                    //                                            ).padding(.bottom,20)
                                                    
                                                    Text(subscriptionListViewModel.getSubscriptionVideoResolution(parentIndex: qualityIndex))
                                                        .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                        .font(.system(size: 24,weight: .semibold))
                                                        .padding(.bottom,20)
                                                        .overlay(
                                                            VStack {
                                                                Spacer()
                                                                Rectangle().frame(width: Constants.kWidth, height: 2)
                                                                    .foregroundColor(.white)
                                                            }
                                                        ).padding(.bottom,20)
                                                    
                                                    //                                        HStack{
                                                    //                                            Text(subscriptionListViewModel.getSubscriptionDeviceCount(parentIndex: qualityIndex))
                                                    //                                                .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                    //                                                .font(.system(size: 20,weight: .semibold))
                                                    //
                                                    //                                            Text("devices")
                                                    //                                                .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                    //                                                .font(.system(size: 20,weight: .semibold))
                                                    //
                                                    //                                        }
                                                    //                                        .padding(.bottom,10)
                                                    //                                        .overlay(
                                                    //                                            VStack {
                                                    //                                                Spacer()
                                                    //                                                Rectangle().frame(width: Constants.kWidth, height: 2)
                                                    //                                                    .foregroundColor(.white)
                                                    //                                            }
                                                    //                                        ).padding(.bottom,20)
                                                    ForEach(0..<subscriptionListViewModel.getSubscriptionDevicesNameCount(parentIndex: qualityIndex),id: \.self){childIndex in
                                                        VStack{
                                                            //                                                Image(systemName: "iphone")
                                                            //                                                    .resizable()
                                                            //                                                    .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            //                                                    .frame(width: 25,height: 40)
                                                            //                                                    .padding(.bottom,6)
                                                            //                                                Text(subscriptionListViewModel.getSubscriptionSupportedDevices(parentIndex: qualityIndex, index: childIndex))
                                                            //                                                    .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            //                                                    .font(.system(size: 22,weight: .semibold))
                                                            //                                                    .padding(.bottom,20)
                                                        }
                                                    }
                                                    HStack {
                                                        Text(subscriptionListViewModel.getSubscriptionPackageDays(parentIndex: qualityIndex))
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            .font(.system(size: 24,weight: .semibold))
                                                        Text("days")
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            .font(.system(size: 24,weight: .semibold))
                                                    }
                                                    .padding(.bottom,20)
                                                    .overlay(
                                                        VStack {
                                                            Spacer()
                                                            Rectangle().frame(width: Constants.kWidth, height: 2)
                                                                .foregroundColor(.white)
                                                        }
                                                    ).padding(.bottom,20)
                                                    
                                                    HStack {
                                                        Text(subscriptionListViewModel.getSymbol(parentIndex: qualityIndex) ?? "")
                                                            .font(.system(size: 24,weight: .bold))
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                        //                                            Image(systemName: selectedCurrency.id)
                                                        //                                                .resizable()
                                                        //                                                .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                        //                                                .frame(width: 12,height: 18)
                                                        Text(subscriptionListViewModel.getSubscriptionPackagePrice(parentIndex: qualityIndex))
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            .font(.system(size: 24,weight: .semibold))
                                                    }
                                                    .padding(.bottom,20)
                                                    .overlay(
                                                        VStack {
                                                            Spacer()
                                                            Rectangle().frame(width: Constants.kWidth, height: 2)
                                                                .foregroundColor(.white)
                                                        }
                                                    ).padding(.bottom,20)
                                                    
                                                }
                                            }
                                            .padding(.trailing,Constants.kWidth * 0.10)
                                        }
                                    }
                                }
                                .padding(.leading,Constants.kWidth * 0.05)
                                .padding(.trailing,Constants.kWidth * 0.05)
                                OttButtonView(
                                    buttonText: LocalizedStringKey("action_next"),
                                    buttonColor: isChangeBoxShape ? Color(ColorPalette.ottOceanBlue) : Color(ColorPalette.ott_palette_grey_500),
                                    buttonBorderColor: isChangeBoxShape ? Color(ColorPalette.ottOceanBlue) : Color(ColorPalette.ott_palette_grey_500),
                                    buttonTextColor: .white,
                                    width: Constants.kWidth * 0.95,
                                    height: Constants.kHeight * 0.05,
                                    textSize: 20,
                                    onTapAction: {
                                        //                            if(isChangeBoxShape == true){
                                        //                                isLoadPaymentView = true
                                        //                            }else{
                                        //                                isLoadPaymentView = false
                                        //                            }
                                        //                            isChangeBoxShape ? print("Value is \(isChangeBoxShape)") : print("Value is \(isChangeBoxShape)")
                                        Task{
                                            await AppPaymentUtils().getProducts(productIDs: [subscriptionListViewModel.getSubscriptionProductId(parentIndex:selectedIndex )],callBack: {trans in
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                                    // Call the method from the ViewModel
                                                    self.subscriptionListViewModel.saveSubcriptionTransaction(trans: trans,callBack: {
                                                        print("payment subcription called succss in view ")
                                                        isLoadingRk = true
                                                    } )
                                                    
                                                }
                                                
                                            })
                                        }
                                    }
                                )
                                //                    .sheet(isPresented: $isLoadPaymentView){
                                //                        SwiftUIWebView(url: URL(string: "http://15.207.154.201/option1/#/payment?type=subscription&content_id=\(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: selectedIndex))&token=\(userDefaults?.accessToken ?? "")")!)
                                ////                            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
                                ////                            .ignoresSafeArea()
                                //                    }
                                .sheet(isPresented: $isLoadPaymentView){
                                    if(!isLoadingRk) {
                                        VStack(alignment: .leading){
                                            Button(action: {
                                                isLoadPaymentView = false
                                            }) {
                                                HStack {
                                                    Image(systemName: "chevron.backward") // set image here
                                                        .aspectRatio(contentMode: .fit)
                                                        .foregroundColor(.blue)
                                                    Text("Go back")
                                                        .foregroundStyle(.blue)
                                                }
                                            }
                                            .padding(.top,10)
                                            .padding(.leading,10)
                                            
                                            WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=subscription&content_id=\(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: selectedIndex))&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isLoadPaymentView,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                
                                                print("\(status)   get the trigger value event \(isLoadingRk)")
                                                isLoadingRk = true
                                                isLoadPaymentView = false
                                                
                                            })
                                        }
                                    }
                                }
                                .padding(.top, Constants.kHeight * 0.03)
                                NavigationLink("",destination: PaymentSuccessView(isWebviewStatus: isLoadingRk, getSelectedIconFromSuccess: getProfPic),isActive: $isLoadingRk)
                            }
                        }
                    }
                }   .edgesIgnoringSafeArea( [])
                    .navigationBarHidden(true)
                    .onAppear(){
                        printLog("Notification Code -> \(appDelegate.appNotificationManager().notificationCode)")
                        subscriptionListViewModel.callSubscriptionItemList(viewCallBack: {
                            if(subscriptionListViewModel.getSubscriptionItemsListCount()>1){
                                selectedIndex = 1}
                        }, viewErrorCallBack: {
                            errorResponse in
                            printLog("Error Response >>> \(errorResponse)")
                        })
                        DispatchQueue
                            .main
                            .asyncAfter(deadline:
                                    .now() + 1) {
                                        print("Subscription List Count -> \(subscriptionListViewModel.getSubscriptionItemsListCount())")
                                    }
                    }
                    .onDisappear(){
                        appDelegate.appNotificationManager().navigateToScreen = ""
                        appDelegate.appNotificationManager().notificationCode = 0
                        printLog("Subscription View on disappear called >>>>")
                    }
                
            }
        }else if horizontalSizeClass == .compact{
            GeometryReader { geometry in
                ZStack(alignment: .top){
                    Color.black
                        .ignoresSafeArea()
                    VStack(alignment: .leading){
                        Button(action: {
                            if(appDelegate.appNotificationManager().notificationCode == 102){
                                isNavigateToHome = true
                            }else{
                                presentationMode.wrappedValue.dismiss()
                            }
                        }){
                            HStack(){
                                Image(systemName: "chevron.backward")
                                    .resizable()
                                    .scaledToFit()
                                    .foregroundColor(.white)
                                    .frame(width: 16,height: 16)
                                    .padding(.leading,15)
                                Text("Back")
                                    .foregroundStyle(.white)
                                    .font(.system(size: 18))
                                
                            }
                            NavigationLink("",destination: LandingUIView(profileImage,profileName),isActive: $isNavigateToHome)
                        }
                        
                        .padding(.bottom,20)
                        ScrollView(showsIndicators: false){
                            VStack{
                                Text(LocalizedStringKey("action_choose_plan_head"))
                                    .foregroundStyle(.white)
                                    .font(.system(size: 28,weight: .semibold))
                                    .lineLimit(2)
                                    .multilineTextAlignment(.leading)
                                    .padding(.all,5)
                                VStack{
                                    HStack{
                                        Image(systemName: "checkmark")
                                            .resizable()
                                            .foregroundStyle(.blue)
                                            .frame(width: 25,height: 20,alignment: .leading)
                                            .scaledToFit()
                                        Text(LocalizedStringKey("action_ad_free_text"))
                                            .foregroundStyle(.white)
                                            .font(.system(size: 18,weight: .semibold))
                                            .padding(.leading,5)
                                        Spacer()
                                    }
                                    .padding(.top,5)
                                    HStack{
                                        Image(systemName: "checkmark")
                                            .resizable()
                                            .foregroundStyle(.blue)
                                            .frame(width: 25,height: 20,alignment: .leading)
                                            .scaledToFit()
                                        Text(LocalizedStringKey("action_recommendations_text"))
                                            .foregroundStyle(.white)
                                            .font(.system(size: 18,weight: .semibold))
                                            .padding(.leading,5)
                                        Spacer()
                                    }
                                    .padding(.top,5)
                                    HStack{
                                        Image(systemName: "checkmark")
                                            .resizable()
                                            .foregroundStyle(.blue)
                                            .frame(width: 25,height: 20,alignment: .leading)
                                            .scaledToFit()
                                        Text(LocalizedStringKey("action_change_cancel_plan_text"))
                                            .foregroundStyle(.white)
                                            .font(.system(size: 18,weight: .semibold))
                                            .padding(.leading,5)
                                        Spacer()
                                    }
                                    .padding(.top,5)
                                }
                                .padding(.leading,15)
                                .padding(.bottom,30)
                                ScrollView(.horizontal,showsIndicators: false){
                                    HStack{
                                        ForEach(0..<subscriptionListViewModel.getSubscriptionItemsListCount(),id: \.self) { qualityIndex in
                                            Button(action: {
                                                selectedIndex = qualityIndex
                                                isChangeBoxShape = true
                                                print("Quality Index -> \(qualityIndex) >>> ID -> \(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: qualityIndex))  >>> Token https://www.fridaay.com/#/payment?type=subscription&content_id=\(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: selectedIndex))&token=\(userDefaults?.accessToken ?? "")")
                                            }){
                                                VStack {
                                                    Text(subscriptionListViewModel.getSubscriptionTitle(parentIndex: qualityIndex))
                                                        .foregroundStyle(.white)
                                                        .font(.system(size: 20,weight: .semibold))
                                                        .frame(width: 120,height: 90)
                                                        .background(.blue)
                                                        .cornerRadius(10)
                                                    
                                                    
                                                    Spacer().frame(height: 0)
                                                    
                                                    Image(systemName: "arrowtriangle.down.fill")
                                                        .resizable()
                                                        .foregroundStyle(selectedIndex == qualityIndex ? .blue : .clear)
                                                        .frame(width: 20,height: 10)
                                                        .padding(.bottom,20)
                                                    
                                                    
                                                    
                                                    //                                        Text(subscriptionListViewModel.getSubscriptionVideoQuality(parentIndex: qualityIndex))
                                                    //                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                    //                                            .font(.system(size: 20,weight: .semibold))
                                                    //                                            .padding(.bottom,10)
                                                    //                                            .overlay(
                                                    //                                                VStack {
                                                    //                                                    Spacer()
                                                    //                                                    Rectangle().frame(width: Constants.kWidth, height: 2)
                                                    //                                                        .foregroundColor(.white)
                                                    //                                                }
                                                    //                                            ).padding(.bottom,20)
                                                    
                                                    Text(subscriptionListViewModel.getSubscriptionVideoResolution(parentIndex: qualityIndex))
                                                        .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                        .font(.system(size: 20,weight: .semibold))
                                                        .padding(.bottom,10)
                                                        .overlay(
                                                            VStack {
                                                                Spacer()
                                                                Rectangle().frame(width: Constants.kWidth, height: 2)
                                                                    .foregroundColor(.white)
                                                            }
                                                        ).padding(.bottom,20)
                                                    
                                                    //                                        HStack{
                                                    //                                            Text(subscriptionListViewModel.getSubscriptionDeviceCount(parentIndex: qualityIndex))
                                                    //                                                .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                    //                                                .font(.system(size: 20,weight: .semibold))
                                                    //
                                                    //                                            Text("devices")
                                                    //                                                .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                    //                                                .font(.system(size: 20,weight: .semibold))
                                                    //
                                                    //                                        }
                                                    //                                        .padding(.bottom,10)
                                                    //                                        .overlay(
                                                    //                                            VStack {
                                                    //                                                Spacer()
                                                    //                                                Rectangle().frame(width: Constants.kWidth, height: 2)
                                                    //                                                    .foregroundColor(.white)
                                                    //                                            }
                                                    //                                        ).padding(.bottom,20)
                                                    ForEach(0..<subscriptionListViewModel.getSubscriptionDevicesNameCount(parentIndex: qualityIndex),id: \.self){childIndex in
                                                        VStack{
                                                            //                                                Image(systemName: "iphone")
                                                            //                                                    .resizable()
                                                            //                                                    .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            //                                                    .frame(width: 25,height: 40)
                                                            //                                                    .padding(.bottom,6)
                                                            //                                                Text(subscriptionListViewModel.getSubscriptionSupportedDevices(parentIndex: qualityIndex, index: childIndex))
                                                            //                                                    .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            //                                                    .font(.system(size: 22,weight: .semibold))
                                                            //                                                    .padding(.bottom,20)
                                                        }
                                                    }
                                                    HStack {
                                                        Text(subscriptionListViewModel.getSubscriptionPackageDays(parentIndex: qualityIndex))
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            .font(.system(size: 20,weight: .semibold))
                                                        Text("days")
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            .font(.system(size: 20,weight: .semibold))
                                                    }
                                                    .padding(.bottom,10)
                                                    .overlay(
                                                        VStack {
                                                            Spacer()
                                                            Rectangle().frame(width: Constants.kWidth, height: 2)
                                                                .foregroundColor(.white)
                                                        }
                                                    ).padding(.bottom,20)
                                                    
                                                    HStack {
                                                        Text(subscriptionListViewModel.getSymbol(parentIndex: qualityIndex) ?? "")
                                                            .font(.system(size: 20,weight: .bold))
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                        //                                            Image(systemName: selectedCurrency.id)
                                                        //                                                .resizable()
                                                        //                                                .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                        //                                                .frame(width: 12,height: 18)
                                                        Text(subscriptionListViewModel.getSubscriptionPackagePrice(parentIndex: qualityIndex))
                                                            .foregroundStyle(selectedIndex == qualityIndex ? .blue : .white)
                                                            .font(.system(size: 20,weight: .semibold))
                                                    }
                                                    .padding(.bottom,10)
                                                    .overlay(
                                                        VStack {
                                                            Spacer()
                                                            Rectangle().frame(width: Constants.kWidth, height: 2)
                                                                .foregroundColor(.white)
                                                        }
                                                    ).padding(.bottom,20)
                                                    
                                                }
                                            }
                                            .padding(.trailing,20)
                                        }
                                    }
                                }
                                .padding(.leading,15)
                                OttButtonView(
                                    buttonText: LocalizedStringKey("action_next"),
                                    buttonColor: isChangeBoxShape ? Color(ColorPalette.ottOceanBlue) : Color(ColorPalette.ott_palette_grey_500),
                                    buttonBorderColor: isChangeBoxShape ? Color(ColorPalette.ottOceanBlue) : Color(ColorPalette.ott_palette_grey_500),
                                    buttonTextColor: .white,
                                    width: Constants.kWidth * 0.9,
                                    height: Constants.kHeight * 0.05,
                                    onTapAction: {
                                        //                            if(isChangeBoxShape == true){
                                        //                                isLoadPaymentView = true
                                        //                            }else{
                                        //                                isLoadPaymentView = false
                                        //                            }
                                        //                            isChangeBoxShape ? print("Value is \(isChangeBoxShape)") : print("Value is \(isChangeBoxShape)")
                                        Task{
                                            await AppPaymentUtils().getProducts(productIDs: [subscriptionListViewModel.getSubscriptionProductId(parentIndex:selectedIndex )],callBack: {trans in
                                                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                                                    // Call the method from the ViewModel
                                                    self.subscriptionListViewModel.saveSubcriptionTransaction(trans: trans,callBack: {
                                                        print("payment subcription called succss in view ")
                                                        isLoadingRk = true
                                                    } )
                                                    
                                                }
                                                
                                            })
                                        }
                                    }
                                )
                                //                    .sheet(isPresented: $isLoadPaymentView){
                                //                        SwiftUIWebView(url: URL(string: "http://15.207.154.201/option1/#/payment?type=subscription&content_id=\(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: selectedIndex))&token=\(userDefaults?.accessToken ?? "")")!)
                                ////                            .frame(minWidth: 0, maxWidth: .infinity, minHeight: 0, maxHeight: .infinity, alignment: .center)
                                ////                            .ignoresSafeArea()
                                //                    }
                                .sheet(isPresented: $isLoadPaymentView){
                                    if(!isLoadingRk) {
                                        VStack(alignment: .leading){
                                            Button(action: {
                                                isLoadPaymentView = false
                                            }) {
                                                HStack {
                                                    Image(systemName: "chevron.backward") // set image here
                                                        .aspectRatio(contentMode: .fit)
                                                        .foregroundColor(.blue)
                                                    Text("Go back")
                                                        .foregroundStyle(.blue)
                                                }
                                            }
                                            .padding(.top,10)
                                            .padding(.leading,10)
                                            
                                            WebViewLoadOTT(url: URL(string: "https://www.fridaay.com/#/payment?type=subscription&content_id=\(subscriptionListViewModel.getSubscriptionDetailsId(parentIndex: selectedIndex))&token=\(userDefaults?.accessToken ?? "")")!, showWebView: $isLoadPaymentView,isLoadingPayment: $isLoadingRk,isWebCompleted: {status in
                                                
                                                print("\(status)   get the trigger value event \(isLoadingRk)")
                                                isLoadingRk = true
                                                isLoadPaymentView = false
                                                
                                            })
                                        }
                                    }
                                }
                                NavigationLink("",destination: PaymentSuccessView(isWebviewStatus: isLoadingRk, getSelectedIconFromSuccess: getProfPic),isActive: $isLoadingRk)
                            }
                        }
                    }
                }   .edgesIgnoringSafeArea( [])
                    .navigationBarHidden(true)
                    .onAppear(){
                        printLog("Notification Code -> \(appDelegate.appNotificationManager().notificationCode)")
                        subscriptionListViewModel.callSubscriptionItemList(viewCallBack: {
                            if(subscriptionListViewModel.getSubscriptionItemsListCount()>1){
                                selectedIndex = 1}
                        }, viewErrorCallBack: {
                            errorResponse in
                            printLog("Error Response >>> \(errorResponse)")
                        })
                        DispatchQueue
                            .main
                            .asyncAfter(deadline:
                                    .now() + 1) {
                                        print("Subscription List Count -> \(subscriptionListViewModel.getSubscriptionItemsListCount())")
                                    }
                    }
                    .onDisappear(){
                        appDelegate.appNotificationManager().navigateToScreen = ""
                        appDelegate.appNotificationManager().notificationCode = 0
                        printLog("Subscription View on disappear called >>>>")
                    }
                
            }
        }
    }
}

#Preview {
    SubscriptionView(selectedCurrency: .eur)
}

//WEB VIEW - To load Payment Gateway
struct WebViewLoadOTT: UIViewRepresentable {
    
    var url: URL
    @Binding var showWebView: Bool
    @Binding var isLoadingPayment: Bool
    
    var isWebCompleted:showLoader
    
    func makeUIView(context: Context) -> WKWebView {
        let wKWebView = WKWebView()
        wKWebView.navigationDelegate = context.coordinator
        return wKWebView
    }
    
    func updateUIView(_ webView: WKWebView, context: Context) {
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    func makeCoordinator() -> WebViewCoordinator {
        WebViewCoordinator(self)
    }
    
    class WebViewCoordinator: NSObject, WKNavigationDelegate {
        var parent: WebViewLoadOTT
        
        init(_ parent: WebViewLoadOTT) {
            self.parent = parent
        }
        
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            
            guard let url = navigationAction.request.url else{
                decisionHandler(.allow)
                return
            }
            
            let urlsampleString = url.absoluteString
            
            
            // Check if the URL contains your redirect URI
            if (urlsampleString == "https://www.fridaay.com/#/payment/success") {
                parent.isWebCompleted(true)
                self.parent.isLoadingPayment = true
            }else if(urlsampleString == "https://www.fridaay.com/#/payment/failure"){
                //                parent.isWebCompleted(false)
                self.parent.isLoadingPayment = false
            }else{
                print("Payment Timed Out..!")
            }
            
            
            func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
                print("End loading")
                parent.isWebCompleted(true)
                //                parent.isLoadingkumar = true
            }
            decisionHandler(.allow)
            print("\(urlsampleString)  <<<<-- get the loaded status --> \(parent.isLoadingPayment)")
            
        }
        
    }
}
