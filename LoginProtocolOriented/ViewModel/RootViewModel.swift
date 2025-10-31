//
//  RootViewModel.swift
//  LoginProtocolOriented
//
//  Created by Barış Ekin Aslan on 18.10.2025.
//

import Foundation

class RootViewModel {
    
    private let loginStorageService : LoginStorageService
    
    weak var output : RootViewModelOutput?
    
    init(loginStorageService: LoginStorageService) {
        self.loginStorageService = loginStorageService
    }

    func checkLogin() {
        if let accessToken = loginStorageService.getUserAccessToken(), !accessToken.isEmpty {
            output?.showMainApp()
        } else {
            output?.showLogin()
        }
    }
}
