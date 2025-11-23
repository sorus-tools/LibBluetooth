//
//  FitnessMachineService.swift
//  Created by Michael Simms on 2/4/23.
//

import Foundation
import CoreBluetooth

/// @brief Key names used with the JSON parser.
let KEY_NAME_FITNESS_MACHINE_FLAGS = "Fitness Machine Flags"
let KEY_NAME_FITNESS_MACHINE_TYPE = "Fitness Machine Type"
let KEY_NAME_FITNESS_MACHINE_CHARACTERISTICS = "Fitness Machine Characteristics"
let KEY_NAME_FITNESS_MACHINE_AVERAGE_SPEED = "Average Speed"
let KEY_NAME_FITNESS_MACHINE_CADENCE = "Cadence"
let KEY_NAME_FITNESS_MACHINE_TOTAL_DISTANCE = "Total Distance"
let KEY_NAME_FITNESS_MACHINE_INCLINATION = "Inclination"
let KEY_NAME_FITNESS_MACHINE_PACE = "Pace"
let KEY_NAME_FITNESS_MACHINE_RESISTANCE = "Resistance"

let CHAR_INDOOR_BIKE_DATA = Data([0x2A, 0xD2])
let CHAR_FEATURES_DATA = Data([0x2A, 0xCC])
let CHAR_SUPPORTED_RES_DATA = Data([0x2A, 0xD6])

// Fitness Machine Types
let TREADMILL_SUPPORTED: UInt16 = 0x01
let CROSS_TRAINER_SUPPORTED: UInt16 = 0x02
let STEP_CLIMBER_SUPPORTED: UInt16 = 0x04
let STAIR_CLIMBER_SUPPORTED: UInt16 = 0x08
let ROWER_SUPPORTED: UInt16 = 0x10
let INDOOR_BIKE_SUPPORTED: UInt16 = 0x20

// Fitness Machine Features Field (4.3.1.1)
let AVERAGE_SPEED_SUPPORTED: UInt16 = 0x0001
let CADENCE_SUPPORTED: UInt16 = 0x0002
let TOTAL_DISTANCE_SUPPORTED: UInt16 = 0x0004
let INCLINATION_SUPPORTED: UInt16 = 0x0008
let ELEVATION_GAIN_SUPPORTED: UInt16 = 0x0010
let PACE_SUPPORTED: UInt16 = 0x0020
let STEP_COUNT_SUPPORTED: UInt16 = 0x0040
let RESISTANCE_LEVEL_SUPPORTED: UInt16 = 0x0080
let EXPENDED_ENERGY_SUPPORTED: UInt16 = 0x0100
let HEART_RATE_MEASUREMENT_SUPPORTED: UInt16 = 0x0200
let METABOLIC_EQUIVALENT_SUPPORTED: UInt16 = 0x0400
let ELAPSED_TIME_SUPPORTED: UInt16 = 0x0800
let REMAINING_TIME_SUPPORTED: UInt16 = 0x1000
let POWER_MEASUREMENT_SUPPORTED: UInt16 = 0x2000
let FORCE_ON_BELT_AND_POWER_OUTPUT_SUPPORTED: UInt16 = 0x4000
let USER_DATA_RETENTION_SUPPORTED: UInt16 = 0x8000

// Target Setting Features Field (4.3.1.2)
let SPEED_TARGET_SETTING_SUPPORTED: UInt16 = 0x0001
let INCLINATION_TARGET_SETTING_SUPPORTED: UInt16 = 0x0002
let RESISTANCE_TARGET_SETTING_SUPPORTED: UInt16 = 0x0004
let POWER_TARGET_SETTING_SUPPORTED: UInt16 = 0x0008
let HEART_RATE_TARGET_SETTING_SUPPORTED: UInt16 = 0x0010
let TARGETED_EXPENDED_ENERGY_CONFIGURATION_SUPPORTED: UInt16 = 0x0020
let TARGETED_STEP_NUMBER_CONFIGURATION_SUPPORTED: UInt16 = 0x0040
let TARGETED_STRIDE_NUMBER_CONFIGURATION_SUPPORTED: UInt16 = 0x0080
let TARGETED_DISTANCE_CONFIGURATION_SUPPORTED: UInt16 = 0x0080
let TARGETED_TRAINING_TIME_CONFIGURATION_SUPPORTED: UInt16 = 0x0100
let TARGETED_TIME_IN_TWO_HEART_RATE_ZONES_CONFIGURATION_SUPPORTED: UInt16 = 0x0200
let TARGETED_TIME_IN_THREE_HEART_RATE_ZONES_CONFIGURATION_SUPPORTED: UInt16 = 0x0400
let TARGETED_TIME_IN_FIVE_HEART_RATE_ZONES_CONFIGURATION_SUPPORTED: UInt16 = 0x0800
let INDOOR_BIKE_SIMULATION_PARAMETERS_SUPPORTED: UInt16 = 0x1000
let WHEEL_CIRCUMFERENCE_CONFIGURATION_SUPPORTED: UInt16 = 0x2000
let SPIN_DOWN_CONTROL_SUPPORTED: UInt16 = 0x4000
let TARGETED_CADENCE_CONFIGURATION_SUPPORTED: UInt16 = 0x8000

struct ServiceDataADType {
	var serviceDataADType: UInt8 = 0
	var fitnessMachineService: UInt16 = 0
	var flags: UInt8 = 0
	var fitnessMachineType: UInt16 = 0
}

enum FitnessMachineException: Error {
	case runtimeError(String)
}

func decodeFitnessMachineService(data: Data) throws -> Dictionary<String, UInt32> {
	var result: Dictionary<String, UInt32> = [:]

	if data.count < MemoryLayout<ServiceDataADType>.size {
		throw FitnessMachineException.runtimeError("Not enough data")
	}

	var serviceDataAD: ServiceDataADType = ServiceDataADType()
	serviceDataAD.serviceDataADType = data[0]
	serviceDataAD.fitnessMachineService = CFSwapInt16LittleToHost(read16(data: data.subdata(in: Range(1...2))))
	serviceDataAD.flags = data[3]
	serviceDataAD.fitnessMachineType = CFSwapInt16LittleToHost(read16(data: data.subdata(in: Range(4...5))))

	result[KEY_NAME_FITNESS_MACHINE_FLAGS] = UInt32(serviceDataAD.flags)
	result[KEY_NAME_FITNESS_MACHINE_TYPE] = UInt32(serviceDataAD.fitnessMachineType)

	return result
}

func decodeFitnessMachineCharacteristics(data: Data) throws -> Dictionary<String, UInt32> {
	if data.count < 2 {
		throw FitnessMachineException.runtimeError("Not enough data")
	}

	var response: Dictionary<String, UInt32> = [:]
	let fitnessMachineChars = CFSwapInt16LittleToHost(read16(data: data))
	response[KEY_NAME_FITNESS_MACHINE_CHARACTERISTICS] = UInt32(fitnessMachineChars)
	return response
}

func decodeTreadmillCharacteristics(data: Data) throws -> Dictionary<String, UInt32> {
	let response: Dictionary<String, UInt32> = [:]
	return response
}

func decodeCrossTrainerCharacteristics(data: Data) throws -> Dictionary<String, UInt32> {
	let response: Dictionary<String, UInt32> = [:]
	return response
}

func decodeStepClimberCharacteristics(data: Data) throws -> Dictionary<String, UInt32> {
	let response: Dictionary<String, UInt32> = [:]
	return response
}

func decodeStairClimberCharacteristics(data: Data) throws -> Dictionary<String, UInt32> {
	let response: Dictionary<String, UInt32> = [:]
	return response
}

func decodeRowerCharacteristics(data: Data) throws -> Dictionary<String, UInt32> {
	let response: Dictionary<String, UInt32> = [:]
	return response
}

func decodeIndoorBikeCharacteristics(data: Data) throws -> Dictionary<String, UInt32> {
	var response: Dictionary<String, UInt32> = [:]

	// Parse FTMS "Indoor Bike Data" — first 2 bytes are Flags (little-endian).
	// Fields then appear in a fixed order ONLY if their flag bit is set.
	let bytes = [UInt8](data)
	if bytes.count < 2 {
		throw FitnessMachineException.runtimeError("Not enough bytes")
	}
	let flags = UInt16(bytes[0]) | (UInt16(bytes[1]) << 8)
	var cursor = 2

	func advance(_ n: Int) { cursor += n }
	func readSInt16() -> Int16 { defer { cursor += 2 }
		return Int16(littleEndian: data[cursor..<(cursor+2)].withUnsafeBytes { $0.load(as: Int16.self) })
	}
	func readUInt16() -> UInt16 { defer { cursor += 2 }
		return UInt16(littleEndian: data[cursor..<(cursor+2)].withUnsafeBytes { $0.load(as: UInt16.self) })
	}

	// Bits (subset): 0 speed, 1 avg speed, 2 cadence, 3 avg cadence, 4 total distance,
	// 5 resistance level, 6 inst power, 7 avg power, 8-10 energy fields, etc.
	// Walk up to bit 5 and pull SINT16 when present.
	if (flags & (1 << 0)) != 0 { advance(2) }  // Instantaneous Speed (uint16, 0.01 km/h)
	if (flags & (1 << 1)) != 0 { advance(2) }  // Average Speed
	if (flags & (1 << 2)) != 0 {               // Instantaneous Cadence (uint16, 0.5 rpm)
		let cadence = readSInt16()
		response[KEY_NAME_FITNESS_MACHINE_CADENCE] = UInt32(cadence);
	}
	if (flags & (1 << 3)) != 0 { advance(2) }  // Average Cadence
	if (flags & (1 << 4)) != 0 { advance(3) }  // Total Distance (uint24, meters)
	if (flags & (1 << 5)) != 0 {               // Resistance Level (sint16, unitless)
		let resistanceLevel = readSInt16()
		response[KEY_NAME_FITNESS_MACHINE_RESISTANCE] = UInt32(resistanceLevel);
	}
	return response
}

func decodeFitnessMachineData(data: Data, characteristicId: CBUUID) throws -> Dictionary<String, UInt32> {
	if characteristicId == CBUUID(data: CHAR_INDOOR_BIKE_DATA) {
		return try decodeIndoorBikeCharacteristics(data: data)
	}
	throw FitnessMachineException.runtimeError("Unsupported message")
}
