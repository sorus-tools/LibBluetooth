//
//  CGMService.swift
//  Created by Michael Simms on 3/24/25.
//

import Foundation

let MISSING_CRC: UInt8 = 0x80
let INVALID_CRC: UInt8 = 0x81

struct CgmMeasurement {
	var size: UInt8 = 0
	var flags: UInt8 = 0
	var gluconseConcentration: UInt16 = 0
}
