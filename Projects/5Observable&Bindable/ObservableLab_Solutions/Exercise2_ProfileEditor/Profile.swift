//
//  Profile.swift
//  ObservableLab_Solutions
//

import Observation

@Observable
class Profile
{
    var name = ""
    var email = ""
    var age = 18
    var isSubscribed = false

    var isValid: Bool
    {
        return !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && email.contains("@")
    }
}
