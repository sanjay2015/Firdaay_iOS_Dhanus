import SwiftUI

struct CardView: View {
    var card : ShowCaseListModel
    
    var body: some View {
        VStack {
            AsyncImage(url:
                        URL(string: card.image)
                         ) { image in
                    image
                        .resizable()
                        .aspectRatio(contentMode: .fill)

                } placeholder: {
                    ProgressView()
                }
        
        }
        
    }
}

struct CardView_Previews: PreviewProvider {
    static var previews: some View {
        CardView(card: showCaseListView[1])
    }
}
