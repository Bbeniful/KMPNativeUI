//
//  SkieSwiftFlow+Wrapper.swift
//  iosApp
//
//  Created by Benjámin Szilágyi on 2025. 11. 26..
//

import Shared
import Foundation
import Combine

extension SkieSwiftFlow {
    func asAsyncStream() -> AsyncStream<Element> {
        AsyncStream { continuation in
            let task = Task {
                do {
                    for await value in self {
                        continuation.yield(value)
                    }
                    continuation.finish()
                } catch {
                    continuation.finish()
                }
            }

            continuation.onTermination = { @Sendable _ in
                task.cancel()
            }
        }
    }
    
}



