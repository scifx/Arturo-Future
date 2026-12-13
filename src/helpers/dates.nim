#=======================================================
# Arturo
# Programming Language + Bytecode VM compiler
# (c) 2019-2026 Yanis Zafirópulos
#
# @file: helpers/dates.nim
#=======================================================

#=======================================
# Libraries
#=======================================

import std/times

import helpers/datearithmetic

import vm/errors

import vm/values/custom/[vquantity, vrational]

import vm/values/printable
import vm/values/value

#=======================================
# Methods
#=======================================

proc dateDiff*(x: Value, y: Value): Value =
    ## the time between given dates, as a :quantity (in seconds)
    let diff = dateDifference(x.eobj[], y.eobj[])
    if diff.rKind == NormalRational and diff.den == 1:
        newQuantity(newInteger(diff.num), "s")
    else:
        newQuantity(newRational(diff), "s")

proc dateShift*(x: Value, y: Value, op: string, sign: int): Value =
    ## given date, shifted by a time :quantity
    ## (days, weeks, months & years are calendar-aware,
    ## as with `after` & `before`)
    if unlikely(not isTimeQuantity(y.q)):
        Error_InvalidOperation(op, valueKind(x, withBigInfo=true), valueKind(y, withBigInfo=true))

    if sign < 0:
        newDate(shiftDate(x.eobj[], y.q, negative=true))
    else:
        newDate(shiftDate(x.eobj[], y.q, negative=false))
