# input
println("Please choose an attacker type and an defender type:")

# defining types
abstract type AbstractType end
struct Normal <: AbstractType end
struct Fire <: AbstractType end
struct Water <: AbstractType end
struct Electric <: AbstractType end
struct Grass <: AbstractType end
struct Ice <: AbstractType end
struct Fighting <: AbstractType end
struct Poison <: AbstractType end
struct Ground <: AbstractType end

# defining constants
const no_effect = 0 
const not_very_effective = 1/2
const normally_effective = 1
const super_effective = 2

# functions

# effectiveness same type
eff(atk::AbstractType, def::AbstractType) = not_very_effective
eff(atk::Fighting, def::Fighting) = normally_effective
eff(atk::Ground, def::Ground) = normally_effective

# effectiveness different types
eff(atk::Fire, def::Water) = not_very_effective
eff(atk::Water, def::Grass) = not_very_effective
eff(atk::Electric, def::Grass) = not_very_effective
eff(atk::Grass, def::Fire) = not_very_effective
eff(atk::Grass, def::Poison) = not_very_effective
eff(atk::Ice, def::Fire) = not_very_effective
eff(atk::Ice, def::Water) = not_very_effective
eff(atk::Fighting, def::Poison) = not_very_effective
eff(atk::Poison, def::Ground) = not_very_effective
eff(atk::Ground, def::Grass) = not_very_effective

eff(atk::Fire, def::Grass) = super_effective
eff(atk::Fire, def::Ice) = super_effective
eff(atk::Water, def::Fire) = super_effective
eff(atk::Water, def::Ground) = super_effective
eff(atk::Electric, def::Water) = super_effective
eff(atk::Grass, def::Water) = super_effective
eff(atk::Grass, def::Ground) = super_effective
eff(atk::Ice, def::Grass) = super_effective
eff(atk::Ice, def::Ground) = super_effective
eff(atk::Fighting, def::Ice) = super_effective
eff(atk::Fighting, def::Normal) = super_effective
eff(atk::Poison, def::Grass) = super_effective
eff(atk::Ground, def::Fire) = super_effective
eff(atk::Ground, def::Electric) = super_effective
eff(atk::Ground, def::Poison) = super_effective

eff(atk::Electric, def::Ground) = no_effect

# convert effectiveness into strings
function eff_string(atk::AbstractType, def::AbstractType)
    if eff(atk, def) == super_effective
        return "super effective!"
    elseif eff(atk, def) == not_very_effective
        return "not very effective..."
    elseif  eff(atk, def) == no_effect
        return "no effect!"
    else eff(atk, def) == normally_effective
        return "normally effective."
    end
end

# attack function
function attack!(atk::AbstractType, def::AbstractType)
    effectiveness = eff(atk, def)
    println("The Pokémon used a $(typeof(atk)) attack against the $(typeof(def)) Pokémon. This is $(eff_string(effectiveness))")
end