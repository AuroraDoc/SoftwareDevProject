% returns [Personal change, Work change, Business change]
function changeArr = eventSpace(fileName)

    currEventsTable = readtable(fileName, "FileType","text");
    
    randEvent = currEventsTable(randi(height(currEventsTable)));
    
    if(~randEvent.Options)
        changeArr = [randEvent.Personal1 randEvent.Work1 randEvent.Business1];
        msgbox(randEvent.Event, "Event");

    else
        answer = questdlg(randEvent.Event, "Event", randEvent.Option1, randEvent.Option2);

        switch answer
            case randEvent.Option1
                changeArr = [randEvent.Personal1 randEvent.Work1 randEvent.Business1];
                
            case randEvent.Option2
                changeArr = [randEvent.Personal2 randEvent.Work2 randEvent.Business2];
        end
    end
end
