import Foundation
import Combine

final class MineViewModel: ViewModelType {
    // MARK: - Input

    struct Input {
        let viewDidLoad: AnyPublisher<Void, Never>
    }

    // MARK: - Output

    struct Output {
        let title: AnyPublisher<String, Never>
        let description: AnyPublisher<String, Never>
    }

    // MARK: - Properties

    private var cancellables = Set<AnyCancellable>()

    // MARK: - Transform

    func transform(input: Input) -> Output {
        let title = Just("我的")
            .eraseToAnyPublisher()

        let description = Just("这是个人中心页面")
            .eraseToAnyPublisher()

        return Output(
            title: title,
            description: description
        )
    }
}
