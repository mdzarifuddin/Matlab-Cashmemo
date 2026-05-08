function varargout = poptab(varargin)
% POPTAB MATLAB code for poptab.fig
%      POPTAB, by itself, creates a new POPTAB or raises the existing
%      singleton*.
%
%      H = POPTAB returns the handle to a new POPTAB or the handle to
%      the existing singleton*.
%
%      POPTAB('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in POPTAB.M with the given input arguments.
%
%      POPTAB('Property','Value',...) creates a new POPTAB or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before poptab_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to poptab_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help poptab

% Last Modified by GUIDE v2.5 04-Oct-2018 00:51:01

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @poptab_OpeningFcn, ...
                   'gui_OutputFcn',  @poptab_OutputFcn, ...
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


% --- Executes just before poptab is made visible.
function poptab_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to poptab (see VARARGIN)
data=get(handles.uitable1,'Data');
data(:,:)=[];
set(handles.uitable1,'Data',data);
% Choose default command line output for poptab
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes poptab wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = poptab_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on selection change in popupmenu1.
function popupmenu1_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu1
% Get the index of the selected popupmenu item
sel_m=get(hObject,'value')
sel_sts(:,:)='8';
% Clear table content
%for i=1:10
  % sel_sts{i,1}='      ';
%end
% If "--- Select a Mouse ---" has been selected then set table with empty
% string
if(sel_m == 1)
   set(handles.uitable1,'data',sel_sts)
else
% If a "Mouse" has been selected then set "Selected" in the corresponding
% cell of the table
   sel_sts{sel_m - 1,1}='90';
   set(handles.uitable1,'data',sel_sts)
end

% --- Executes during object creation, after setting all properties.
function popupmenu1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes during object creation, after setting all properties.
function uitable1_CreateFcn(hObject, eventdata, handles)
% hObject    handle to uitable1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called
set(hObject,'data',sel_sts);


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
m=str2double(get(handles.Masaedit, 'string'));
    assignin('base','m','m')
    A=str2double(get(handles.Arias, 'string'));
    assignin('base','A','A')
    twovalues = fopen('twovalues.txt','w');
    fprintf(twovalues,'%6d\t%3d',m,A);
    fclose(twovalues);


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
saveState(handles)
end

    function saveState(handles)
        a='5';
        save('state.txt','state')