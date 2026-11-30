clear
clc
close all

mainScreen;

game_Start = 1;
year = 1;
quarter = 0;

partOfMove = 1;
rollClicked = 0;



while game_Start == 1 && year < 5

    % draw the right board in the single window
    if partOfMove == 1
        drawScene(game_scene_1, mainWorldBackround_DBP);
    elseif partOfMove == 2
        drawScene(game_scene_1, mainWorldBackround_DB);
    elseif partOfMove == 3
        drawScene(game_scene_1,mainWorldBackround_GB,mainWorldForeground_GB);
    end

    [row_clicked, col_clicked] = getMouseInput(game_scene_1);

    if partOfMove == 1
        % the big X
        if row_clicked == 2 && col_clicked == 12
            partOfMove = 2;
        end

    elseif partOfMove == 2
        % clicking anywhere on the dice board rolls
        while rollClicked == 0

            if row_clicked >= 3 && row_clicked <= 8 && col_clicked >= 1 && col_clicked <= 13
                
                currDieNum = getDieNum();
                curr_die = translateDie(currDieNum);
                mainWorldBackround_DB(5:6, 10:11) = curr_die;
                
                rollClicked = 1;
    
                quarter = quarter + 1;
                disp("year is: " + year + " quarter is: " + quarter)

                %moves the player icon when screen is clicked
                if quarter == 1

                    player_Col = 4;

                    if currDieNum == 1

                        player_Row = 6;

                    elseif currDieNum == 2

                        player_Row = 5;

                    else

                        player_Row = 4;

                    end
                elseif quarter == 2

                    player_Row = 2;

                    if currDieNum == 1

                        player_Col = 6;

                    elseif currDieNum == 2

                        player_Col = 7;

                    else

                        player_Col = 8;

                    end
                elseif quarter == 3

                    player_Col = 9;

                    if currDieNum == 1

                        player_Row = 4;

                    elseif currDieNum == 2

                        player_Row = 5;

                    else

                        player_Row = 6;

                    end
                else

                    player_Row = 8;

                    if currDieNum == 1

                        player_Col = 8;

                    elseif currDieNum == 2

                        player_Col = 7;

                    else

                        player_Col = 6;

                    end
                end


                if quarter == 4

                    quarter = 0;
                    year = year + 1;

                end    

            end
        end

        if row_clicked == 2 && col_clicked == 12

            partOfMove = 3;

        end

    elseif partOfMove == 3

        mainWorldForeground_GB(player_Row ,player_Col) = player_P;
        
        if row_clicked == 2 && col_clicked == 12

            partOfMove = 4;

        end

    end
    



end