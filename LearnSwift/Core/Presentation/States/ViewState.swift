//
//  ViewState.swift
//  LearnSwift
//
//  Clean Architecture - Generic UI View State
//

import Foundation

/// Generic enum representing UI execution states.
enum ViewState<T: Equatable>: Equatable {
    case idle
    case loading
    case loaded(T)
    case error(String)
}
