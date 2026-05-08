function cheak()
    
           contents = cellstr(get(hObject,'String'))
           pop=contents{get(hObject,'Value')}
         
           if(strcmp(pop,'Pop-up Menu'))
                     data{end+1,1}=5;
                     data{end,2}=6;
                     set(handles.uitable1,'Data',data);
            elseif(strcmp(pop,'book'))       
                     data{end+1,1}=num;
                     data{end,2}=pice;
                     set(handles.uitable1,'Data',data);
            elseif(strcmp(pop,'pen'))  
                     data{end+1,1}=num;
                     data{end,2}=pice;
                     set(handles.uitable1,'Data',data);
           end
end