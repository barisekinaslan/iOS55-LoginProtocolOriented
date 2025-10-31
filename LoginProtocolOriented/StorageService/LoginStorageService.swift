//
//  LoginStorageService.swift
//  LoginProtocolOriented
//
//  Created by Barış Ekin Aslan on 18.10.2025.
//

import Foundation

protocol LoginStorageService {
    var userAccessTokenKey : String {get}
    func setUserAccessToken(token: String)
    func getUserAccessToken() -> String?
}
