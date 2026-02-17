//
//  Typecast.swift
//  GiftWrap
//
//  Created by kishan on 02/11/19.
//  Copyright © 2019 stark. All rights reserved.
//

import Foundation
import SwiftyJSON

func strFromJSON(_ data : JSON) -> String
{
    if data != JSON.null
    {
        return data.description
    }
    else
    {
        return ""
    }
}

func intFromJSON(_ data : JSON) -> Int
{
    if data != JSON.null
    {
        return intFromStr(data.description)
    }
    else
    {
        return 0
    }
}

func doubleFromJSON(_ data : JSON) -> Double
{
    if data != JSON.null
    {
        return doubleFromStr(data.description)
    }
    else
    {
        return 0
    }
}


func intFromStr(_ data : String) -> Int
{
    if let temp = Int(data)
    {
        return temp
    }
    else
    {
        return 0
    }
}


func boolFromStr(_ data: String) -> Bool {
    
    if data == "1" || data == "true"
    {
        return true
    }
    else
    {
        return false
    }
    
}


func boolFromJSON(_ data: JSON) -> Bool {
    
    return boolFromStr(strFromJSON(data))
    
}

func doubleFromStr(_ data : String) -> Double
{
    if let temp = Double(data)
    {
        return temp
    }
    else
    {
        return 0
    }
}

func doubleOfNDigit(_ value: Double, _ digit: Int = 2) -> String
{
    return String(format: "%.\(digit)f", value)
}

func amountValue(_ str : String) -> String
{
   return "$ " + doubleOfNDigit(doubleFromStr(str))
}

func strFromURL(_ data : URL!) -> String
{
    if data != nil
    {
        return data.description
    }
    else
    {
        return ""
    }
}

func convertToString (dateString: String, formatIn : String, formatOut : String) -> String {

   let dateFormater = DateFormatter()
    dateFormater.timeZone = NSTimeZone(abbreviation: "UTC") as TimeZone?
   dateFormater.dateFormat = formatIn
   let date = dateFormater.date(from: dateString)

   dateFormater.timeZone = NSTimeZone.system

   dateFormater.dateFormat = formatOut
   let timeStr = dateFormater.string(from: date!)
   return timeStr
}
