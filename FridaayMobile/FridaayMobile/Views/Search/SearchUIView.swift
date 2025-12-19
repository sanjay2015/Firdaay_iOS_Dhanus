//
//  SearchUIView.swift
//  FridaayMobile
//
//  Created by Uthiramoorthy Manickam on 01/09/23.
//

import SwiftUI
import FridaayOttCore
import AVKit

struct SearchTextField: View {
    var placeholder: Text
    @Binding var text: String
    var editingChanged: (Bool)->() = { text in
        
    }
    var commit: ()->() = { }
    
    var body: some View {
        ZStack(alignment: .leading) {
            if text.isEmpty { placeholder }
            TextField("", text: $text, onEditingChanged: editingChanged, onCommit: commit).padding(.leading,0)
        }.padding(.leading,0)
    }
    
}

struct SearchUIView: View {
    
    @StateObject var searchTitleViewModel: SearchViewModel = SearchViewModel()
    @State var isNavigateToInfoFromSearch = false
    @State  var currentSearchIndex: Int?
    
    @State var searchText = ""
    @State  var isEditing = false
    @State  var focused = false
    @State var imageFromLanding = ""
    
    let rows = [
        GridItem(.fixed(150)),
        GridItem(.fixed(100))
    ]
    
    @Environment(\.horizontalSizeClass) var horizontalSizeClass
    
    
    @ViewBuilder
    func placeholderImage() -> some View {
        Image(systemName: "photo")
            .renderingMode(.original)
            .resizable()
            .padding()
            .aspectRatio(contentMode: .fit)
            .frame(width: Constants.kWidth * 0.40, height: Constants.kHeight * 0.16)
            .foregroundColor(.gray)
    }
    
    var body: some View {
        if UIDevice.current.userInterfaceIdiom == .pad {
            //            GeometryReader { geometry in
            ZStack(alignment: .top) {
                Color.black
                    .ignoresSafeArea()
                VStack{
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .frame(width: 24, height: 24)
                            .foregroundColor(.white)
                            .padding(.leading,15)
                        SearchTextField(
                            placeholder: Text("Search...").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                            text: $searchText, editingChanged: { edit in
                                self.isEditing  = edit
                                printLog("On Editing Changed called>>>")
                            }
                        )
                        .onChange(of: searchText){newValue in
                            searchTitleViewModel.search = searchText
                            printLog("Textfield character typed...>>\(searchText)")
                            searchTitleViewModel.callSearchTitle(viewCallBack: {}, viewErrorCallBack: {
                                errorResponse in
                                printLog("ErrorResponse >> \(errorResponse)")
                            })
                        }
                        .padding(.leading,10)
                        .font(.system(size: 20))
                        .cornerRadius(5)
                    }
                    .frame(width: Constants.kWidth, height: 55)
                    .overlay(
                        RoundedRectangle(cornerRadius: 5)
                            .stroke(isEditing == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                    )
                    .ignoresSafeArea()
                    .foregroundColor(.white)
                    .background(LinearGradient(
                        colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                        startPoint: .leading,
                        endPoint: .trailing
                    ))
                    .cornerRadius(5)
                    .padding()
                    ScrollView() {
                        
                        
                        //                        Text(LocalizedStringKey("action_top_searches"))
                        //                            .foregroundColor(.white)
                        //                            .font(.system(size: 20,weight: .bold))
                        //                            .padding(.leading,10)
                        LazyVStack(alignment: .leading,spacing: 0){
                            ForEach(searchTitleViewModel.getSearchTitleResponse().indices, id: \.self) { index in
                                Button(action: {
                                    currentSearchIndex = index
                                    isNavigateToInfoFromSearch = true
                                    printLog("Search Index >>> \(index)")
                                }){
                                    HStack(spacing: 0) {
                                        AsyncImage(url: URL(string: "\(searchTitleViewModel.getSearchTitleThumbnailImage(index: index))")){phase in
                                            switch phase {
                                            case .empty:
                                                CardShimmer()
                                                    .frame(width: Constants.kWidth * 0.33 ,height: Constants.kHeight * 0.28)
                                                //                                                .padding(.leading,10)
                                                //.padding(.bottom,10)
                                                
                                            case .success(let image):
                                                image
                                                    .resizable()
                                                    .aspectRatio(contentMode: .fit)
                                                    .frame(width: Constants.kWidth * 0.27 ,height: Constants.kHeight * 0.28,alignment: .leading)
                                                //                                                .background(.blue)
                                                    .padding(.leading,20)
                                                //                                                .padding(.bottom,70)
                                                //                                                .padding(.top,15)
                                                
                                            case .failure:
                                                CardShimmer(index: index)
                                                //.clipShape(RoundedRectangle(cornerRadius: 8))
                                                    .frame(width: Constants.kWidth * 0.33 ,height: Constants.kHeight * 0.28)
                                                //                                                .padding(.leading,10)
                                                // .padding(.bottom,10)
                                            @unknown default:
                                                EmptyView()
                                            }
                                        }
                                        .padding(.bottom,15)
                                        
                                        VStack(alignment: .leading){
                                            
                                            Text("\(searchTitleViewModel.getSearchListTitle(index: index))")
                                                .foregroundColor(.white)
                                                .font(.system(size: 24,weight: .bold))
                                            //                                            .padding(.leading,8)
                                                .padding(.bottom,3)
                                            
                                            Text("\(searchTitleViewModel.getSearchListDescription(index: index))")
                                                .foregroundColor(.white)
                                                .font(.system(size: 20,weight: .semibold))
                                            //                                            .padding(.leading,8)
                                                .multilineTextAlignment(.leading)
                                                .lineLimit(3)
                                            
                                        }
                                        //                                    Spacer()
                                        //                                    Image(systemName: "play.circle")
                                        //                                        .resizable()
                                        //                                        .foregroundColor(.white)
                                        //                                        .frame(width: 30,height: 30)
                                        
                                    }
                                    .padding(.trailing,20)
                                    //                                .padding(.leading,15)
                                    .onAppear(){
                                        printLog("Search Width -> \(Constants.kWidth * 0.40) >>>> Height -> \(Constants.kHeight * 0.33)")
                                        var searchPageCount = self.searchTitleViewModel.getSearchListPageCount()
                                        var searchVideoPageCount = self.searchTitleViewModel.getSearchListVideoCount()
                                        printLog("Pagination Index >>>> \(index) \(searchVideoPageCount)")
                                        
                                        searchPageCount = searchPageCount == 0 ? 1 : searchPageCount
                                        if(searchVideoPageCount > 9){
                                            if(index > (searchVideoPageCount)-2 ){
                                                searchTitleViewModel.updateSearchPageCount()
                                            }
                                        }
                                    }
                                    //                            .padding(.leading,20)
                                }
                            }
                            .listRowInsets(EdgeInsets())
                            .gesture(DragGesture().onChanged { _ in
                                // Hide the keyboard when the user starts dragging (scrolling)
                                UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                            })
                            Spacer()
                        }
                        //                    .onTapGesture {
                        //                                       // Hide the keyboard when tapping outside the text field
                        //                                       UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                        //                                   }
                        NavigationLink("", destination: MovieDetailUIView(video_id:searchTitleViewModel.getVideoByIndexId(index: currentSearchIndex ?? 0),sub_video_id: searchTitleViewModel.getSubVideoByIndexId(index: currentSearchIndex ?? 0),profileImage: imageFromLanding,  selectedEpisodeIndex: 0),isActive: $isNavigateToInfoFromSearch)
                    }
                    .onAppear(){
                        UIScrollView.appearance().keyboardDismissMode = .onDrag
                    }
                }
                
            }
            .tabItem {
                Image(systemName: "magnifyingglass")
                Text("Search")
            }
            .navigationBarHidden(false)
            .onAppear(){
                printLog("K height value >>> \(Constants.kHeight) &&& K width value >>> \(Constants.kWidth)")
                self.searchTitleViewModel.callSearchTitle(viewCallBack: {}, viewErrorCallBack: {
                    errorResponse in
                    print(" FetchVideo Profile error values \(errorResponse)")
                })
            }
            //    }
        } else if horizontalSizeClass == .compact {
            GeometryReader { geometry in
                ZStack(alignment: .top) {
                    Color.black
                        .ignoresSafeArea()
                    
                    VStack(spacing: 0) {
                        // Search Bar
                        HStack {
                            Image(systemName: "magnifyingglass")
                                .resizable()
                                .frame(width: 24, height: 24)
                                .foregroundColor(.white)
                                .padding(.leading, 15)
                            
                            SearchTextField(
                                placeholder: Text("Search...").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                                text: $searchText,
                                editingChanged: { edit in
                                    self.isEditing = edit
                                    printLog("On Editing Changed called>>>")
                                }
                            )
                            .onChange(of: searchText) { newValue in
                                searchTitleViewModel.search = searchText
                                printLog("Textfield character typed...>>\(searchText)")
                                searchTitleViewModel.callSearchTitle(viewCallBack: {}, viewErrorCallBack: { errorResponse in
                                    printLog("ErrorResponse >> \(errorResponse)")
                                })
                            }
                            .padding(.leading, 10)
                            .font(.system(size: 20))
                            .cornerRadius(5)
                        }
                        .frame(width: Constants.kWidth * 0.97, height: 50)
                        .overlay(
                            RoundedRectangle(cornerRadius: 5)
                                .stroke(isEditing == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                        )
                        .foregroundColor(.white)
                        .background(LinearGradient(
                            colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                            startPoint: .leading,
                            endPoint: .trailing
                        ))
                        .cornerRadius(5)
                        .padding(.top, 10)
                        .padding(.horizontal)
                        
                        // Scrollable Content Area
                        if searchTitleViewModel.getSearchTitleResponse().isEmpty {
                            // Empty state
                            Spacer()
                            Text("No results found")
                                .foregroundColor(.white)
                                .font(.system(size: 16))
                            Spacer()
                        } else {
                            ScrollView {
                                LazyVStack(spacing: 15) {
                                    ForEach(searchTitleViewModel.getSearchTitleResponse().indices, id: \.self) { index in
                                        Button(action: {
                                            currentSearchIndex = index
                                            isNavigateToInfoFromSearch = true
                                            printLog("Search Index >>> \(index)")
                                        }) {
                                            HStack(alignment: .top, spacing: 10) {
                                                AsyncImage(url: URL(string: "\(searchTitleViewModel.getSearchTitleThumbnailImage(index: index))")) { phase in
                                                    switch phase {
                                                    case .empty:
                                                        CardShimmer()
                                                            .frame(width: Constants.kWidth * 0.31, height: Constants.kHeight * 0.25)
                                                            .cornerRadius(8)
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .aspectRatio(contentMode: .fill)
                                                            .frame(width: Constants.kWidth * 0.31, height: Constants.kHeight * 0.25)
                                                            .cornerRadius(8)
                                                    case .failure:
                                                        CardShimmer(index: index)
                                                            .frame(width: Constants.kWidth * 0.31, height: Constants.kHeight * 0.25)
                                                            .cornerRadius(8)
                                                    @unknown default:
                                                        CardShimmer()
                                                            .frame(width: Constants.kWidth * 0.31, height: Constants.kHeight * 0.25)
                                                            .cornerRadius(8)
                                                    }
                                                }
                                                .frame(width: Constants.kWidth * 0.31, height: Constants.kHeight * 0.25)
                                                
                                                VStack(alignment: .leading, spacing: 5) {
                                                    Text("\(searchTitleViewModel.getSearchListTitle(index: index))")
                                                        .foregroundColor(.white)
                                                        .font(.system(size: 24, weight: .bold))
                                                        .multilineTextAlignment(.leading)
                                                        .lineLimit(2)
                                                        .padding(.bottom,3)
                                                    
                                                    Text("\(searchTitleViewModel.getSearchListDescription(index: index))")
                                                        .foregroundColor(.gray)
                                                        .font(.system(size: 16, weight: .semibold))
                                                        .multilineTextAlignment(.leading)
                                                        .lineLimit(3)
                                                }
                                                .frame(maxWidth: .infinity, alignment: .leading)
                                                .padding(.top, 45)
                                                .padding(.trailing, 10)
                                            }
                                            .padding(.vertical, 5)
                                            .padding(.horizontal)
                                            .background(Color.black.opacity(0.3))
                                            .cornerRadius(10)
                                            .contentShape(Rectangle())
                                        }
                                        .buttonStyle(PlainButtonStyle())
                                        .onAppear() {
                                            printLog("Search Width -> \(Constants.kWidth * 0.40) >>>> Height -> \(Constants.kHeight * 0.33)")
                                            var searchPageCount = self.searchTitleViewModel.getSearchListPageCount()
                                            var searchVideoPageCount = self.searchTitleViewModel.getSearchListVideoCount()
                                            printLog("Pagination Index >>>> \(index) \(searchVideoPageCount)")
                                            
                                            searchPageCount = searchPageCount == 0 ? 1 : searchPageCount
                                            if searchVideoPageCount > 9 {
                                                if index > (searchVideoPageCount) - 2 {
                                                    searchTitleViewModel.updateSearchPageCount()
                                                }
                                            }
                                        }
                                    }
                                }
                                .padding(.top, 10)
                                .padding(.bottom, 20)
                            }
                            .frame(maxHeight: .infinity)
                            .onAppear() {
                                UIScrollView.appearance().keyboardDismissMode = .onDrag
                            }
                        }
                    }
                    .frame(maxHeight: .infinity)
                    
                    // NavigationLink (hidden but functional)
                    NavigationLink(
                        destination: MovieDetailUIView(
                            video_id: searchTitleViewModel.getVideoByIndexId(index: currentSearchIndex ?? 0),
                            sub_video_id: searchTitleViewModel.getSubVideoByIndexId(index: currentSearchIndex ?? 0),
                            profileImage: imageFromLanding,
                            selectedEpisodeIndex: 0
                        ),
                        isActive: $isNavigateToInfoFromSearch
                    ) {
                        EmptyView()
                    }
                }
            }
            .tabItem {
                Image(systemName: "magnifyingglass")
                Text("Search")
            }
            .navigationBarHidden(false)
            .onAppear() {
                printLog("K height value >>> \(Constants.kHeight) &&& K width value >>> \(Constants.kWidth)")
                self.searchTitleViewModel.callSearchTitle(viewCallBack: {}, viewErrorCallBack: { errorResponse in
                    print("FetchVideo Profile error values \(errorResponse)")
                })
            }
        }
    }
}

struct SearchUIView_Previews: PreviewProvider {
    static var previews: some View {
        SearchUIView()
    }
}

struct SeacrhTextFieldStyle: TextFieldStyle {
    @Binding var focused: Bool
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .frame(width: UIScreen.main.bounds.size.width - 40, height: 48)
            .background(
                RoundedRectangle(cornerRadius: 5)
                    .stroke(focused ? Color.white : Color.clear, lineWidth: 1.5)
                    .padding(.leading, -9.0)
                    .padding(.trailing, 11.5)
            )
    }
}

struct CardShimmer: View {
    var index: Int = 0
    @State var show = false
    var center = (UIScreen.main.bounds.width / 2) + 110
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Rectangle()
                    .fill(
                        LinearGradient(gradient: .init(colors: [.clear, Color.gray.opacity(0.9), .clear]), startPoint: .trailing, endPoint: .leading)
                    )
                    .mask(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(
                                LinearGradient(gradient: .init(colors: [.clear, Color.red.opacity(0.9), .clear]), startPoint: .top, endPoint: .bottom)
                            )
                            .rotationEffect(.init(degrees: 90))
                            .offset(x: self.show ? center : -center, y: 0)
                    )
            }
            .padding(.horizontal)
            .onAppear {
                withAnimation(Animation.linear.speed(0.15).delay(0).repeatForever(autoreverses: false)) {
                    self.show.toggle()
                }
            }
        }
    }
}
