

import UIKit

class BooksViewController: UIViewController {

    @IBOutlet weak var collectionView: UICollectionView!
    
    var books: [Book] = []
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadBooksFromPlist()
        collectionView.dataSource = self
        collectionView.delegate = self
    }
    
    func loadBooksFromPlist() {
        guard let path = Bundle.main.path(forResource: "books", ofType: "plist"),
              let data = NSArray(contentsOfFile: path) as? [[String: Any]] else { return }
        
        books = data.compactMap { dict in
            guard let title = dict["title"] as? String,
                  let author = dict["author"] as? String,
                  let description = dict["description"] as? String,
                  let imageName = dict["imageName"] as? String else { return nil }
            return Book(title: title, author: author, description: description, imageName: imageName)
        }
    }
}

extension BooksViewController: UICollectionViewDataSource {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return books.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "BookCell", for: indexPath) as! BookCell
        cell.configure(with: books[indexPath.item])
        return cell
    }
}

extension BooksViewController: UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let storyboard = UIStoryboard(name: "Main", bundle: nil)
        if let detailVC = storyboard.instantiateViewController(withIdentifier: "BookDetailViewController") as? BookDetailViewController {
            detailVC.book = books[indexPath.item]
            navigationController?.pushViewController(detailVC, animated: true)
        }
    }
}


