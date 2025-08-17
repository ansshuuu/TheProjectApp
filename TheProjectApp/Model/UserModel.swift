//
//  UserModel.swift
//  TheProjectApp
//
//  Created by Ashu Sharma on 17/08/25.
//


struct UserModel: Decodable {
    let id: String?
    let name: String?
    let phoneNo: String?
    let email: String?
    let gender: String?
    
    enum CodingKeys: String, CodingKey {
        case d
    }
    
    enum InnerKeys: String, CodingKey {
        case id = "ID"
        case name = "Name"
        case phoneNo = "PhoneNo"
        case email = "Email"
        case gender = "Gender"
    }
    
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let inner = try container.nestedContainer(keyedBy: InnerKeys.self, forKey: .d)
        id = try inner.decodeIfPresent(String.self, forKey: .id)
        name = try inner.decodeIfPresent(String.self, forKey: .name)
        phoneNo = try inner.decodeIfPresent(String.self, forKey: .phoneNo)
        email = try inner.decodeIfPresent(String.self, forKey: .email)
        gender = try inner.decodeIfPresent(String.self, forKey: .gender)
    }
}
