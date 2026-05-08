function varargout = tess(varargin)
% TESS MATLAB code for tess.fig
%      TESS, by itself, creates a new TESS or raises the existing
%      singleton*.
%
%      H = TESS returns the handle to a new TESS or the handle to
%      the existing singleton*.
%
%      TESS('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in TESS.M with the given input arguments.
%
%      TESS('Property','Value',...) creates a new TESS or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before tess_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to tess_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help tess

% Last Modified by GUIDE v2.5 25-Sep-2018 10:44:48

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @tess_OpeningFcn, ...
                   'gui_OutputFcn',  @tess_OutputFcn, ...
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


% --- Executes just before tess is made visible.
function tess_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to tess (see VARARGIN)

% Choose default command line output for tess
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes tess wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = tess_OutputFcn(hObject, eventdata, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;


% --- Executes on button press in pushbutton1.
function pushbutton1_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
y=[23 24];
set(handles.text2,'string',num2str(y));


% --- Executes on selection change in popupmenu1.
function popupmenu1_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu1 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu1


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
% Determine the selected data set.
y=[24 67];

val = get(handles.popupmenu1, 'Value');
% Set current data to the selected data set.
switch val
   case 1 % User selects pen.
   set(handles.text2,'string',num2str(y));
   case 2 % User selects book.
  set(handles.text2,'string',num2str(y));
   case 3 % User selects pencil.
   set(handles.text2,'string',num2str(y));
end
% Save the handles structure.
guidata(hObject,handles)
