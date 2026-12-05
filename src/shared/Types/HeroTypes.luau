--!strict
-- Shared compile-time data contracts. Add fields as hero systems are implemented.
export type HeroRole = "Vanguard" | "Striker" | "Ranger" | "Mage" | "Support" | "Controller"

export type HeroStats = {
    MaxHealth: number,
    Attack: number,
    Defense: number,
    Speed: number,
}

export type HeroDefinition = {
    Id: string,
    DisplayName: string,
    Rarity: number,
    Role: HeroRole,
    BaseStats: HeroStats,
}

return {}
