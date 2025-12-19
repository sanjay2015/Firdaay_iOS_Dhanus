//
//  Injection.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation
import Swinject

@propertyWrapper
public struct Inject<I> {
    public  var wrappedValue: I
    public  init() {
        //Resolve the interface to an implementation.
        self.wrappedValue = Resolver.shared.resolve(I.self)
    }
}

func buildContainer() -> Container {
    print("values build container called")
    let container = Container()
    container.register(LoginDataSource.self) { _  in
        return LoginRepository()
    }.inObjectScope(.container)
    container.register(SignInViewModel.self) { _  in
        return SignInViewModel()
    }.inObjectScope(.container)
    container.register(NetworkProtocol.self) { _  in
        return NetworkManagerUtils()
    }.inObjectScope(.container)
    container.register(UserDefaultSource.self) { _  in
        return UserDefaultManager()
    }.inObjectScope(.container)
    container.register(SignUpDataSource.self) { _  in
        return SignUpRepository()
    }.inObjectScope(.container)
    container.register(SignUpViewModel.self) { _  in
        return SignUpViewModel()
    }.inObjectScope(.container)
    container.register(ProfileDataSource.self) { _  in
        return ProfileRepository()
    }.inObjectScope(.container)
    container.register(ProfileViewModel.self) { _  in
        return ProfileViewModel()
    }.inObjectScope(.container)
    container.register(OtpVerifyDataSource.self) { _  in
        return OtpVerifyRepository()
    }.inObjectScope(.container)
    container.register(OtpVerifyViewModel.self) { _  in
        return OtpVerifyViewModel()
    }.inObjectScope(.container)
    
    container.register(ChooseIconDataSource.self) { _ in
        return ChooseIconRepository()
    }.inObjectScope(.container)
  
    container.register(ChooseIconViewModel.self) { _  in
        return ChooseIconViewModel()
    }.inObjectScope(.container)
    
    container.register(AddProfileDataSource.self) { _ in
        return AddProfileRepository()
    }.inObjectScope(.container)
    
    container.register(AddProfileViewModel.self) { _ in
        return AddProfileViewModel()
    }.inObjectScope(.container)
    
    container.register(DeleteProfileDataSource.self) { _ in
        return DeleteProfileRepository()
    }.inObjectScope(.container)
    
    container.register(DeleteProfileViewModel.self) { _ in
        return DeleteProfileViewModel()
    }.inObjectScope(.container)
    
    container.register(WatchProfileDataSource.self) { _ in
        return WatchProfileRepository()
    }.inObjectScope(.container)
    
    container.register(WatchProfileViewModel.self) { _ in
        return WatchProfileViewModel()
    }.inObjectScope(.container)
    
    container.register(HomeDataSource.self) { _ in
        return HomeRepository()
    }.inObjectScope(.container)
    
    container.register(HomeViewModel.self) { _ in
        return HomeViewModel()
    }.inObjectScope(.container)
    
    container.register(SearchDataSource.self) { _ in
        return SearchRepository()
    }.inObjectScope(.container)
    
    container.register(SearchViewModel.self) { _ in
        return SearchViewModel()
    }.inObjectScope(.container)
    
    container.register(MovieInfoDataSource.self) { _ in
        return MovieInfoRepository()
    }.inObjectScope(.container)
    
    container.register(MovieInfoViewModel.self) { _ in
        return MovieInfoViewModel()
    }.inObjectScope(.container)
    
    container.register(MyWishListDataSource.self) { _ in
        return MyWishListRepository()
    }.inObjectScope(.container)
    
    container.register(MyWishListViewModel.self) { _ in
        return MyWishListViewModel()
    }.inObjectScope(.container)
    
    container.register(NotificationsDataSource.self) { _ in
        return NotificationsRepository()
    }.inObjectScope(.container)
    
    container.register(NotificationsViewModel.self) { _ in
        return NotificationsViewModel()
    }.inObjectScope(.container)
    
    container.register(SubscriptionDataSource.self) { _ in
        return SubscriptionRepository()
    }.inObjectScope(.container)
    
    container.register(SubscriptionViewModel.self) { _ in
        return SubscriptionViewModel()
    }.inObjectScope(.container)
    
    container.register(CmsListDataSource.self) { _ in
        return CmsListRepository()
    }.inObjectScope(.container)
    
    container.register(CmsListViewModel.self) { _ in
        return CmsListViewModel()
    }.inObjectScope(.container)
    
    container.register(ShowcaseDataSource.self) { _ in
        return ShowcaseRepository()
    }.inObjectScope(.container)
    
    container.register(ShowcaseViewModel.self) { _ in
        return ShowcaseViewModel()
    }.inObjectScope(.container)
    
    container.register(StoreVideoWatchTimeDataSource.self) { _ in
        return StoreVideoWatchTimeRepository()
    }.inObjectScope(.container)
    
    container.register(StoreVideoWatchViewModel.self) { _ in
        return StoreVideoWatchViewModel()
    }.inObjectScope(.container)
    
    container.register(SaveDeviceTokenDataSource.self) { _ in
        return SaveDeviceTokenRepository()
    }.inObjectScope(.container)
    
    container.register(SaveDeviceTokenViewModel.self) { _ in
        return SaveDeviceTokenViewModel()
    }.inObjectScope(.container)
    
    container.register(SignOutDataSource.self) { _ in
        return SignOutRepository()
    }.inObjectScope(.container)
    
    container.register(SignOutViewModel.self) { _ in
        return SignOutViewModel()
    }.inObjectScope(.container)
    
    return container
}

func getUserDefaultManager() -> UserDefaultSource {
    return Resolver.shared.resolve(UserDefaultManager.self)
}
