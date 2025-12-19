import UIKit
import FridaayOttCore
import SwiftUI


class LoginViewController: UIViewController {
    
    @ObservedObject var getUserDefaultModel: GetUserDefaultModel = GetUserDefaultModel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("Access token >>  \(getUserDefaultModel.getToken())")
        let loginView = UIHostingController(rootView: LoginView())
        let profileView = UIHostingController(rootView: SelectProfileView())
        if (getUserDefaultModel.getToken().isEmpty){
            print("Token Invalid")
            mainNavigationController.viewControllers.append(loginView)
        } else{
            print("Token is valid")
            mainNavigationController.viewControllers.append(profileView)
        }
    }
    
    @objc func goBack() {
        mainNavigationController.popViewController(animated: true)
    }
    
    override func didReceiveMemoryWarning() {
        super.didReceiveMemoryWarning()
    }

}
