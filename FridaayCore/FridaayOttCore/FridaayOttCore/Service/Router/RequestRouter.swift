//
//  RequestRouter.swift
//  FridaayOttCore
//
//  Created by InovatrikPc on 30/08/23.
//

import Alamofire

enum Router: URLRequestConvertible {
    
    // MARK: - Login Controller
    case performLogin(SignInRequestModel)
    case performSignUp(SignUpRequestModel)
    case getProfile
    case performOtpVerify(OtpVerfiyRequestModel)
    case performSubscriedOtpVerify(SubscribedOtpVerifyRequestModel)
    case performSignUpSuccess(SignUpSuccessRequestModel)
    case perform303SignUpSuccess(SignupSuccess303RequestModel)
    case performChooseIcon
    case performAddProfile(AddProfileRequestModel)
    case performUpdateProfile(EditProfileRequestModel)
    case performDeleteProfile(String)
    case performWatchProfile(String)
    case performGetVideoById(GetVideoByIdRequestModel)
    case performFetchVideoType
    case peformAllBannerVideo(AllBannerVideoRequestModel)
    case performVideoByCategory(VideoByCategoryRequestModel,Int,Int)
    case performAllCategoryList(AllCategoryListRequestModel)
    case performAllVideoGenres
    case performAllVideoGenresTypes(String)
    case performSearchTitle(SearchTitleRequestModel,Int,Int)
    case performGetSimiliarVideo(GetSimiliarVideoRequestModel)
    case performAddWishList(AddWishListRequestModel)
    case performRemoveWishList(String)
    case performLikeUnlikeLove(LikeUnlikeLoveRequestModel)
    case performFetchList(String)
    case performNotificationsList
    case performMovieInfoGetVideoById(MovieInfoGetVideoByIdRequestModel)
    case performSubscriptionItemsList
    case performSaveVideoWatchDetails(SaveVideoWatchDetailsRequestModel)
    case performCmsList
    case performShowcaseImages
    case saveUserSubcriptionDetails(SaveSubscriptionRequestModel)
    case performStoreVideoWatchTime(StoreVideoWatchTimeRequestModel)
    case performSaveDeviceToken(SaveDeviceTokenRequestModel)
    case performSignOut
    
    public func asURLRequest() throws -> URLRequest {
        
        var method: HTTPMethod {
            switch self {
            case .performLogin:
                return .post
            case .performSignUp:
                return .post
            case .getProfile:
                return .get
            case .performOtpVerify:
                return .post
            case .performSignUpSuccess:
                return .post
            case .performChooseIcon:
                return .get
            case .performAddProfile:
                return .post
            case .performUpdateProfile:
                return .put
            case .performDeleteProfile:
                return .delete
            case .performWatchProfile:
                return .get
            case .performGetVideoById(_):
                return .post
            case .performFetchVideoType:
                return .get
            case .peformAllBannerVideo(_):
                return .post

            case .performVideoByCategory(_,_,_):
                return .post
            case .performAllCategoryList(_):
                return .post
            case .performAllVideoGenres:
                return .get
            case .performAllVideoGenresTypes(_):
                return .get
            case .performSearchTitle(_,_,_):
                return .post
            case .performGetSimiliarVideo:
                return .post
            case .performAddWishList(_):
                return .post
            case .performRemoveWishList:
                return .delete
            case .performLikeUnlikeLove(_):
                return .post
            case .performFetchList:
                return .get
            case .performNotificationsList:
                return .get
            case .performMovieInfoGetVideoById(_):
                return .post
            case .performSubscriptionItemsList:
                return .get
            case .performSaveVideoWatchDetails:
                return .post
            case .performCmsList:
                return .get
            case .performShowcaseImages:
                return .get
            case .saveUserSubcriptionDetails:
                return .post
            case .performStoreVideoWatchTime:
                return .post
            case .performSaveDeviceToken:
                return .post
            case .performSignOut:
                return .get
            case .performSubscriedOtpVerify(_):
                return .post
            case .perform303SignUpSuccess(_):
                return .post
            }
        }
        
        let params: Parameters? = {
            return nil
        }()
        
        let url: URL = {
            let baseURL = NetworkConstants.baseURL
            
            
            let relativePath: String?
            
            
            
            switch self {
            case .getProfile:
                relativePath = NetworkConstants.APIEndpoint.getProfile
                
            case .performLogin:
                relativePath = NetworkConstants.APIEndpoint.performLogin
                
            case .performSignUp:
                relativePath = NetworkConstants.APIEndpoint.performSignUp
            
            case .performOtpVerify:
                relativePath = NetworkConstants.APIEndpoint.performSignUpVerify
                
            case .performSignUpSuccess:
                relativePath = NetworkConstants.APIEndpoint.performSignUpSuccess
                
            case .performChooseIcon:
                relativePath = NetworkConstants.APIEndpoint.getProfileIcons
                
            case .performAddProfile:
                relativePath = NetworkConstants.APIEndpoint.addProfile
            
            case .performUpdateProfile:
                relativePath = "\(NetworkConstants.APIEndpoint.updateProfile)/\(NetworkConstants.memberId)"
                
            case .performDeleteProfile(let userID):
                relativePath = "\(NetworkConstants.APIEndpoint.deleteProfile)/\(userID)"

            case .performWatchProfile(let viewerID):
                relativePath = "\(NetworkConstants.APIEndpoint.getUpdateWatchProfile)?profile_id=\(viewerID)"
                
            case .performGetVideoById(_):
                relativePath = NetworkConstants.APIEndpoint.getVideoDetails
                
            case .performFetchVideoType:
                relativePath = NetworkConstants.APIEndpoint.getVideoTypes
                
            case .peformAllBannerVideo(_):
                relativePath = NetworkConstants.APIEndpoint.getAllBannerVideo
                
            case .performVideoByCategory(_,let skip, let limit):
                            relativePath = "\( NetworkConstants.APIEndpoint.getVideoByCategory)?skip=\(skip)&limit=\(limit)"
            case .performAllCategoryList(_):
                relativePath = NetworkConstants.APIEndpoint.getCategories
                
            case .performAllVideoGenres:
                relativePath = NetworkConstants.APIEndpoint.getAllVideoGenres
            case .performAllVideoGenresTypes(let categoryType):
                    relativePath = "\(NetworkConstants.APIEndpoint.getVideoGenresByType)\(categoryType)"
            case .performSearchTitle(_,let skip, let limit):
                relativePath = "\(NetworkConstants.APIEndpoint.searchTitles)skip=\(skip)&limit=\(limit)"
            case .performGetSimiliarVideo(_):
                relativePath = NetworkConstants.APIEndpoint.getSimilarVideo
            case .performAddWishList(_):
                relativePath = NetworkConstants.APIEndpoint.addtoWishList
            case .performRemoveWishList(let wishListId):
                relativePath = "\(NetworkConstants.APIEndpoint.removeFromWishList)/\(wishListId)"
            case .performLikeUnlikeLove(_):
                relativePath = NetworkConstants.APIEndpoint.performLikeVideo
            case .performFetchList(let myWishListViewerId):
                relativePath = "\(NetworkConstants.APIEndpoint.getMyWishListItems)\(myWishListViewerId)"
            case .performNotificationsList:
                relativePath = NetworkConstants.APIEndpoint.getCustomerNotifications
            case .performMovieInfoGetVideoById(_):
                relativePath = NetworkConstants.APIEndpoint.getVideoDetails
            case .performSubscriptionItemsList:
                relativePath = NetworkConstants.APIEndpoint.getUserSubscription
            case .performSaveVideoWatchDetails:
                relativePath = NetworkConstants.APIEndpoint.saveVideoWatchDetails
            case .performCmsList:
                relativePath = NetworkConstants.APIEndpoint.getCmsList
            case .performShowcaseImages:
                relativePath = NetworkConstants.APIEndpoint.showcaseImages
            case .saveUserSubcriptionDetails:
                relativePath = NetworkConstants.APIEndpoint.saveUserSubscriptionDetails
            case .performStoreVideoWatchTime:
                relativePath = NetworkConstants.APIEndpoint.updateVideoWatchTime
            case .performSaveDeviceToken(_):
                relativePath = NetworkConstants.APIEndpoint.saveDeviceToken
            case .performSignOut:
                relativePath = NetworkConstants.APIEndpoint.performSignOut
            case .performSubscriedOtpVerify(_):
                relativePath = NetworkConstants.APIEndpoint.performSignUpVerify
            case .perform303SignUpSuccess(_):
                relativePath = NetworkConstants.APIEndpoint.perform303SignUpSuccess
            }
            
            let URl = URL(string: baseURL)!
            
            printLog("Url >> \(URl)")
            var url = URl
            printLog("Relative path >>> \(relativePath)")
            if let path = relativePath, let percentEncodingRemoved = url.appendingPathComponent(path).absoluteString.removingPercentEncoding {
                url = URL(string: percentEncodingRemoved)!
            }
            return url
        }()
        
        let headers: HTTPHeaders = {
            let myHeaders: HTTPHeaders = [
                "Content-Type" :"application/json",
                "Authorization":"Bearer \(NetworkConstants.accessToken)"
            ]
            return myHeaders
        }()
        
        let encoding                   = URLEncoding(destination: .httpBody)
        var urlRequest                 = URLRequest(url: url)
        urlRequest.cachePolicy         = .reloadIgnoringLocalAndRemoteCacheData
        urlRequest.httpMethod          = method.rawValue
        urlRequest.headers             = headers
        switch self {
        case .performLogin(let getLoginRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getLoginRequestModel)
        case .performSignUp(let getSignUpRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getSignUpRequestModel)
        case .performOtpVerify(let getOtpVerifyRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getOtpVerifyRequestModel)
        case .performSubscriedOtpVerify(let getSubscribedOtpVerifyRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getSubscribedOtpVerifyRequestModel)
        case .performSignUpSuccess(let getSignUpSuccessRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getSignUpSuccessRequestModel)
        case .performAddProfile(let addProfileRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(addProfileRequestModel)
        case .performUpdateProfile(let updateProfileRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(updateProfileRequestModel)
        case .performGetVideoById(let getVideoByIdRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getVideoByIdRequestModel)
        case .peformAllBannerVideo(let allBannerVideoRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(allBannerVideoRequestModel)
        case .performVideoByCategory(let videoByCategoryRequestModel,_, _):
                    urlRequest.httpBody = try JSONEncoder().encode(videoByCategoryRequestModel) 
        case .performAllCategoryList(let allCategoryListRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(allCategoryListRequestModel)
        case .performSearchTitle(let searchTitleRequestModel,_,_):
            urlRequest.httpBody = try JSONEncoder().encode(searchTitleRequestModel)
        case .performGetSimiliarVideo(let getSimiliarVideoRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getSimiliarVideoRequestModel)
        case .performAddWishList(let addWishListRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(addWishListRequestModel)
        case .performLikeUnlikeLove(let likeUnlikeLoveRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(likeUnlikeLoveRequestModel)
        case .performMovieInfoGetVideoById(let movieInfoGetVideoById):
            urlRequest.httpBody = try JSONEncoder().encode(movieInfoGetVideoById)
        case .performSaveVideoWatchDetails(let saveVideoWatchDetailsRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(saveVideoWatchDetailsRequestModel)
        case .saveUserSubcriptionDetails(let SaveSubscriptionRequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(SaveSubscriptionRequestModel)
        case .performStoreVideoWatchTime(let storeVideoWatchTimeRequestModel): 
            urlRequest.httpBody = try JSONEncoder().encode(storeVideoWatchTimeRequestModel)
        case .performSaveDeviceToken(let saveDeviceTokenRequestModel): 
            urlRequest.httpBody = try JSONEncoder().encode(saveDeviceTokenRequestModel)
        case .perform303SignUpSuccess(let getSignUpSuccess303RequestModel):
            urlRequest.httpBody = try JSONEncoder().encode(getSignUpSuccess303RequestModel)
        default:
            break
        }
        return try encoding.encode(urlRequest, with: params)
    }
}
