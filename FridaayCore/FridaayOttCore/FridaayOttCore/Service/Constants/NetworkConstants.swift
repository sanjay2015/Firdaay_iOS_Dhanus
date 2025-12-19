//
//  NetworkConstants.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Foundation

struct NetworkConstants {
    static let PageSize: Int = 10
    static let requestTimeout = 180.0
    
    //MARK: - BASE URL
//    static let baseURL: String = "http://15.207.154.201:3002/api/v1/"
    static let baseURL: String = "https://frontendapi.fridaay.com/api/v1/"

    //MARK: - BEARER TOKEN
    static var accessToken: String {
        return "\(Resolver.shared.resolve(UserDefaultSource.self).accessToken)"
    }
    
    static var memberId: String {
        return "\(Resolver.shared.resolve(UserDefaultSource.self).memberId)"
    }

    //MARK: - APIEndpoint
    struct APIEndpoint {
        // OnBoarding Section URL
        static let performLogin                  = "customer/signin"
        static let performSignUp            = "customer/signup"
        static let performSignUpVerify      = "customer/signupOtpVerify"
        static let performSignUpSuccess     = "customer/signupSuccess"
        static let perform303SignUpSuccess     = "customer/save_account_password"
        
        // User Section URL
        static let getProfile               = "customer/fetchUserDetails"
        static let addProfile               = "customer/add-profile"
        static let updateProfile            = "customer/update-profile"
        static let deleteProfile            = "customer/delete-profile"
        static let getProfileIcons          = "customer/fetch-profile-icon"
        static let getCustomerNotifications = "customer/getCustomerNotifications"
//      @Query("viewer_id") viewerId: String,
        static let getUpdateWatchProfile    = "customer/updateWatchProfile"
//      @Query("profile_id") profileId: String,
        static let saveVideoWatchDetails    = "user_video/storeVideoWatchDetails"
        static let updateVideoWatchTime     = "user_video/storeVideoWatchTime"
        static let getCmsList               = "customer/fetch-cms"
        static let showcaseImages           = "customer/splash"
        static let saveDeviceToken          = "customer/save_device_token"
        
        // Video Section URL
        static let getVideoTypes            = "user_video/fetchVideoType"
        static let getVideoGenresByType     = "user_video/getAllVideoGenres?type="
        static let getAllVideoGenres        = "user_video/getAllVideoGenres"
        static let getSimilarVideo          = "user_video/getSimilarVideo"
        static let getAllBannerVideo        = "user_video/getAllBannerVideo"
        static let getVideoDetails          = "user_video/getVideoById"
        static let performLikeVideo         = "user_video/likeUnlikeLove"
        static let getCategories            = "user_video/getAllCategoryList?skip=0&limit=15"
        static let getVideoByCategory       = "user_video/getVideoByCategory"
        static let addtoWishList            = "user_video_wishlist/addToWishlist"
        static let removeFromWishList       = "user_video_wishlist/removeFromWishlist"
        static let getMyWishListItems       = "user_video_wishlist/fetchWishlist?viewer_id="
        static let searchTitles             = "user_video/videoSearch?"
        
        //Subscription URL's
        
        static let getUserSubscription      = "user_subscription/getAllSubscription"
//        save subscription data
        static let saveUserSubscriptionDetails      = "user_subscription/subscription/in-app-purchase"
        static let performSignOut           = "customer/signout"
    }
    
   
}
