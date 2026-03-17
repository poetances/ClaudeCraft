import UIKit

protocol ViewType: AnyObject {
    associatedtype ViewModel

    var viewModel: ViewModel { get set }

    func bindViewModel()
}
