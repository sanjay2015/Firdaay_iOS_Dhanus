//
//  SearchTvView.swift
//  FridaayTv
//
//  Created by Inovatrik on 02/11/23.
//

import SwiftUI
import FridaayOttCore

struct SearchTvView: View {
    @StateObject var searchTitleViewModel: SearchViewModel = SearchViewModel()
    @State var searchText = ""
    @State  var isEditing = false
    @State  var focused = false
    
    @FocusState private var isSearchFocused:Int?
    @State private var currentSearchIndex:Int = 0
    @State public var getSelectedSearchImage: String = ""
    @State public var getSelectedSearchVideoId: String = ""
    @State public var getSelectedSearchSubVideoId: String = ""
    @State public var isNavigateToTvInfo:Bool = false
    
    @FocusState private var isSearchTitleListFocused:Int?
    @State private var currentSearchTitleListIndex:Int = 0
    @State var searchTextTest = ""
    @State public var imageUrlFromHome: String = ""
    @State public var userNameFromHome: String = ""
    
    let data = (1...30).map { "Item \($0)" }
    
    let columns = [
        GridItem(.fixed(220)),
        GridItem(.fixed(220)),
        GridItem(.fixed(220)),
        GridItem(.fixed(220)),
        GridItem(.fixed(220))
    ]
    
    var body: some View {
        NavigationStack{
        ZStack{
            Color.black
                .ignoresSafeArea()
            HStack{
                VStack(alignment: .leading){
                    HStack {
                        Image(systemName: "magnifyingglass")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(width: 30, height: 30)
                            .foregroundColor(.white)
                            .padding(.leading,60)
                        TextField("Search...", text: $searchText)
                            .onChange(of: searchText){newValue in
                                searchTitleViewModel.search = searchText
                                print("Textfield character typed...>>\(searchText)")
                                searchTitleViewModel.callSearchTitle(viewCallBack: {}, viewErrorCallBack: {
                                    errorResponse in
                                    print("ErrorResponse >> \(errorResponse)")
                                })
                            }
                            .font(.system(size: 40))
                            .frame(width: Constants.kWidth * 0.26 , height: Constants.kHeight*0.15)
                        //                        SearchTextField(
                        //                            placeholder: Text("Search...").foregroundColor(Color(ColorPalette.ott_palette_grey_500)),
                        //                            text: $searchText, editingChanged: { edit in
                        //                                self.isEditing  = edit
                        //                                print("On Editing Changed called>>>\(searchText)")
                        //                            }
                        //                        )
                        //                        .onChange(of: searchText){newValue in
                        //                            searchTitleViewModel.search = searchText
                        //                            print("Textfield character typed...>>\(searchText)")
                        //                            searchTitleViewModel.callSearchTitle(viewCallBack: {}, viewErrorCallBack: {
                        //                                errorResponse in
                        //                                print("ErrorResponse >> \(errorResponse)")
                        //                            })
                        //                        }
                        //                        .padding(.leading,10)
                        //                        .font(.system(size: 20))
                        //                        .cornerRadius(5)
                    }
                    .frame(width: Constants.kWidth * 0.30 , height: Constants.kHeight*0.08)
                    //                    .overlay(
                    //                        RoundedRectangle(cornerRadius: 5)
                    //                            .stroke(isEditing == true ? Color(ColorPalette.ottOceanBlue) : .clear, lineWidth: 5)
                    //                    )
                    .foregroundColor(.white)
                    .background(LinearGradient(
                        colors: [Color(ColorPalette.textfield_gradient_start), Color(ColorPalette.textfield_gradient_end)],
                        startPoint: .leading,
                        endPoint: .trailing
                    ))
                    .cornerRadius(5)
                    .padding(.bottom,30)
                    .padding(.top,Constants.kHeight * 0.05)
                    
                    ScrollView(showsIndicators: false){
                        VStack(alignment: .leading) {
                            ForEach(0..<searchTitleViewModel.getSearchTitleListCount(), id: \.self) { item in
                                Button(action: {
                                    currentSearchTitleListIndex = item
                                    searchText = searchTextTest
                                    printLog("Search title list -> \(currentSearchTitleListIndex) >> Title -> \(searchText)")
                                }){
                                    Text("\(searchTitleViewModel.getSearchTitleList(index: item))")
                                        .font(.system(size: 40,weight: .semibold))
                                        .foregroundColor(.white)
                                        .padding(.bottom,10)
                                }
                                .focused($isSearchTitleListFocused, equals: item)
                                .onChange(of: isSearchTitleListFocused){newSearchTitle in
                                    if(newSearchTitle == item){
                                        searchTextTest = searchTitleViewModel.getSearchTitleList(index: newSearchTitle ?? 0)
                                        currentSearchTitleListIndex = newSearchTitle ?? 0
                                        printLog("Search Title List Index -> \(currentSearchTitleListIndex)")
                                        printLog("Title -> \(searchTextTest)")
                                    }
                                }
                            }
                        }
                        .padding(.top,30)
                        .padding(.bottom,30)
                        .padding(.leading,30)
                        .padding(.trailing,30)
                    }
                }
                //                .background(.blue)
                //                Spacer()
                ScrollView(showsIndicators: false) {
                    LazyVGrid(columns: columns, spacing:30) {
                        ForEach(searchTitleViewModel.getSearchTitleResponse().indices, id: \.self) { searchItems in
                            Button(action: {
                                currentSearchIndex = searchItems
                                isNavigateToTvInfo = true
                                printLog("Search Movie Index -> \(currentSearchIndex)")
                            }){
                                AsyncImage(url: URL(string: "\(searchTitleViewModel.getSearchTitleThumbnailImage(index: searchItems))")){ phase in
                                    switch phase {
                                    case .empty:
                                        CardShimmerChooseIcon()
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                            .frame(width: UIScreen.main.bounds.width * 0.08,height: UIScreen.main.bounds.height*0.3)
                                            .padding(.leading,10)
                                        
                                    case .success(let image):
                                        image
                                            .resizable()
                                            .aspectRatio(contentMode: .fill)
                                            .frame(width: UIScreen.main.bounds.width * 0.08,height: UIScreen.main.bounds.height*0.27)
                                            .foregroundColor(.white)
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                        
                                    case .failure:
                                        CardShimmerChooseIcon()
                                            .clipShape(RoundedRectangle(cornerRadius: 6))
                                            .frame(width: UIScreen.main.bounds.width * 0.08,height: UIScreen.main.bounds.height*0.3)
                                            .padding(.leading,10)
                                            .padding(.bottom,10)
                                    @unknown default:
                                        EmptyView()
                                    }
                                }
                            }
                            .focused($isSearchFocused, equals: searchItems)
                            .onChange(of: isSearchFocused){newSearchValue in
                                if(newSearchValue == searchItems){
                                    currentSearchIndex = newSearchValue ?? 0
                                    getSelectedSearchImage = searchTitleViewModel.getSearchTitleThumbnailImage(index: currentSearchIndex)
                                    getSelectedSearchVideoId = searchTitleViewModel.getVideoByIndexId(index: currentSearchIndex)
                                    getSelectedSearchSubVideoId = searchTitleViewModel.getSubVideoByIndexId(index: currentSearchIndex)
                                    printLog("Search Value -> \(currentSearchIndex) >> Image URL -> \(getSelectedSearchImage)")
                                    printLog("Search Video Id -> \(getSelectedSearchVideoId) >> Sub Video Id -> \(getSelectedSearchSubVideoId)")
                                }
                            }
                            .navigationDestination(isPresented: $isNavigateToTvInfo, destination: {
                                MovieInfoTvView(video_id: getSelectedSearchVideoId,sub_video_id: getSelectedSearchSubVideoId, getImageUrl: imageUrlFromHome, getProfileName: userNameFromHome)
                            })
                        }
                    }
                    .padding(.trailing,30)
                    .padding(.leading,10)
                    
                    // .padding(.horizontal)
                }
                //                .background(.green)
            }
        }
    }
        .onAppear(){
            printLog("K height value >>> \(Constants.kHeight) &&& K width value >>> \(Constants.kWidth) Image -> \(imageUrlFromHome)")
            self.searchTitleViewModel.callSearchTitle(viewCallBack: {}, viewErrorCallBack: {
                errorResponse in
                print(" FetchVideo Profile error values \(errorResponse)")
            })
        }
        .overlay(
            LinearGradient(gradient: Gradient(colors: [.clear, .black]), startPoint: .top, endPoint: .bottom)
        )
    }
}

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

#Preview {
    SearchTvView()
}
