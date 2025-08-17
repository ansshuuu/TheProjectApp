//
//  ArrayUserModel.swift
//  TheProjectApp
//
//  Created by Ashu Sharma on 17/08/25.
//


// MARK: - ArrayUserModel
struct ArrayUserModel: Decodable {
    let d: ResultWrapper
}

struct ResultWrapper: Decodable {
    let results: [UserObject]
}

// MARK: - UserObject
struct UserObject: Decodable {
    let id: String?
    let name: String?
    let phoneNo: String?
    let email: String?
    let gender: String?

    enum CodingKeys: String, CodingKey {
        case id = "ID"
        case name = "Name"
        case phoneNo = "PhoneNo"
        case email = "Email"
        case gender = "Gender"
    }
}
