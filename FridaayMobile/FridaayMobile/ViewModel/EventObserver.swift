//  EventObserver.swift

public protocol EventObserver: AnyObject {
    associatedtype EventType

    func on(event: EventType)
}

public extension EventObserver {
    func observe<T>(_ emitter: EventEmitting<T>) where T == EventType {
        emitter.onEvent = { [weak self] event in
            self?.on(event: event)
        }
    }
}
