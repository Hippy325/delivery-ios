//
//  IAppStored.swift
//  Delivery
//
//  Created by Tigran Garibyan on 04.12.2026.
//

import Foundation

protocol IAppStored {

    // MARK: - Public methods

    // launching
    func hasLaunchedBefore() -> Bool
    func setHasLaunchedBefore()
    
    // nickname
    func getNickname() -> String?
    func saveNickName(_ nickname: String)
}
