//
//  Counter.swift
//  ObservableLab_Solutions
//

import Observation

@Observable
class Counter
{
    var count = 0
    var step = 1
    var title = "My Counter"

    func reset()
    {
        count = 0
        step = 1
    }
}
