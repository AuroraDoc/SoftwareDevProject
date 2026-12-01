function [nextRow, nextCol] = moveToNextPress(currTurn)

    switch currTurn
        case 2
            nextRow = 2;
            nextCol = 3;

        case 4
            nextRow = 3;
            nextCol = 8;

        case 6
            nextRow = 8;
            nextCol = 7;

        case 8
            nextRow = 7;
            nextCol = 2;

end
