function die_number = rollDie()

    % Die Sprites
    die_One = 859;
    die_Two = 860;
    die_Three = 861;
    random_num = rand();

    if(random_num < 0.33)
        die_number = die_One;
    elseif(random_num < 0.66)
        die_number = die_Two;
    else
        die_number = die_Three;
    end


end
