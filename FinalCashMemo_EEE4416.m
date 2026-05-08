function varargout = FinalCashMemo_EEE4416(varargin)
% FINALCASHMEMO_EEE4416 MATLAB code for FinalCashMemo_EEE4416.fig
%      FINALCASHMEMO_EEE4416, by itself, creates a new FINALCASHMEMO_EEE4416 or raises the existing
%      singleton*.
%
%      H = FINALCASHMEMO_EEE4416 returns the handle to a new FINALCASHMEMO_EEE4416 or the handle to
%      the existing singleton*.
%
%      FINALCASHMEMO_EEE4416('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in FINALCASHMEMO_EEE4416.M with the given input arguments.
%
%      FINALCASHMEMO_EEE4416('Property','Value',...) creates a new FINALCASHMEMO_EEE4416 or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before FinalCashMemo_EEE4416_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to FinalCashMemo_EEE4416_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help FinalCashMemo_EEE4416

% Last Modified by GUIDE v2.5 17-Jun-2019 03:06:33

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @FinalCashMemo_EEE4416_OpeningFcn, ...
                   'gui_OutputFcn',  @FinalCashMemo_EEE4416_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before FinalCashMemo_EEE4416 is made visible.
function FinalCashMemo_EEE4416_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to FinalCashMemo_EEE4416 (see VARARGIN)
Ncolumns=4
Nrows=0
set(handles.uitable1,'Data',cell(Nrows,Ncolumns))
%set date
f=datestr(now,'yyyy-mm-dd_HH:MM:SS');
set(handles.text4,'string',f);
%set memo no
num = randi(30000,1);
set(handles.text19, 'String', num);
% Choose default command line output for FinalCashMemo_EEE4416
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes FinalCashMemo_EEE4416 wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = FinalCashMemo_EEE4416_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;



function edit1_Callback(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit1 as text
%        str2double(get(hObject,'String')) returns contents of edit1 as a double


% --- Executes during object creation, after setting all properties.
function edit1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit2_Callback(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit2 as text
%        str2double(get(hObject,'String')) returns contents of edit2 as a double


% --- Executes during object creation, after setting all properties.
function edit2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit3_Callback(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit3 as text
%        str2double(get(hObject,'String')) returns contents of edit3 as a double


% --- Executes during object creation, after setting all properties.
function edit3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
data = get(handles.uitable1, 'data');
data(end,:)=[];
set(handles.uitable1, 'data', data);

% --- Executes on selection change in popupmenu2.
function popupmenu2_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu2 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu2
contents = cellstr(get(hObject,'String'))
pop=contents{get(hObject,'Value')}

if(strcmp(pop,'BOOK'))
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'BOOK'};
        data(end,2)={120};
        data(end,3)={1};
        data(end,4)={120};
        set(handles.uitable1, 'data', data);
        
elseif(strcmp(pop,'PEN'))       
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'PEN'};
        data(end,2)={5};
        data(end,3)={1};
        data(end,4)={5};
        set(handles.uitable1, 'data', data);
       
elseif(strcmp(pop,'PENCIL'))  
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'PENCIL'};
        data(end,2)={10};
        data(end,3)={1};
        data(end,4)={10};
        set(handles.uitable1, 'data', data);
        
elseif(strcmp(pop,'CALCULATOR'))       
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'CALCULATOR'};
        data(end,2)={1200};
        data(end,3)={1};
        data(end,4)={1200};
        set(handles.uitable1, 'data', data);
       
elseif(strcmp(pop,'BAG'))  
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'BAG'};
        data(end,2)={350};
        data(end,3)={1};
        data(end,4)={350};
        set(handles.uitable1, 'data', data);
        
elseif(strcmp(pop,'KEYBOARD'))       
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'KEYBOARD'};
        data(end,2)={450};
        data(end,3)={1};
        data(end,4)={450};
        set(handles.uitable1, 'data', data);
       
elseif(strcmp(pop,'MOUSE'))  
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'MOUSE'};
        data(end,2)={250};
        data(end,3)={1};
        data(end,4)={250};
        set(handles.uitable1, 'data', data);

elseif(strcmp(pop,'CABLE'))       
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'CABLE'};
        data(end,2)={80};
        data(end,3)={1};
        data(end,4)={80};
        set(handles.uitable1, 'data', data);
       
elseif(strcmp(pop,'HEADPHONE'))  
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'HEADPHONE'};
        data(end,2)={750};
        data(end,3)={1};
        data(end,4)={750};
        set(handles.uitable1, 'data', data);
        
elseif(strcmp(pop,'LIGHT'))       
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'LIGHT'};
        data(end,2)={280};
        data(end,3)={1};
        data(end,4)={280};
        set(handles.uitable1, 'data', data);
       
        
elseif(strcmp(pop,'FAN'))  
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'FAN'};
        data(end,2)={550};
        data(end,3)={1};
        data(end,4)={550};
        set(handles.uitable1, 'data', data);
        
elseif(strcmp(pop,'POWERBANK'))       
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'POWERBANK'};
        data(end,2)={1250};
        data(end,3)={1};
        data(end,4)={1250};
        set(handles.uitable1, 'data', data);
       
elseif(strcmp(pop,'MULTIMETER'))  
        data=get(handles.uitable1, 'data');
        data(end+1,:)={'MULTIMETER'};
        data(end,2)={950};
        data(end,3)={1};
        data(end,4)={950};
        set(handles.uitable1, 'data', data);
                
end

% --- Executes during object creation, after setting all properties.
function popupmenu2_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit5_Callback(hObject, eventdata, handles)
% hObject    handle to edit5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit5 as text
%        str2double(get(hObject,'String')) returns contents of edit5 as a double


% --- Executes during object creation, after setting all properties.
function edit5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit6_Callback(hObject, eventdata, handles)
% hObject    handle to edit6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit6 as text
%        str2double(get(hObject,'String')) returns contents of edit6 as a double


% --- Executes during object creation, after setting all properties.
function edit6_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global a;
global b;
data=get(handles.uitable1,'Data');
a=(data{end,2});
b=(data{end,3});
data{end,4}=a*b;
set(handles.uitable1,'Data',data);
guidata(hObject,handles);

% count Row number
global m;
global n;
data=get(handles.uitable1,'Data');
[m,n]=size(data)


% calculate sub total
global sub_total;
sub_total=0;
data=get(handles.uitable1,'Data');
for i=1:m
    data=get(handles.uitable1,'Data');
    sub_total=sub_total+data{i,4};
end
set(handles.text11,'string',sub_total);

% calculate vat
global vat;
vat=(sub_total*15)/100;
set(handles.text12,'string',vat);

%calculate discount
global discount;
promo_code=get(handles.edit9,'string');
if strcmp('GALIBSIR',promo_code)
   discount=((vat+sub_total)*10)/100;
   set(handles.text13,'string',discount);

elseif strcmp('FUADSIR',promo_code)
    discount=((vat+sub_total)*10)/100;
    set(handles.text13,'string',discount);
elseif strcmp('ZARIF162',promo_code)
   discount=((vat+sub_total)*10)/100;
   set(handles.text13,'string',discount);
elseif strcmp('SHOUMIK158',promo_code)
    discount=((vat+sub_total)*10)/100;
    set(handles.text13,'string',discount);
elseif strcmp('BARI166',promo_code)
   discount=((vat+sub_total)*10)/100;
   set(handles.text13,'string',discount);
elseif strcmp('FAHIM156',promo_code)
   discount=((vat+sub_total)*10)/100;
   set(handles.text13,'string',discount);   
else 
    discount=[0];
   set(handles.text13,'string',discount);
end
%calculate total
global total;
total=((sub_total+vat)-discount);
set(handles.text14,'string',total);



function edit9_Callback(hObject, eventdata, handles)
% hObject    handle to edit9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit9 as text
%        str2double(get(hObject,'String')) returns contents of edit9 as a double


% --- Executes during object creation, after setting all properties.
function edit9_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton5.
function pushbutton5_Callback(hObject, eventdata, handles)

 print(handles.figure1,'finalcashmemo_excel','-dpdf');


% --- Executes on button press in pushbutton6.
function pushbutton6_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
