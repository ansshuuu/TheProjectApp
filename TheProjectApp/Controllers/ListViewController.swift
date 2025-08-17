//
//  ListViewController.swift
//  TheProjectApp
//
//  Created by Ashu Sharma on 17/08/25.
//

import UIKit



class ListViewController: UIViewController {
    
    @IBOutlet weak var ListTableView: UITableView!
    
    var users: [UserObject] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        ListTableView.dataSource = self
        ListTableView.delegate = self
        
        ListTableView.register(.init(nibName: "\(ListTableViewCell.self)", bundle: nil), forCellReuseIdentifier: "\(ListTableViewCell.self)")
        
        fetchUser()
    }
    
    func fetchUser() {
        Loader.shared.showLoader(on: self.view)
        let urlString = "http://199.192.26.248:8000/sap/opu/odata/sap/ZCDS_C_TEST_REGISTER_NEW_CDS/ZCDS_C_TEST_REGISTER_NEW"
        
        guard let url = URL(string: urlString) else {
            print("Invalid URL")
            return
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        request.addValue("application/json", forHTTPHeaderField: "Accept")
        
        let task = URLSession.shared.dataTask(with: request) { [weak self] data, response, error in
            if let error = error {
                Loader.shared.hideLoader()
                print("Error: \(error.localizedDescription)")
                return
            }
            
            guard let data = data else {
                Loader.shared.hideLoader()
                print("No data found")
                return
            }
            
            do {
                let user = try JSONDecoder().decode(ArrayUserModel.self, from: data)
                self?.users = user.d.results  // convert single object to array
                DispatchQueue.main.async {
                    Loader.shared.hideLoader()
                    self?.ListTableView.reloadData()
                }
            } catch {
                Loader.shared.hideLoader()
                print("Decoding Error: \(error)")
            }
        }
        
        task.resume()
    }
}

extension ListViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "\(ListTableViewCell.self)", for: indexPath) as! ListTableViewCell
        let user = users[indexPath.row]
        cell.titleLabel.text = "\(user.name ?? "N/A")  |  \(user.email ?? "")"
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "\(HomePageViewController.self)") as! HomePageViewController
        vc.user = users[indexPath.row]
        self.present(vc, animated: true)
    }
}
