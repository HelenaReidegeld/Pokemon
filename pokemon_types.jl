# effectiveness-Tabelle anlegen
effectiveness = DataFrame(Normal = [1, 1, 1, 1, 1, 1, 2, 1, 1],
                            Fire = [1, 1/2, 2, 1, 1/2, 1/2, 1, 1, 2],
                            Water = [1, 1/2, 1/2, 2, 2, 1/2, 1, 1, 1],
                            Electric = [1, 1, 1, 1/2, 1, 1, 1, 1, 2],
                            Grass = [1, 2, 1/2, 1/2, 1/2, 2, 1, 2, 1/2],
                            Ice = [1, 2, 1, 1, 1, 1/2, 2, 1, 1],
                            Fighting = [1, 1, 1, 1, 1, 1, 1, 1, 1],
                            Poison = [1, 1, 1, 1, 1/2, 1, 1/2, 1/2, 2],
                            Ground = [1, 1, 2, 0, 2, 2, 1, 1/2, 1])

# Pokémontype Row zuordnen
function eff(atk, def)
    if atk == Normal
        return effectiveness[1, def]
    elseif atk == Fire
        return effectiveness[2, def]
    elseif atk == Water
        return effectiveness[3, def]
    elseif atk == Electric
        return effectiveness[4, def]
    elseif atk == Grass
        return effectiveness[5, def]
    elseif atk == Ice
        return effectiveness[6, def]
    elseif atk == Fighting
        return effectiveness[7, def]
    elseif atk == Poison
        return effectiveness[8, def]
    else atk == Ground
        return effectiveness[9, def]
    end 
end

# Tabellenwert als string
function eff_string(eff)
    if eff(atk, def) == 2
        return "super effective!"
    elseif eff(atk, def) == 1/2
        return "not very effective..."
    elseif  eff(atk, def) == 0
        return "no effect!"
    else eff(atk, def) == 1
        return "normally effective."
    end
end

# Ausgabe
function attack(atk, def)
    println("The Pokémon used a $atk attack against the $def Pokémon. This is $(eff_string(eff)).")
end