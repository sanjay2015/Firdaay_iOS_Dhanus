// EventEmitting

import Foundation

public class EventEmitting<Event> {
    public var onEvent: ((Event) -> Void)?

    public init() {}

    public func emit(event: Event) {
        assert(onEvent != nil, "onEvent is nil")
        if Thread.isMainThread {
            self.onEvent?(event)
        } else {
            DispatchQueue.main.async {
                self.onEvent?(event)
            }
        }
    }
}
