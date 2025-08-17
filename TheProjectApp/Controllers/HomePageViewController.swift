//
//  HomePageViewController.swift
//  TheProjectApp
//
//  Created by Ashu Sharma on 17/08/25.
//

import UIKit

class HomePageViewController: UIViewController {

    @IBOutlet weak var nameTextField: UILabel!
    var user: UserObject?
    
    @IBOutlet weak var PageController: UIPageControl!
    @IBOutlet weak var CollectionView: UICollectionView!
    
    var HomeViewItems: [HomeViewModel] = [
        HomeViewModel(title: "stay ssfe and Stay Healthy !", subtitle: "An apple a day keeps the doctor away", image: .image),
        HomeViewModel(title: "stay ssfe and Stay Healthy !", subtitle: "An apple a day keeps the doctor away", image: .image),
        HomeViewModel(title: "stay ssfe and Stay Healthy !", subtitle:  "An apple a day keeps the doctor away", image: .image)
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.nameTextField.text = self.user?.name ?? "No Name"
        
        setupPagecontroller()
        setupCollectionView()
    }
    
    func setupPagecontroller() {
        PageController.currentPage = 0
        PageController.numberOfPages = HomeViewItems.count
    }
    
    func setupCollectionView() {
        CollectionView.dataSource = self
        CollectionView.delegate = self
        CollectionView.register(.init(nibName: "\(HomeCollectionViewCell.self)", bundle: nil), forCellWithReuseIdentifier: "\(HomeCollectionViewCell.self)")
    }

}

extension HomePageViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        return 10
//    }
//
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = tableView.dequeueReusableCell(withIdentifier: "featuredCell", for: indexPath)
//        return cell
//    }
//
//
//
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return HomeViewItems.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "HomeCollectionViewCell", for: indexPath) as! HomeCollectionViewCell
        let data = HomeViewItems[indexPath.row]
        cell.imageView.image = data.image
        cell.titleLabel.text = data.title
        cell.subTitleLabel.text = data.subtitle
        cell.cornerRadius = 12
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return .init(width: collectionView.frame.width, height: collectionView.frame.height)
    }
    
    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
            let page = Int(scrollView.contentOffset.x / scrollView.frame.width)
            PageController.currentPage = page
        }
}


