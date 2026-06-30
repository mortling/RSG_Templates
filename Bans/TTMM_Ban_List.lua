if TTMM_Ban_List then
    return
end

TTMM_Ban_List = {

    unitBanList = {
        -- Supportive units that have relatively too high rating
        'g000uu5006', -- Elf-oracle
        'g000uu6114', -- Магистр оккультизма
        -- Playable races’ leaders
        'g000uu0072', -- Archdevil
        'g000uu0021', -- Archmage
        'g000uu0070', -- Duke
        'g000uu8010', -- Dryad
        'g000uu0045', -- Engineer
        'g000uu0098', -- Lich Queen
        'g000uu0044', -- King's Guard
        'g000uu8009', -- Forest Lord
        'g000uu0097', -- Nosferatu
        'g000uu0019', -- Pegasus Knight
        'g000uu0096', -- Death Knight
        'g000uu0020', -- Tracker
        'g000uu0071', -- Counselor
        'g000uu8011', -- Guard
        'g000uu0046', -- Lore Keeper
        'g000uu0073', -- Baroness
        'g000uu0099', -- Banshee
        'g000uu0047', -- Elder
        'g000uu8012', -- Wise One
        'g000uu0022', -- Archangel
        -- ?
        'g000uu0094', -- Doomdrake
        -- Neutral Elf Leaders under 140 xp_killed
        'g000uu5111', -- Дикий Кентавр
        'g000uu8115', -- Кентавр Латник
        'g000uu8116', -- Кентавр Странник
        'g000uu5105', -- Лесной эльф
        'g000uu8106', -- Мольфар
        'g000uu8119', -- Охотник
        -- NeutralHuman Leaders under 140 xp_killed
        'g000uu5103', -- Копейщик
        'g000uu5101', -- Крестьянин
        'g000uu5201', -- Сквайр
        -- Big neutrals with relatively low value (<400)
        'g000uu6112', -- Wild Giant
        'g000uu6012', -- Wild Giant Leader
        -- Too strong leaders that take 2/3 and more value of a group
        'g000uu5356', -- Паладин
        'g000uu5010', -- Wild Skylord
        'g000uu8150', -- Элитный наемник
        'g000uu6115', -- Верховный король Гномов
        'g000uu6015', -- Верховный король Гномов
    },

    itemBanList = {
        'g000ig9045', -- Сфера ликантропии
        'g000ig3029', -- Ужасающий топор
        'g000ig1021', -- Знамя восстановления (часто появляется и разочаровывает своей неуместностью)
        'g000ig4034', -- Перстень чародея (реликвия) (часто появляется и разочаровывает своей неуместностью)
        'g000ig9134', -- Талисман Морского Змея
        'g000ig9136', -- Талисман Холмового Великана
        'g000ig9150', -- Талисман Тролля
        'g000ig9138', -- Талисман Демона
        'g000ig3031', -- Молот Короля Гномов (артефакт)
        'g000ig3032', -- Пернач Главы Клана (артефакт)
        'g000ig4010', -- Жезл Власти (реликвия)
        'g000ig4023', -- Кольцо Имира (реликвия)
        'g000ig4012', -- Ритуальная трубка (реликвия)
    }
}
