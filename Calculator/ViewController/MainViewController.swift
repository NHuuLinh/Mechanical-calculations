//
//  MainViewController.swift
//  Calculator
//
//  Created by Huu Linh Nguyen on 13/8/25.
//

import UIKit

class MainViewController: UIViewController {

    @IBOutlet weak var caculatorCLV: UICollectionView!
    typealias DataSource = UICollectionViewDiffableDataSource<MainSection, SubItem>
    typealias Snapshot = NSDiffableDataSourceSnapshot<MainSection, SubItem>
    private lazy var dataSource = makeDataSource()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        creatCell()
        appleSnapshot()
    }
}
extension MainViewController: UICollectionViewDelegate, UICollectionViewDelegateFlowLayout {
    func creatCell(){
        caculatorCLV.delegate = self
        let nib = UINib(nibName: "SubMainCollectionViewCell", bundle: nil)
        caculatorCLV.register(nib, forCellWithReuseIdentifier: "SubMainCollectionViewCell")
    }
    func makeDataSource()-> DataSource{
        let dataSource = DataSource(collectionView: caculatorCLV) { collectionView, indexPath, itemIdentifier in
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "SubMainCollectionViewCell", for: indexPath) as! SubMainCollectionViewCell
            cell.bindleData(data: itemIdentifier)
            return cell
        }
        return dataSource
    }
    func appleSnapshot(animatingDifferences: Bool = true){
        var snapShot = Snapshot()
        for section in MainSection.allCases {
            if let items = sectionData[section] {
                snapShot.appendSections([section])
                snapShot.appendItems(items,toSection: section)
            }
        }
        dataSource.apply(snapShot,animatingDifferences: animatingDifferences)
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return MainSection.allCases.count
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat{
        return 10
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 10
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize{
        let size:CGFloat = self.view.frame.width / 3 - 20
        return CGSize(width: size, height: size)
    }
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let viewcontrollers = [LeadScrewViewController(),IndexTableViewController()]
        self.navigationController?.pushViewController(viewcontrollers[indexPath.row], animated: true)
        
    }
    
}
