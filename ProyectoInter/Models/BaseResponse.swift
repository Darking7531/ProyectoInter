//
//  BaseResponse.swift
//  ProyectoInter
//
//  Created by Daniel Warner on 5/11/25.
//

import Foundation

struct BaseResponse<T: Decodable>: Decodable {
		let data: T?
		let message: String?
		let success: Bool?
}
