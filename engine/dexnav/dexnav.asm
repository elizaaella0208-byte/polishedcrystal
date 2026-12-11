dexnav_ChooseWildEncounter:
    farcall SetBadgeBaseLevel
    ld a, [wTimeOfDay]
    xor a
    cp EVE
    jr nz, .try
    ld nz DAY