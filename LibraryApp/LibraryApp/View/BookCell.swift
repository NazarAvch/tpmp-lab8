import UIKit

// MARK: - Ячейка коллекции для книги
class BookCell: UICollectionViewCell {
    
    @IBOutlet weak var bookImageView: UIImageView!
    @IBOutlet weak var titleLabel: UILabel!
    
    func configure(with book: Book) {
        titleLabel.text = book.title
        bookImageView.image = UIImage(named: book.imageName)
    }
}
