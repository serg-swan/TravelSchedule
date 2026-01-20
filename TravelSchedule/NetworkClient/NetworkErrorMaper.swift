//
//  NetworkErrorMaper.swift
//  TravelSchedule
//
//  Created by Сергей Лебедь on 17.01.2026.
//

import Foundation
enum NetworkErrorMapper {
    static func map(_ error: Error) -> ErrorStateType {
        let nsError = error as NSError
        
        if nsError.domain == NSURLErrorDomain {
            switch nsError.code {
            case NSURLErrorNotConnectedToInternet,
                NSURLErrorNetworkConnectionLost,
                NSURLErrorTimedOut,
                NSURLErrorCannotFindHost,
                NSURLErrorCannotConnectToHost,
            NSURLErrorDNSLookupFailed:
                return .noInternet
            default:
                return .serverError
            }
        }
        return .serverError
    }
}
