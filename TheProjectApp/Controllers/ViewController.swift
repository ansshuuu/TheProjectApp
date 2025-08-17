//
//  ViewController.swift
//  TheProjectApp
//
//  Created by Ashu Sharma on 16/08/25.
//

import UIKit

class ViewController: UIViewController {
    
    @IBOutlet var genderButtons: [UIButton]!
    @IBOutlet weak var NameTextField: UITextField!
    @IBOutlet weak var EmailTextField: UITextField!
    @IBOutlet weak var phoneNoTextfield: UITextField!
    @IBOutlet weak var WhatsAppNoTextField: UITextField!
    @IBOutlet weak var AgeTextField: UITextField!
    
    var selectedGender = "Male"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
    }
    
    
    @IBAction func genderButtonPressed(_ sender: UIButton) {
        genderButtons.forEach { button in
            button.backgroundColor = .clear
            button.tintColor = UIColor(named: "OrangeColor")!
        }
        sender.backgroundColor = UIColor(named: "OrangeColor")!
        sender.tintColor = .white
        selectedGender = sender.titleLabel?.text ?? ""
    }
    
    @IBAction func SubmitbuttonTapped(_ sender: UIButton) {
        guard let name = NameTextField.text, !name.isEmpty else {
            self.alert(message: "Please enter your name", title: "Error")
            return
        }
        
        guard let email = EmailTextField.text, !email.isEmpty else {
            self.alert(message: "Please enter your email", title: "Error")
            return
        }
        
        guard let phone = phoneNoTextfield.text, !phone.isEmpty else {
            self.alert(message: "Please enter your phone number", title: "Error")
            return
        }
        
        guard let whatsapp = WhatsAppNoTextField.text, !whatsapp.isEmpty else {
            self.alert(message: "Please enter your whatsapp number", title: "Error")
            return
        }
        
        guard let ageText = AgeTextField.text, !ageText.isEmpty else {
            self.alert(message: "Please enter your age", title: "Error")
            return
        }
        
        var genderCode = "M"
        
        switch selectedGender {
        case "Male":
            genderCode = "M"
        case "Female":
            genderCode = "F"
        default:
            genderCode = "O"
        }
        
        let payload: [String: Any] = [
                    "Name": name,
                    "NameUpper": name.uppercased(),
                    "PhoneNo": phone,
                    "WhatsappNo": whatsapp,
                    "CountryCode": "IN",
                    "Email": email,
                    "Gender": genderCode,
                    "Age": ageText,
                    "AgeUnit": "Y"
                ]
        
        
        Loader.shared.showLoader(on: self.view)
        
        guard let url = URL(string: "http://199.192.26.248:8000/sap/opu/odata/sap/ZCDS_C_TEST_REGISTER_NEW_CDS/ZCDS_C_TEST_REGISTER_NEW") else {
            print("Invalid URL")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        request.addValue("X", forHTTPHeaderField: "X-Requested-With")
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: payload, options: [])
        } catch {
            Loader.shared.hideLoader()
            print("Failed to convert payload to JSON: \(error)")
            return
        }
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                Loader.shared.hideLoader()
                print("Error during POST: \(error)")
                return
            }
            
            if let httpResponse = response as? HTTPURLResponse {
                print("HTTP Status Code: \(httpResponse.statusCode)")
            }
            
            if let data = data {
                Loader.shared.hideLoader()
                let responseString = String(data: data, encoding: .utf8) ?? "No response"
                print("Response: \(responseString)")
                DispatchQueue.main.async(execute: {
                    let vc = self.storyboard?.instantiateViewController(withIdentifier: "\(ListViewController.self)") as! ListViewController
                    vc.modalPresentationStyle = .fullScreen
                    self.present(vc, animated: true)
                })
                
            }
        }
        
        task.resume()
    }
    
}

