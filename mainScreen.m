%GAMEBOARD
    %Sprites in use
    
    blank_Space = 1;
    blue_Whole = 169;
    oran_Whole = 170;
    purp_Whole = 171;
    gren_Whole = 172;
    blue_topL = 201;
    blue_topR = 202;
    blue_botL = 233;
    blue_botR = 234;
    purp_topL = 203;
    purp_topR = 204;
    purp_botL = 235;
    purp_botR = 236;
    player_P = 137;
    
    %game_sceneGameBoard = simpleGameEngine('retro_packV5.png',16,16,5,[245,245,245]);
    
    gameBoard_BG = [blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space;
                    blank_Space purp_topL purp_topR oran_Whole purp_Whole gren_Whole blue_topL blue_topR blank_Space;
                    blank_Space purp_botL purp_botR blank_Space blank_Space blank_Space blue_botL blue_botR blank_Space;
                    blank_Space gren_Whole blank_Space blank_Space blank_Space blank_Space blank_Space oran_Whole blank_Space;
                    blank_Space purp_Whole blank_Space blank_Space blank_Space blank_Space blank_Space purp_Whole blank_Space;
                    blank_Space oran_Whole blank_Space blank_Space blank_Space blank_Space blank_Space gren_Whole blank_Space;
                    blank_Space blue_topL blue_topR blank_Space blank_Space blank_Space purp_topL purp_topR blank_Space;
                    blank_Space blue_botL blue_botR gren_Whole purp_Whole oran_Whole purp_botL purp_botR blank_Space;
                    blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space];

    gameBoard_FG = blank_Space * ones(size(gameBoard_BG));    
    mainWorldBackround_GB = blank_Space * ones(9, 13);
    mainWorldForeground_GB = blank_Space * ones(9, 13);    
    
    %drawScene(game_scene,gameBoard_BG,gameBoard_FG);

%DiceBoard
    %Sprites in use
    TOPL_letter_R = 161;
    TOPR_letter_R = 162;
    BOTL_letter_R = 193;
    BOTR_letter_R = 194;
    TOPL_letter_O = 163;
    TOPR_letter_O = 164;
    BOTL_letter_O = 195;
    BOTR_letter_O = 196;
    TOPL_letter_L = 165;
    TOPR_letter_L = 166;
    BOTL_letter_L = 197;
    BOTR_letter_L = 198;
    chosen_die = 169;
    
    %Die Sprite Position
    die_rowONE = 3;
    die_rowTWO = 4;
    die_colONE = 10;
    die_colTWO = 11;

    % game_scene = simpleGameEngine('retro_packV5.png',16,16,5,[245,245,245]);
    
    diceBoard = [oran_Whole purp_Whole gren_Whole oran_Whole purp_Whole gren_Whole oran_Whole purp_Whole gren_Whole oran_Whole purp_Whole gren_Whole oran_Whole;
                gren_Whole blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space purp_Whole;
                purp_Whole TOPL_letter_R TOPR_letter_R TOPL_letter_O TOPR_letter_O TOPL_letter_L TOPR_letter_L TOPL_letter_L TOPR_letter_L chosen_die chosen_die blank_Space gren_Whole; 
                oran_Whole BOTL_letter_R BOTR_letter_R BOTL_letter_O BOTR_letter_O BOTL_letter_L BOTR_letter_L BOTL_letter_L BOTR_letter_L chosen_die chosen_die blank_Space oran_Whole;
                gren_Whole blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space purp_Whole;
                purp_Whole oran_Whole gren_Whole purp_Whole oran_Whole gren_Whole purp_Whole oran_Whole gren_Whole purp_Whole oran_Whole purp_Whole gren_Whole];
    
    mainWorldBackround_DB = blank_Space * ones(9, 13);
    
    % drawScene(game_scene, diceBoard);

%Prompt Display
    %Sprites in use
    let_A = 980;
    let_B = 981;
    let_C = 982;
    let_D = 983;
    let_E = 984;
    let_F = 985;
    let_G = 986;
    let_H = 987;
    let_I = 988;
    let_J = 989;
    let_K = 990;
    let_L = 991;
    let_M = 992;
    let_N = 1012;
    let_O = 1013;
    let_P = 1014; 
    let_Q = 1015;
    let_R = 1016; 
    let_S = 1017;
    let_T = 1018;
    let_U = 1019;
    let_V = 1020;
    let_W = 1021;
    let_X = 1022;
    let_Y = 1023;
    let_Z = 1024;
    BIG_X = 825;
    diceBoardPrompt = [blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space BIG_X blank_Space;
                       blank_Space let_H let_E let_Y blank_Space let_I let_T blank_Space let_I let_S blank_Space blank_Space blank_Space;
                       blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space; 
                       blank_Space let_T let_I let_M let_E blank_Space let_T let_O blank_Space blank_Space blank_Space blank_Space blank_Space;
                       blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space;
                       blank_Space let_R let_O let_L let_L blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space;
                       blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space blank_Space];

    mainWorldBackround_DBP = blank_Space * ones(9, 13);


game_scene_3 = simpleGameEngine('retro_packV5.png',16,16,5,[245,245,245]);

mainWorldBackround_GB(1:9,3:11) = gameBoard_BG;

mainWorldForeground_GB(1:9,3:11) = gameBoard_FG;

mainWorldForeground_GB(2,12) = BIG_X;

%drawScene(game_scene_3,mainWorldBackround_GB,mainWorldForeground_GB);

game_scene_2 = simpleGameEngine('retro_packV5.png',16,16,5,[245,245,245]);

mainWorldBackround_DB(3:8,1:13) = diceBoard;
mainWorldBackround_DB(2,12) = BIG_X;

%drawScene(game_scene_2,mainWorldBackround_DB);

game_scene_1 = simpleGameEngine('retro_packV5.png',16,16,5,[245,245,245]);

mainWorldBackround_DBP(2:8,1:13) = diceBoardPrompt;

%drawScene(game_scene_1,mainWorldBackround_DBP);