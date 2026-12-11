if DEF(DEBUG)
        call BATTLETYPE_DEXNAV_DEBUG
        ld a, DEBUG
endc
    dexnav_ChooseWildEncounter:
        farcall SetBadgeBaseLevel
        ld a, [wTimeOfDay]
        cp EVE
        jr nz, .try
        ld a, DAY
        call .try
        ret z
        ld a, NITE
    .try
        call DexNav_GetSlotTable