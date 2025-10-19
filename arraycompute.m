function varargout = arraycompute(varargin)
% ARRAYCOMPUTE MATLAB code for arraycompute.fig
%      ARRAYCOMPUTE, by itself, creates a new ARRAYCOMPUTE or raises the existing
%      singleton*.
%
%      H = ARRAYCOMPUTE returns the handle to a new ARRAYCOMPUTE or the handle to
%      the existing singleton*.
%
%      ARRAYCOMPUTE('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in ARRAYCOMPUTE.M with the given input arguments.
%
%      ARRAYCOMPUTE('Property','Value',...) creates a new ARRAYCOMPUTE or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before arraycompute_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to arraycompute_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help arraycompute

% Last Modified by GUIDE v2.5 21-Feb-2025 17:12:16

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @arraycompute_OpeningFcn, ...
                   'gui_OutputFcn',  @arraycompute_OutputFcn, ...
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


% --- Executes just before arraycompute is made visible.
function arraycompute_OpeningFcn(hObject, eventdata, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to arraycompute (see VARARGIN)

% Choose default command line output for arraycompute
handles.output = hObject;
movegui(gcf,"center");
set(gcf,'NumberTitle','off','Name','天线阵列远场和近场计算系统');
% Update handles structure
guidata(hObject, handles);

% UIWAIT makes arraycompute wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = arraycompute_OutputFcn(hObject, eventdata, handles) 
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



function edit11_Callback(hObject, eventdata, handles)
% hObject    handle to edit11 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit11 as text
%        str2double(get(hObject,'String')) returns contents of edit11 as a double


% --- Executes during object creation, after setting all properties.
function edit11_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit11 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit12_Callback(hObject, eventdata, handles)
% hObject    handle to edit12 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit12 as text
%        str2double(get(hObject,'String')) returns contents of edit12 as a double


% --- Executes during object creation, after setting all properties.
function edit12_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit12 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit13_Callback(hObject, eventdata, handles)
% hObject    handle to edit13 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit13 as text
%        str2double(get(hObject,'String')) returns contents of edit13 as a double


% --- Executes during object creation, after setting all properties.
function edit13_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit13 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit14_Callback(hObject, eventdata, handles)
% hObject    handle to edit14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit14 as text
%        str2double(get(hObject,'String')) returns contents of edit14 as a double


% --- Executes during object creation, after setting all properties.
function edit14_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit15_Callback(hObject, eventdata, handles)
% hObject    handle to edit15 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit15 as text
%        str2double(get(hObject,'String')) returns contents of edit15 as a double


% --- Executes during object creation, after setting all properties.
function edit15_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit15 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit16_Callback(hObject, eventdata, handles)
% hObject    handle to edit16 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit16 as text
%        str2double(get(hObject,'String')) returns contents of edit16 as a double


% --- Executes during object creation, after setting all properties.
function edit16_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit16 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit17_Callback(hObject, eventdata, handles)
% hObject    handle to edit17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit17 as text
%        str2double(get(hObject,'String')) returns contents of edit17 as a double


% --- Executes during object creation, after setting all properties.
function edit17_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit18_Callback(hObject, eventdata, handles)
% hObject    handle to edit18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit18 as text
%        str2double(get(hObject,'String')) returns contents of edit18 as a double


% --- Executes during object creation, after setting all properties.
function edit18_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit19_Callback(hObject, eventdata, handles)
% hObject    handle to edit19 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit19 as text
%        str2double(get(hObject,'String')) returns contents of edit19 as a double


% --- Executes during object creation, after setting all properties.
function edit19_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit19 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit20_Callback(hObject, eventdata, handles)
% hObject    handle to edit20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit20 as text
%        str2double(get(hObject,'String')) returns contents of edit20 as a double


% --- Executes during object creation, after setting all properties.
function edit20_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit21_Callback(hObject, eventdata, handles)
% hObject    handle to edit21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit21 as text
%        str2double(get(hObject,'String')) returns contents of edit21 as a double


% --- Executes during object creation, after setting all properties.
function edit21_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit22_Callback(hObject, eventdata, handles)
% hObject    handle to edit22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit22 as text
%        str2double(get(hObject,'String')) returns contents of edit22 as a double


% --- Executes during object creation, after setting all properties.
function edit22_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit23_Callback(hObject, eventdata, handles)
% hObject    handle to edit23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit23 as text
%        str2double(get(hObject,'String')) returns contents of edit23 as a double


% --- Executes during object creation, after setting all properties.
function edit23_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton3.
function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
closereq;


% --- Executes on button press in pushbutton9.
function pushbutton9_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton9 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel16,'Visible','on');
set(handles.uipanel6,'Visible','off');

% --- Executes on button press in pushbutton6.
function pushbutton6_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton6 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel16,'Visible','off');
set(handles.uipanel17,'Visible','on');
set(handles.uipanel24,'Visible','off');
set(handles.uipanel26,'Visible','off');
% --- Executes on button press in pushbutton7.
function pushbutton7_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton7 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel16,'Visible','on');
set(handles.uipanel17,'Visible','on');
set(handles.uipanel24,'Visible','on');
set(handles.uipanel2,'Visible','on');
set(handles.uipanel26,'Visible','on');
set(handles.uipanel31,'Visible','off');
% --- Executes on button press in pushbutton8.
function pushbutton8_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel31,'Visible','on');
set(handles.uipanel17,'Visible','on');
set(handles.uipanel24,'Visible','on');
set(handles.uipanel2,'Visible','on');
set(handles.uipanel26,'Visible','on');
set(handles.uipanel35,'Visible','off');
% --- Executes on button press in pushbutton10.
function pushbutton10_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel16,'Visible','off');
set(handles.uipanel6,'Visible','on');


% --- Executes on button press in pushbutton12.
function pushbutton12_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton12 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
%set(handles.uipanel16,'Visible','off');
%set(handles.uipanel17,'Visible','off');
set(handles.uipanel24,'Visible','on');
%set(handles.uipanel26,'Visible','off');


function edit24_Callback(hObject, eventdata, handles)
% hObject    handle to edit24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit24 as text
%        str2double(get(hObject,'String')) returns contents of edit24 as a double


% --- Executes during object creation, after setting all properties.
function edit24_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit25_Callback(hObject, eventdata, handles)
% hObject    handle to edit25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit25 as text
%        str2double(get(hObject,'String')) returns contents of edit25 as a double


% --- Executes during object creation, after setting all properties.
function edit25_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit26_Callback(hObject, eventdata, handles)
% hObject    handle to edit26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit26 as text
%        str2double(get(hObject,'String')) returns contents of edit26 as a double


% --- Executes during object creation, after setting all properties.
function edit26_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit27_Callback(hObject, eventdata, handles)
% hObject    handle to edit27 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit27 as text
%        str2double(get(hObject,'String')) returns contents of edit27 as a double


% --- Executes during object creation, after setting all properties.
function edit27_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit27 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit28_Callback(hObject, eventdata, handles)
% hObject    handle to edit28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit28 as text
%        str2double(get(hObject,'String')) returns contents of edit28 as a double


% --- Executes during object creation, after setting all properties.
function edit28_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit29_Callback(hObject, eventdata, handles)
% hObject    handle to edit29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit29 as text
%        str2double(get(hObject,'String')) returns contents of edit29 as a double


% --- Executes during object creation, after setting all properties.
function edit29_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit30_Callback(hObject, eventdata, handles)
% hObject    handle to edit30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit30 as text
%        str2double(get(hObject,'String')) returns contents of edit30 as a double


% --- Executes during object creation, after setting all properties.
function edit30_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit31_Callback(hObject, eventdata, handles)
% hObject    handle to edit31 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit31 as text
%        str2double(get(hObject,'String')) returns contents of edit31 as a double


% --- Executes during object creation, after setting all properties.
function edit31_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit31 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit32_Callback(hObject, eventdata, handles)
% hObject    handle to edit32 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit32 as text
%        str2double(get(hObject,'String')) returns contents of edit32 as a double


% --- Executes during object creation, after setting all properties.
function edit32_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit32 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit33_Callback(hObject, eventdata, handles)
% hObject    handle to edit33 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit33 as text
%        str2double(get(hObject,'String')) returns contents of edit33 as a double


% --- Executes during object creation, after setting all properties.
function edit33_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit33 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit36_Callback(hObject, eventdata, handles)
% hObject    handle to edit36 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit36 as text
%        str2double(get(hObject,'String')) returns contents of edit36 as a double


% --- Executes during object creation, after setting all properties.
function edit36_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit36 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in kaishi.

function kaishi_Callback(hObject, eventdata, handles)
% hObject    handle to kaishi (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

Nx=str2num(get(handles.edit30,'string'));
Ny=str2num(get(handles.edit31,'string'));
d=str2num(get(handles.edit32,'string'));
amplitude = ones(Nx, Ny); % 激励幅度
phase = zeros(Nx, Ny); % 激励相位
f=str2num(get(handles.edit33,'string'))*10^9;
c=3e8;%光速
compcommand=get(handles.popupmenu10,'value');
% 生成天线单元的位置
x=d*((1:Nx)-(Nx+1)/2);
y=d*((1:Ny)-(Ny+1)/2);
[x, y] = meshgrid(x, y);
% 

% 定义近场计算平面
z_plane = 0.5; % 计算平面z坐标（单位：波长）
x_range = linspace(-5, 5, 500); % X方向计算网格
y_range = linspace(-5, 5, 500); % Y方向计算网格
[X, Y] = meshgrid(x_range, y_range);


% 叠加所有天线单元的场
E_total = zeros(size(X));

if compcommand==1
    for i = 1:Nx
        for j = 1:Ny
            x0 = x(i, j);
            y0 = y(i, j);
            E = amplitude(i, j) * ideal_field(x0, y0, 0, X, Y, z_plane) * exp(1i * phase(i, j));
            E_total = E_total + E;
        end
    end
elseif compcommand == 2
    for i = 1:Nx
        for j = 1:Ny
            x0 = x(i, j);
            y0 = y(i, j);
            E = amplitude(i, j) * dipole_field(x0, y0, 0, X, Y, z_plane,f,c) * exp(1i * phase(i, j));
            E_total = E_total + E;
        end
    end
end

% 计算电磁能量密度
W = 0.5 * abs(E_total).^2;
W_dB=10.*log(W);

% 可视化结果
%figure;
axes(handles.axes16);
imagesc(x_range,y_range, W);
colorbar;
title('Near-field Electromagnetic Energy Distribution');
xlabel('X (wavelengths)');
ylabel('Y (wavelengths)');
axis([-6 6 -6 6])
axis equal;


% --- Executes on button press in pushbutton15.
function pushbutton15_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton15 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit30,'string','');
set(handles.edit31,'string','');
set(handles.edit32,'string','');
set(handles.edit33,'string','');
set(handles.edit36,'string','');

try
    delete(allchild(handles.axes16));
end


% --- Executes on button press in pushbutton20.
function pushbutton20_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
%set(handles.uipanel16,'Visible','off');
set(handles.uipanel17,'Visible','on');
set(handles.uipanel24,'Visible','off');
%set(handles.uipanel26,'Visible','off');

% --- Executes on button press in pushbutton23.
function pushbutton23_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel29,'Visible','on');
set(handles.uipanel26,'Visible','on');
set(handles.uipanel17,'Visible','on');
set(handles.uipanel24,'Visible','on');
set(handles.uipanel16,'Visible','on');
function edit42_Callback(hObject, eventdata, handles)
% hObject    handle to edit42 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit42 as text
%        str2double(get(hObject,'String')) returns contents of edit42 as a double


% --- Executes during object creation, after setting all properties.
function edit42_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit42 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit44_Callback(hObject, eventdata, handles)
% hObject    handle to edit44 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit44 as text
%        str2double(get(hObject,'String')) returns contents of edit44 as a double


% --- Executes during object creation, after setting all properties.
function edit44_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit44 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit45_Callback(hObject, eventdata, handles)
% hObject    handle to edit45 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit45 as text
%        str2double(get(hObject,'String')) returns contents of edit45 as a double


% --- Executes during object creation, after setting all properties.
function edit45_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit45 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit46_Callback(hObject, eventdata, handles)
% hObject    handle to edit46 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit46 as text
%        str2double(get(hObject,'String')) returns contents of edit46 as a double


% --- Executes during object creation, after setting all properties.
function edit46_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit46 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit47_Callback(hObject, eventdata, handles)
% hObject    handle to edit47 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit47 as text
%        str2double(get(hObject,'String')) returns contents of edit47 as a double


% --- Executes during object creation, after setting all properties.
function edit47_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit47 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit48_Callback(hObject, eventdata, handles)
% hObject    handle to edit48 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit48 as text
%        str2double(get(hObject,'String')) returns contents of edit48 as a double


% --- Executes during object creation, after setting all properties.
function edit48_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit48 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit49_Callback(hObject, eventdata, handles)
% hObject    handle to edit49 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit49 as text
%        str2double(get(hObject,'String')) returns contents of edit49 as a double


% --- Executes during object creation, after setting all properties.
function edit49_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit49 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit50_Callback(hObject, eventdata, handles)
% hObject    handle to edit50 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit50 as text
%        str2double(get(hObject,'String')) returns contents of edit50 as a double


% --- Executes during object creation, after setting all properties.
function edit50_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit50 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit51_Callback(hObject, eventdata, handles)
% hObject    handle to edit51 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit51 as text
%        str2double(get(hObject,'String')) returns contents of edit51 as a double


% --- Executes during object creation, after setting all properties.
function edit51_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit51 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit52_Callback(hObject, eventdata, handles)
% hObject    handle to edit52 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit52 as text
%        str2double(get(hObject,'String')) returns contents of edit52 as a double


% --- Executes during object creation, after setting all properties.
function edit52_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit52 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit53_Callback(hObject, eventdata, handles)
% hObject    handle to edit53 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit53 as text
%        str2double(get(hObject,'String')) returns contents of edit53 as a double


% --- Executes during object creation, after setting all properties.
function edit53_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit53 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit54_Callback(hObject, eventdata, handles)
% hObject    handle to edit54 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit54 as text
%        str2double(get(hObject,'String')) returns contents of edit54 as a double


% --- Executes during object creation, after setting all properties.
function edit54_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit54 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton21.
function pushbutton21_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
array_params.f=str2num(get(handles.edit46,'string'));
array_params.fo=str2num(get(handles.edit46,'string'));%频率
array_params.radius=str2num(get(handles.edit47,'string'));
array_params.nelem=str2num(get(handles.edit48,'string'));
array_params.EF=str2num(get(handles.edit49,'string'));
array_params.flag.gain=get(handles.popupmenu8,'value')-1;
array_params.tilt.option=get(handles.popupmenu5,'value')-1;
plotcommand.EP=get(handles.popupmenu2,'value')-1;
plotcommand.AF=get(handles.popupmenu3,'value')-1;
plotcommand.PAT=get(handles.popupmenu4,'value')-1;
array_params.flag.wgt=0;% 0=uniform , 1=taylorweighting （不管）
array_params.flag.error_rand=0;% 0=ideal(no rand) , 1= random phase （不管）
array_params.flag.error_quant=0;% 0=ideal(no quant) , 1=quant （不管）
array_params.tilt.angle=30;%（不管）
array_params.error.rand.amp.onesigma=0.5;%dB
array_params.error.rand.phs.onesigma=6;%degrees
array_params.bits=6;


% theta and Phi angle parameters
theta_angle.numpt=361;
phi_angle.numpt=361;

theta_angle.min=0;
theta_angle.max=90;
phi_angle.min=0;
phi_angle.max=360;
theta_angle.scan=0;
phi_angle.scan=90;
plotcommand.coord=0;
plotcommand.error=0;
plotcommand.INTGAIN=0;

array_params.dBfloor.EP=-20;
array_params.dBfloor.PAT=-50;

% % computations

if array_params.flag.wgt==0
    array_params.amp_wgts.mat=ones(array_params.nelem);
% else
%     array_params.amp_wgts.vec.x=
end

if array_params.flag.error_rand==0
    array_params.error.rand.amp.mat=ones(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat_dB=10*log(array_params.error.rand.amp.mat);
    array_params.error.rand.phs.mat=zeros(size(array_params.amp_wgts.mat));
elseif array_params.flag.error_rand==1
    array_params.error.rand.amp.mat_dB=array_params.error.rand.amp.onesigma*randn(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat=10.^(array_params.error.rand.amp.mat_dB/10);
    array_params.error.rand.phs.onesigma*randn(size(array_params.amp_wgts.mat));
end

% % meshgrid
theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpt);
phi_angle.vec=linspace(phi_angle.min,phi_angle.max,phi_angle.numpt);
[theta_angle.mat,phi_angle.mat]=meshgrid(theta_angle.vec,phi_angle.vec);


if array_params.tilt.option == 0
    array_params.tilt_mat=[1 0 0;0 1 0;0 0 1];
elseif array_params.tilt.option ==1
    array_params.tilt_mat=[cosd(array_params.tilt.angle)-sind(array_params.tilt.angle) 0;sind(array_params.tilt.angle) cosd(array_params.tilt.angle) 0;0 0 1];
% elseif array_params.tilt.option == 2
% elseif array_params.tilt.option == 3
%
end
sinspace.umat=sind(theta_angle.mat).*cosd(phi_angle.mat);
sinspace.vmat=sind(theta_angle.mat).*sind(phi_angle.mat);
sinspace.wmat=sqrt(abs(1-(sinspace.umat.^2)-(sinspace.vmat.^2)));
sinspace.uo=sind(theta_angle.scan)*cosd(phi_angle.scan);
sinspace.vo=sind(theta_angle.scan)*sind(phi_angle.scan);
sinspace.wo=sqrt(1-(sinspace.uo.^2)-(sinspace.vo.^2));

sinspace.uvwmat=[sinspace.umat(:).';sinspace.vmat(:).';sinspace.wmat(:).'];
sinspace.uvwmatnew=array_params.tilt_mat*sinspace.uvwmat;
sinspace.umatnew=reshape(sinspace.uvwmatnew(1,:),size(sinspace.umat));
sinspace.vmatnew=reshape(sinspace.uvwmatnew(2,:),size(sinspace.vmat));
sinspace.wmatnew=reshape(sinspace.uvwmatnew(3,:),size(sinspace.wmat));

if plotcommand.coord == 0
    plotxy.x=sinspace.umatnew;
    plotxy.y=sinspace.vmatnew;
    plotxy.xtxt='u';
    plotxy.ytxt='v';
    plotxy.xtick.min=-1;
    plotxy.xtick.max=1;
    plotxy.ytick.min=-1;
    plotxy.ytick.max=1;
    plotxy.tick.delta=.25;
% elseif plotcommand.coord == 1
%     radacoord.thetaAZmat=atan2(sinspace.umat,sinspace.wmat)*180/pi;
%     radacoord.thetaELmat=asind(sinspace.vmat);
%     plotxy.x=radacoord.thetaAZmat;
%     plotxy.y=radacoord.thetaELmat;
%     ......
end

array.size=size(theta_angle.mat);
array.EP=zeros(array.size);
array.AF=zeros(array.size);
array.PAT=zeros(array.size);



% compute AF1
if array_params.flag.error_quant == 0
    [array.AF,array.AF_mag,array.AF_dB,array.AF_dBnorm]=compute_loop_2D_AF(array_params.amp_wgts.mat,array_params.radius,array_params.nelem,array_params.f,array_params.fo,array_params.error.rand.amp.mat,array_params.error.rand.phs.mat,sinspace.umat,sinspace.vmat,sinspace.uo,sinspace.vo);
% elseif array_params.flag.error_quant == 1

end


% compute EP
[array.EP,array.EP_mag,array.EP_dB,array.EP_dBnorm]=compute_2D_EP(theta_angle.mat,array_params.EF);

% compute PAT
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=compute_2D_PAT(array.EP,array.AF);


% compute Gain
% if array_params.flag.gain == 1


% % Plotting

if plotcommand.error == 1
    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    imagesc(array_params.error.rand.amp.mat_dB)
    shading interp
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Random Amplitude Error(dB)')
    xlabel('Elements in x'),ylabel('Elements in y')
    view(2)
    colorbar
    caxis([-2 2])
    set(gca,'FontSize',14,'FontWeight','bold')
    set(gcf,'color','white');

    h=figure;clf
    binvector=[-2:.1:2];
    set(gcf,'DefaultLineLineWidth',1.5)
    hist(array_params.error.rand.amp.mat_dB(:),binvector);
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Amplitude Error Distribution')
    xlabel('Amplitude Error Bins (dB)')
    axis tight
    set(gca,'XTick',[-2:0.5:2])
    set(gcf,'color','white');
end

if plotcommand.EP == 1
    plotEP=array.EP_dBnorm;
    plotEP(array.EP_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;

    %h=figure;clf
    axes(handles.axes3);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,array.EP_dBnorm)
    shading interp
    colorbar
    caxis([array_params.dBfloor.EP 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)

    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes5);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotEP)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end


if plotcommand.AF == 1
    axes(handles.axes5);
    plotAF=array.AF_dBnorm;
    plotAF(array.AF_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    %h=figure;clf
    axes(handles.axes3);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes5);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end

if plotcommand.PAT == 1
    plotPAT=array.PAT_dBnorm;
    plotPAT(array.PAT_dBnorm<=array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    %h=figure;clf
    axes(handles.axes3);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes5);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end

% --- Executes on button press in pushbutton22.
function pushbutton22_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit46,'string','');
set(handles.edit47,'string','');
set(handles.edit48,'string','');
set(handles.edit49,'string','');
try
    delete(allchild(handles.axes3));
end
try
    delete(allchild(handles.axes5));
end
% --- Executes on button press in radiobutton1.
function radiobutton1_Callback(hObject, eventdata, handles)
% hObject    handle to radiobutton1 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hint: get(hObject,'Value') returns toggle state of radiobutton1


% --- Executes on selection change in popupmenu2.
function popupmenu2_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu2 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu2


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


% --- Executes on selection change in popupmenu3.
function popupmenu3_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu3 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu3


% --- Executes during object creation, after setting all properties.
function popupmenu3_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu4.
function popupmenu4_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu4 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu4


% --- Executes during object creation, after setting all properties.
function popupmenu4_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu4 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu5.
function popupmenu5_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu5 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu5


% --- Executes during object creation, after setting all properties.
function popupmenu5_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu5 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu8.
function popupmenu8_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu8 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu8


% --- Executes during object creation, after setting all properties.
function popupmenu8_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu8 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton24.
function pushbutton24_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)


% --- Executes on button press in pushbutton25.
function pushbutton25_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel16,'Visible','on');
set(handles.uipanel17,'Visible','off');
set(handles.uipanel24,'Visible','off');
set(handles.uipanel26,'Visible','off');
set(handles.uipanel2,'Visible','on');


% --- Executes on selection change in popupmenu10.
function popupmenu10_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu10 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu10


% --- Executes during object creation, after setting all properties.
function popupmenu10_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu10 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit58_Callback(hObject, eventdata, handles)
% hObject    handle to edit58 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit58 as text
%        str2double(get(hObject,'String')) returns contents of edit58 as a double


% --- Executes during object creation, after setting all properties.
function edit58_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit58 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu11.
function popupmenu11_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu11 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu11 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu11


% --- Executes during object creation, after setting all properties.
function popupmenu11_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu11 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu12.
function popupmenu12_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu12 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu12 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu12


% --- Executes during object creation, after setting all properties.
function popupmenu12_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu12 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu13.
function popupmenu13_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu13 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu13 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu13


% --- Executes during object creation, after setting all properties.
function popupmenu13_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu13 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu14.
function popupmenu14_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu14 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu14


% --- Executes during object creation, after setting all properties.
function popupmenu14_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu14 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu15.
function popupmenu15_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu15 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu15 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu15


% --- Executes during object creation, after setting all properties.
function popupmenu15_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu15 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton26.
function pushbutton26_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
array_params.f=str2num(get(handles.edit42,'string'));
array_params.fo=str2num(get(handles.edit42,'string'));
array_params.nelem.x=str2num(get(handles.edit44,'string'));%x方向阵元数量
array_params.nelem.y=str2num(get(handles.edit45,'string'));%y方向阵元数量
array_params.d.x=(1/(1+sind(90)))*(11.803/array_params.fo);
array_params.d.y=(1/(1+sind(90)))*(11.803/array_params.fo);
array_params.EF=str2num(get(handles.edit58,'string'));
array_params.flag.gain=get(handles.popupmenu11,'value')-1;
array_params.flag.wgt=0;% 0=uniform , 1=taylorweighting
array_params.flag.error_rand=0;% 0=ideal(no rand) , 1= random phase
array_params.flag.error_quant=0;% 0=ideal(no quant) , 1=quant
array_params.tilt.option=get(handles.popupmenu12,'value')-1;
array_params.tilt.angle=30;
array_params.error.rand.amp.onesigma=0.5;%dB
array_params.error.rand.phs.onesigma=6;%degrees
array_params.bits=6;


% theta and Phi angle parameters
theta_angle.numpt=361;
phi_angle.numpt=361;

theta_angle.min=0;
theta_angle.max=90;
phi_angle.min=0;
phi_angle.max=360;
theta_angle.scan=0;
phi_angle.scan=90;

plotcommand.coord=0;
plotcommand.error=0;
plotcommand.EP=get(handles.popupmenu13,'value')-1;
plotcommand.AF=get(handles.popupmenu14,'value')-1;
plotcommand.PAT=get(handles.popupmenu15,'value')-1;
plotcommand.INTGAIN=0;

array_params.dBfloor.EP=-20;
array_params.dBfloor.PAT=-50;

% % computations

if array_params.flag.wgt==0
    array_params.amp_wgts.mat=ones(array_params.nelem.y,array_params.nelem.x);
% else
%     array_params.amp_wgts.vec.x=
end

if array_params.flag.error_rand==0
    array_params.error.rand.amp.mat=ones(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat_dB=10*log(array_params.error.rand.amp.mat);
    array_params.error.rand.phs.mat=zeros(size(array_params.amp_wgts.mat));
elseif array_params.flag.error_rand==1
    array_params.error.rand.amp.mat_dB=array_params.error.rand.amp.onesigma*randn(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat=10.^(array_params.error.rand.amp.mat_dB/10);
    array_params.error.rand.phs.onesigma*randn(size(array_params.amp_wgts.mat));
end

% % meshgrid
theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpt);
phi_angle.vec=linspace(phi_angle.min,phi_angle.max,phi_angle.numpt);
[theta_angle.mat,phi_angle.mat]=meshgrid(theta_angle.vec,phi_angle.vec);


if array_params.tilt.option == 0
    array_params.tilt_mat=[1 0 0;0 1 0;0 0 1];
elseif array_params.tilt.option == 1
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [cosd(angle), -sind(angle), 0; 
                             sind(angle),  cosd(angle), 0; 
                             0,           0,           1]; % 绕 z 轴
elseif array_params.tilt.option == 2
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [1, 0, 0; 
                             0, cosd(angle), -sind(angle); 
                             0, sind(angle), cosd(angle)]; % 绕 x 轴
elseif array_params.tilt.option == 3
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [cosd(angle), 0, sind(angle); 
                             0, 1, 0; 
                             -sind(angle), 0, cosd(angle)]; % 绕 y 轴
else
    error('Invalid tilt option.');
end


sinspace.umat=sind(theta_angle.mat).*cosd(phi_angle.mat);
sinspace.vmat=sind(theta_angle.mat).*sind(phi_angle.mat);
sinspace.wmat=sqrt(abs(1-(sinspace.umat.^2)-(sinspace.vmat.^2)));
sinspace.uo=sind(theta_angle.scan)*cosd(phi_angle.scan);
sinspace.vo=sind(theta_angle.scan)*sind(phi_angle.scan);
sinspace.wo=sqrt(1-(sinspace.uo.^2)-(sinspace.vo.^2));

sinspace.uvwmat=[sinspace.umat(:).';sinspace.vmat(:).';sinspace.wmat(:).'];
sinspace.uvwmatnew=array_params.tilt_mat*sinspace.uvwmat;
sinspace.umatnew=reshape(sinspace.uvwmatnew(1,:),size(sinspace.umat));
sinspace.vmatnew=reshape(sinspace.uvwmatnew(2,:),size(sinspace.vmat));
sinspace.wmatnew=reshape(sinspace.uvwmatnew(3,:),size(sinspace.wmat));

if plotcommand.coord == 0
    plotxy.x=sinspace.umatnew;
    plotxy.y=sinspace.vmatnew;
    plotxy.xtxt='u';
    plotxy.ytxt='v';
    plotxy.xtick.min=-1;
    plotxy.xtick.max=1;
    plotxy.ytick.min=-1;
    plotxy.ytick.max=1;
    plotxy.tick.delta=.25;
% elseif plotcommand.coord == 1
%     radacoord.thetaAZmat=atan2(sinspace.umat,sinspace.wmat)*180/pi;
%     radacoord.thetaELmat=asind(sinspace.vmat);
%     plotxy.x=radacoord.thetaAZmat;
%     plotxy.y=radacoord.thetaELmat;
%     ......
end

array.size=size(theta_angle.mat);
array.EP=zeros(array.size);
array.AF=zeros(array.size);
array.PAT=zeros(array.size);



% compute AF1
if array_params.flag.error_quant == 0
    [array.AF,array.AF_mag,array.AF_dB,array.AF_dBnorm]=compute_2D_AF(array_params.amp_wgts.mat,array_params.nelem.x,array_params.nelem.y,array_params.d.x,array_params.d.y,array_params.f,array_params.fo,array_params.error.rand.amp.mat,array_params.error.rand.phs.mat,sinspace.umat,sinspace.vmat,sinspace.uo,sinspace.vo);
% elseif array_params.flag.error_quant == 1

end


% compute EP
[array.EP,array.EP_mag,array.EP_dB,array.EP_dBnorm]=compute_2D_EP(theta_angle.mat,array_params.EF);

% compute PAT
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=compute_2D_PAT(array.EP,array.AF);


% compute Gain
% if array_params.flag.gain == 1


% % Plotting

if plotcommand.error == 1
    h=figure;clf
    set(gcf,'DefaultLineLineWidth',1.5)
    imagesc(array_params.error.rand.amp.mat_dB)
    shading interp
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Random Amplitude Error(dB)')
    xlabel('Elements in x'),ylabel('Elements in y')
    view(2)
    colorbar
    caxis([-2 2])
    set(gca,'FontSize',14,'FontWeight','bold')
    set(gcf,'color','white');

    h=figure;clf
    binvector=[-2:.1:2];
    set(gcf,'DefaultLineLineWidth',1.5)
    hist(array_params.error.rand.amp.mat_dB(:),binvector);
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Amplitude Error Distribution')
    xlabel('Amplitude Error Bins (dB)')
    axis tight
    set(gca,'XTick',[-2:0.5:2])
    set(gcf,'color','white');
end

if plotcommand.EP == 1
    plotEP=array.EP_dBnorm;
    plotEP(array.EP_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;

    %h=figure;clf
    axes(handles.axes6);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,array.EP_dBnorm)
    shading interp
    colorbar
    caxis([array_params.dBfloor.EP 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)

    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes8);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotEP)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end


if plotcommand.AF == 1
    plotAF=array.AF_dBnorm;
    plotAF(array.AF_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    %h=figure;clf
    axes(handles.axes6);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes8);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end

if plotcommand.PAT == 1
    plotPAT=array.PAT_dBnorm;
    plotPAT(array.PAT_dBnorm<=array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    %h=figure;clf
    axes(handles.axes6);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes8);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end

% --- Executes on button press in pushbutton27.
function pushbutton27_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton27 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit42,'string','');
set(handles.edit44,'string','');
set(handles.edit45,'string','');
set(handles.edit58,'string','');
try
    delete(allchild(handles.axes6));
end
try
    delete(allchild(handles.axes8));
end
% --- Executes on selection change in popupmenu16.
function popupmenu16_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu16 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu16 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu16


% --- Executes during object creation, after setting all properties.
function popupmenu16_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu16 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton30.
function pushbutton30_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel29,'Visible','off');
set(handles.uipanel26,'Visible','on');


function edit68_Callback(hObject, eventdata, handles)
% hObject    handle to edit68 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit68 as text
%        str2double(get(hObject,'String')) returns contents of edit68 as a double


% --- Executes during object creation, after setting all properties.
function edit68_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit68 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit69_Callback(hObject, eventdata, handles)
% hObject    handle to edit69 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit69 as text
%        str2double(get(hObject,'String')) returns contents of edit69 as a double


% --- Executes during object creation, after setting all properties.
function edit69_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit69 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit70_Callback(hObject, eventdata, handles)
% hObject    handle to edit70 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit70 as text
%        str2double(get(hObject,'String')) returns contents of edit70 as a double


% --- Executes during object creation, after setting all properties.
function edit70_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit70 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit71_Callback(hObject, eventdata, handles)
% hObject    handle to edit71 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit71 as text
%        str2double(get(hObject,'String')) returns contents of edit71 as a double


% --- Executes during object creation, after setting all properties.
function edit71_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit71 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit72_Callback(hObject, eventdata, handles)
% hObject    handle to edit72 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit72 as text
%        str2double(get(hObject,'String')) returns contents of edit72 as a double


% --- Executes during object creation, after setting all properties.
function edit72_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit72 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit73_Callback(hObject, eventdata, handles)
% hObject    handle to edit73 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit73 as text
%        str2double(get(hObject,'String')) returns contents of edit73 as a double


% --- Executes during object creation, after setting all properties.
function edit73_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit73 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton28.
function pushbutton28_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
n=str2num(get(handles.edit73,'string'));%天线个数
r=str2num(get(handles.edit72,'string'));%半径
thetai=2*pi/n;%阵元位置角度
amplitude =str2num(get(handles.edit71,'string')); % 激励幅度
phase = str2num(get(handles.edit70,'string')); % 激励相位
f=str2num(get(handles.edit69,'string'))*10^9;
c=3e8;
compcommand=get(handles.popupmenu16,'value');%电场计算公式选择
% if = 1 , ideal_field
% if = 2 , dipole_field

% 生成天线单元的位置
x=r*cos([1:n].*thetai);
y=r*sin([1:n].*thetai);

% 定义近场计算平面
z_plane =str2num(get(handles.edit68,'string')); % 计算平面z坐标（单位：波长）
x_range = linspace(-5, 5, 1000); % X方向计算网格
y_range = linspace(-5, 5, 1000); % Y方向计算网格
[X, Y] = meshgrid(x_range, y_range);

% 叠加所有天线单元的场
E_total=zeros(size(X));

if compcommand == 1
    for ii = 1:n
        x0=x(ii);
        y0=y(ii);
        E=amplitude*ideal_field(x0,y0,0,X,Y,z_plane)*exp(1i*phase);
        E_total=E_total+E;
    end
elseif compcommand == 2
    for ii = 1:n
        x0=x(ii);
        y0=y(ii);
        E=amplitude*dipole_field(x0,y0,0,X,Y,z_plane,f,c)*exp(1i*phase);
        E_total=E_total+E;
    end
end

% 计算电磁能量密度
W = 0.5 * abs(E_total).^2;
W_dB=10.*log(W);


% 可视化结果
%figure;
axes(handles.axes9);
imagesc(x_range,y_range, W);
colorbar;
title('Near-field Electromagnetic Energy Distribution');
xlabel('X (wavelengths)');
ylabel('Y (wavelengths)');
axis([-6 6 -6 6])
axis equal;


% --- Executes on button press in pushbutton29.
function pushbutton29_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit73,'string','');
set(handles.edit72,'string','');
set(handles.edit71,'string','');
set(handles.edit70,'string','');
set(handles.edit69,'string','');
set(handles.edit68,'string','');
try
    delete(allchild(handles.axes9));
end


% --- Executes on button press in pushbutton33.
function pushbutton33_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton33 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel31,'Visible','on');
set(handles.uipanel33,'Visible','on');
set(handles.uipanel29,'Visible','on');
set(handles.uipanel26,'Visible','on');
set(handles.uipanel17,'Visible','on');
set(handles.uipanel24,'Visible','on');
set(handles.uipanel16,'Visible','on');
set(handles.uipanel35,'Visible','off');

function edit74_Callback(hObject, eventdata, handles)
% hObject    handle to edit74 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit74 as text
%        str2double(get(hObject,'String')) returns contents of edit74 as a double


% --- Executes during object creation, after setting all properties.
function edit74_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit74 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit75_Callback(hObject, eventdata, handles)
% hObject    handle to edit75 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit75 as text
%        str2double(get(hObject,'String')) returns contents of edit75 as a double


% --- Executes during object creation, after setting all properties.
function edit75_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit75 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit76_Callback(hObject, eventdata, handles)
% hObject    handle to edit76 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit76 as text
%        str2double(get(hObject,'String')) returns contents of edit76 as a double


% --- Executes during object creation, after setting all properties.
function edit76_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit76 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit77_Callback(hObject, eventdata, handles)
% hObject    handle to edit77 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit77 as text
%        str2double(get(hObject,'String')) returns contents of edit77 as a double


% --- Executes during object creation, after setting all properties.
function edit77_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit77 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit78_Callback(hObject, eventdata, handles)
% hObject    handle to edit78 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit78 as text
%        str2double(get(hObject,'String')) returns contents of edit78 as a double


% --- Executes during object creation, after setting all properties.
function edit78_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit78 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu17.
function popupmenu17_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu17 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu17


% --- Executes during object creation, after setting all properties.
function popupmenu17_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu17 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu18.
function popupmenu18_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu18 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu18


% --- Executes during object creation, after setting all properties.
function popupmenu18_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu18 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu19.
function popupmenu19_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu19 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu19 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu19


% --- Executes during object creation, after setting all properties.
function popupmenu19_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu19 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu20.
function popupmenu20_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu20 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu20


% --- Executes during object creation, after setting all properties.
function popupmenu20_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu20 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu21.
function popupmenu21_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu21 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu21


% --- Executes during object creation, after setting all properties.
function popupmenu21_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu21 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton31.
function pushbutton31_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton31 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
array_params.f=str2num(get(handles.edit74,'string'));
array_params.fo=str2num(get(handles.edit74,'string'));%频率
% array_params.nelem.x=8;
% array_params.nelem.y=8;
% array_params.d.x=(1/(1+sind(90)))*(11.803/array_params.fo);
% array_params.d.y=(1/(1+sind(90)))*(11.803/array_params.fo);
array_params.nelem.w=str2num(get(handles.edit75,'string'));%弧线上阵元个数
array_params.nelem.x=str2num(get(handles.edit76,'string'));%轴线方向阵元个数
array_params.nelem.dw=180/array_params.nelem.w;%定值
array_params.radius=str2num(get(handles.edit77,'string'))*(11.803/array_params.fo);%半径
array_params.d.x=(1/(1+sind(90)))*(11.803/array_params.fo);%（可管）改(1/(1+sind(90)))

array_params.EF=str2num(get(handles.edit78,'string'));
array_params.flag.gain=get(handles.popupmenu17,'value')-1;% 0 = don't compute gain , 1 = compute gain
array_params.flag.wgt=0;% 0=uniform , 1=taylorweighting
array_params.flag.error_rand=0;% 0=ideal(no rand) , 1= random phase
array_params.flag.error_quant=0;% 0=ideal(no quant) , 1=quant
array_params.tilt.option=get(handles.popupmenu18,'value')-1;% 0=ideal position(no roll,pitch or yaw)
%1 = roll (rotation about z axis)
%2 = pitch (rotation about x axis)
%3 = yaw (rotation about y axis)
array_params.tilt.angle=30;
array_params.error.rand.amp.onesigma=0.5;%dB
array_params.error.rand.phs.onesigma=6;%degrees
array_params.bits=6;


% theta and Phi angle parameters
theta_angle.numpt=361;
phi_angle.numpt=361;

theta_angle.min=0;
theta_angle.max=90;
phi_angle.min=0;
phi_angle.max=360;
theta_angle.scan=0;
phi_angle.scan=90;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
plotcommand.coord=0;
plotcommand.error=0;
plotcommand.EP=get(handles.popupmenu19,'value')-1;%
plotcommand.AF=get(handles.popupmenu20,'value')-1;%
plotcommand.PAT=get(handles.popupmenu21,'value')-1;%
plotcommand.INTGAIN=0;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
array_params.dBfloor.EP=-20;
array_params.dBfloor.PAT=-50;

% % computations

if array_params.flag.wgt==0
    array_params.amp_wgts.mat=ones(array_params.nelem.w,array_params.nelem.x);
% else
%     array_params.amp_wgts.vec.x=
end

if array_params.flag.error_rand==0
    array_params.error.rand.amp.mat=ones(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat_dB=10*log(array_params.error.rand.amp.mat);
    array_params.error.rand.phs.mat=zeros(size(array_params.amp_wgts.mat));
elseif array_params.flag.error_rand==1
    array_params.error.rand.amp.mat_dB=array_params.error.rand.amp.onesigma*randn(size(array_params.amp_wgts.mat));
    array_params.error.rand.amp.mat=10.^(array_params.error.rand.amp.mat_dB/10);
    array_params.error.rand.phs.onesigma*randn(size(array_params.amp_wgts.mat));
end

% % meshgrid
theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpt);
phi_angle.vec=linspace(phi_angle.min,phi_angle.max,phi_angle.numpt);
[theta_angle.mat,phi_angle.mat]=meshgrid(theta_angle.vec,phi_angle.vec);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if array_params.tilt.option == 0
    array_params.tilt_mat=[1 0 0;0 1 0;0 0 1];
elseif array_params.tilt.option == 1
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [cosd(angle), -sind(angle), 0; 
                             sind(angle),  cosd(angle), 0; 
                             0,           0,           1]; % 绕 z 轴
elseif array_params.tilt.option == 2
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [1, 0, 0; 
                             0, cosd(angle), -sind(angle); 
                             0, sind(angle), cosd(angle)]; % 绕 x 轴
elseif array_params.tilt.option == 3
    angle = array_params.tilt.angle;
    array_params.tilt_mat = [cosd(angle), 0, sind(angle); 
                             0, 1, 0; 
                             -sind(angle), 0, cosd(angle)]; % 绕 y 轴
else
    error('Invalid tilt option.');
end


sinspace.umat=sind(theta_angle.mat).*cosd(phi_angle.mat);
sinspace.vmat=sind(theta_angle.mat).*sind(phi_angle.mat);
sinspace.wmat=sqrt(abs(1-(sinspace.umat.^2)-(sinspace.vmat.^2)));
sinspace.uo=sind(theta_angle.scan)*cosd(phi_angle.scan);
sinspace.vo=sind(theta_angle.scan)*sind(phi_angle.scan);
sinspace.wo=sqrt(1-(sinspace.uo.^2)-(sinspace.vo.^2));

sinspace.uvwmat=[sinspace.umat(:).';sinspace.vmat(:).';sinspace.wmat(:).'];
sinspace.uvwmatnew=array_params.tilt_mat*sinspace.uvwmat;
sinspace.umatnew=reshape(sinspace.uvwmatnew(1,:),size(sinspace.umat));
sinspace.vmatnew=reshape(sinspace.uvwmatnew(2,:),size(sinspace.vmat));
sinspace.wmatnew=reshape(sinspace.uvwmatnew(3,:),size(sinspace.wmat));

if plotcommand.coord == 0
    plotxy.x=sinspace.umatnew;
    plotxy.y=sinspace.vmatnew;
    plotxy.xtxt='u';
    plotxy.ytxt='v';
    plotxy.xtick.min=-1;
    plotxy.xtick.max=1;
    plotxy.ytick.min=-1;
    plotxy.ytick.max=1;
    plotxy.tick.delta=.25;
% elseif plotcommand.coord == 1
%     radacoord.thetaAZmat=atan2(sinspace.umat,sinspace.wmat)*180/pi;
%     radacoord.thetaELmat=asind(sinspace.vmat);
%     plotxy.x=radacoord.thetaAZmat;
%     plotxy.y=radacoord.thetaELmat;
%     ......
end

array.size=size(theta_angle.mat);
array.EP=zeros(array.size);
array.AF=zeros(array.size);
array.PAT=zeros(array.size);



% compute AF1
if array_params.flag.error_quant == 0
    [array.AF,array.AF_mag,array.AF_dB,array.AF_dBnorm]=compute_2D_conformal_AF(array_params.amp_wgts.mat,array_params.nelem.w,array_params.nelem.x,array_params.d.x,array_params.nelem.dw,array_params.radius,array_params.f,array_params.fo,array_params.error.rand.amp.mat,array_params.error.rand.phs.mat,sinspace.umat,sinspace.vmat,sinspace.wmat,sinspace.uo,sinspace.vo,sinspace.wo);
% elseif array_params.flag.error_quant == 1

end


% compute EP
[array.EP,array.EP_mag,array.EP_dB,array.EP_dBnorm]=compute_2D_conformal_EP(array_params.nelem.w,array_params.nelem.x,array_params.d.x,array_params.nelem.dw,array_params.radius,sinspace.umat,sinspace.vmat,sinspace.wmat,array_params.EF);

% compute PAT
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=compute_2D_conformal_PAT(array_params.amp_wgts.mat,array_params.nelem.w,array_params.nelem.x,array_params.d.x,array_params.nelem.dw,array_params.radius,array_params.f,array_params.fo,array_params.error.rand.amp.mat,array_params.error.rand.phs.mat,sinspace.umat,sinspace.vmat,sinspace.wmat,sinspace.uo,sinspace.vo,sinspace.wo,array_params.EF);


% % compute Gain
% % if array_params.flag.gain == 1
% 
% 
% % % Plotting
% 
% if plotcommand.error == 1
%     h=figure;clf
%     set(gcf,'DefaultLineLineWidth',1.5)
%     imagesc(array_params.error.rand.amp.mat_dB)
%     shading interp
%     set(gca,'FontSize',14,'FontWeight','bold')
%     title('Random Amplitude Error(dB)')
%     xlabel('Elements in x'),ylabel('Elements in y')
%     view(2)
%     colorbar
%     caxis([-2 2])
%     set(gca,'FontSize',14,'FontWeight','bold')
%     set(gcf,'color','white');
% 
%     h=figure;clf
%     binvector=[-2:.1:2];
%     set(gcf,'DefaultLineLineWidth',1.5)
%     hist(array_params.error.rand.amp.mat_dB(:),binvector);
%     set(gca,'FontSize',14,'FontWeight','bold')
%     title('Amplitude Error Distribution')
%     xlabel('Amplitude Error Bins (dB)')
%     axis tight
%     set(gca,'XTick',[-2:0.5:2])
%     set(gcf,'color','white');
% end
% 
if plotcommand.EP == 1
    plotEP=array.EP_dBnorm;
    plotEP(array.EP_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;

    %h=figure;clf
    axes(handles.axes10);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,array.EP_dBnorm)
    shading interp
    colorbar
    caxis([array_params.dBfloor.EP 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)

    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes12);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotEP)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Element Pattern')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end


if plotcommand.AF == 1
    plotAF=array.AF_dBnorm;
    plotAF(array.AF_dBnorm<array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    %h=figure;clf
    axes(handles.axes10);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    axis tight
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes12);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotAF)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('AF2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end

if plotcommand.PAT == 1
    plotPAT=array.PAT_dBnorm;
    plotPAT(array.PAT_dBnorm<=array_params.dBfloor.PAT)=array_params.dBfloor.PAT;
    %h=figure;clf
    axes(handles.axes10);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern1')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(2)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')

    %h=figure;clf
    axes(handles.axes12);
    set(gcf,'DefaultLineLineWidth',1.5)
    surf(plotxy.x,plotxy.y,plotPAT)
    shading interp    
    colorbar
    caxis([array_params.dBfloor.PAT 0])
    zlim([array_params.dBfloor.PAT 0])
    set(gca,'FontSize',14,'FontWeight','bold')
    title('Pattern2')
    xlabel(plotxy.xtxt),ylabel(plotxy.ytxt),zlabel('dB')
    view(3)
    set(gca,'XTick',[plotxy.xtick.min:plotxy.tick.delta:plotxy.xtick.max])
    set(gca,'YTick',[plotxy.ytick.min:plotxy.tick.delta:plotxy.ytick.max])
    set(gcf,'color','white')
end

% --- Executes on button press in pushbutton32.
function pushbutton32_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton32 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit74,'string','');
set(handles.edit75,'string','');
set(handles.edit76,'string','');
set(handles.edit77,'string','');
set(handles.edit78,'string','');
try
    delete(allchild(handles.axes10));
end
try
    delete(allchild(handles.axes12));
end


% --- Executes on button press in pushbutton36.
function pushbutton36_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton36 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel31,'Visible','on');
set(handles.uipanel33,'Visible','off');


function edit79_Callback(hObject, eventdata, handles)
% hObject    handle to edit79 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit79 as text
%        str2double(get(hObject,'String')) returns contents of edit79 as a double


% --- Executes during object creation, after setting all properties.
function edit79_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit79 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit80_Callback(hObject, eventdata, handles)
% hObject    handle to edit80 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit80 as text
%        str2double(get(hObject,'String')) returns contents of edit80 as a double


% --- Executes during object creation, after setting all properties.
function edit80_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit80 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit81_Callback(hObject, eventdata, handles)
% hObject    handle to edit81 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit81 as text
%        str2double(get(hObject,'String')) returns contents of edit81 as a double


% --- Executes during object creation, after setting all properties.
function edit81_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit81 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu22.
function popupmenu22_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu22 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu22


% --- Executes during object creation, after setting all properties.
function popupmenu22_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu22 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu23.
function popupmenu23_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu23 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu23


% --- Executes during object creation, after setting all properties.
function popupmenu23_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu23 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu24.
function popupmenu24_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu24 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu24


% --- Executes during object creation, after setting all properties.
function popupmenu24_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu24 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu25.
function popupmenu25_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu25 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu25


% --- Executes during object creation, after setting all properties.
function popupmenu25_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu25 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton34.
function pushbutton34_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton34 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
array_params.f=str2num(get(handles.edit79,'string'));
array_params.fo=str2num(get(handles.edit79,'string'));
array_params.nelem=str2num(get(handles.edit80,'string'));
%array_params.d=0.5*(11.803/array_params.fo);
array_params.EF=str2num(get(handles.edit81,'string'));
array_params.wgtflag=0;

theta_angle.numpts=721;
theta_angle.min=-90;
theta_angle.max=90;
theta_angle.scan=0;

% 阵元模型
array_params.degree_range=180;%deg
array_params.detla_w=array_params.degree_range/(array_params.nelem);
array_params.radius=str2num(get(handles.edit86,'string'))*(11.803/array_params.fo);% RRRR

% plot command
%plotcommand.EP=get(handles.popupmenu22,'value')-1;
%plotcommand.AF=get(handles.popupmenu23,'value')-1;
plotcommand.PAT=get(handles.popupmenu24,'value')-1;
%plotcommand.ALL=get(handles.popupmenu25,'value')-1;

% compute patterns

if array_params.wgtflag == 0
    array_params.amp_wgts=ones(array_params.nelem,1);
end

theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpts);

array.size=size(theta_angle.vec);
array.EP=zeros(size(array.size));
array.AF=zeros(size(array.size));
array.PAT=zeros(size(array.size));

% % compute patterns
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=conformal_PAT_1D(array_params.amp_wgts,array_params.nelem,array_params.detla_w,theta_angle.vec,array_params.radius,array_params.f,array_params.fo,theta_angle.scan);

% % plotting

if plotcommand.PAT == 1
    %figure,clf
    axes(handles.axes13);
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.PAT_dBnorm,'color',[0 0 1]),hold
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title(['Round ',num2str(array_params.nelem),' Element Array Pattern'])
    xlabel('\\theta(degree)'),ylabel('dB')
end


% --- Executes on button press in pushbutton35.
function pushbutton35_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton35 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit79,'string','');
set(handles.edit80,'string','');
set(handles.edit81,'string','');
try
    delete(allchild(handles.axes13));
end



function edit86_Callback(hObject, eventdata, handles)
% hObject    handle to edit86 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit86 as text
%        str2double(get(hObject,'String')) returns contents of edit86 as a double


% --- Executes during object creation, after setting all properties.
function edit86_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit86 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton39.
function pushbutton39_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton39 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel35,'Visible','on');
set(handles.uipanel33,'Visible','off');


function edit87_Callback(hObject, eventdata, handles)
% hObject    handle to edit87 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit87 as text
%        str2double(get(hObject,'String')) returns contents of edit87 as a double


% --- Executes during object creation, after setting all properties.
function edit87_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit87 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit88_Callback(hObject, eventdata, handles)
% hObject    handle to edit88 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit88 as text
%        str2double(get(hObject,'String')) returns contents of edit88 as a double


% --- Executes during object creation, after setting all properties.
function edit88_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit88 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit89_Callback(hObject, eventdata, handles)
% hObject    handle to edit89 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit89 as text
%        str2double(get(hObject,'String')) returns contents of edit89 as a double


% --- Executes during object creation, after setting all properties.
function edit89_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit89 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end



function edit90_Callback(hObject, eventdata, handles)
% hObject    handle to edit90 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: get(hObject,'String') returns contents of edit90 as text
%        str2double(get(hObject,'String')) returns contents of edit90 as a double


% --- Executes during object creation, after setting all properties.
function edit90_CreateFcn(hObject, eventdata, handles)
% hObject    handle to edit90 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: edit controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu26.
function popupmenu26_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu26 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu26


% --- Executes during object creation, after setting all properties.
function popupmenu26_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu26 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu28.
function popupmenu28_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu28 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu28


% --- Executes during object creation, after setting all properties.
function popupmenu28_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu28 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu29.
function popupmenu29_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu29 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu29


% --- Executes during object creation, after setting all properties.
function popupmenu29_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu29 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on selection change in popupmenu30.
function popupmenu30_Callback(hObject, eventdata, handles)
% hObject    handle to popupmenu30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Hints: contents = cellstr(get(hObject,'String')) returns popupmenu30 contents as cell array
%        contents{get(hObject,'Value')} returns selected item from popupmenu30


% --- Executes during object creation, after setting all properties.
function popupmenu30_CreateFcn(hObject, eventdata, handles)
% hObject    handle to popupmenu30 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called

% Hint: popupmenu controls usually have a white background on Windows.
%       See ISPC and COMPUTER.
if ispc && isequal(get(hObject,'BackgroundColor'), get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in pushbutton37.
function pushbutton37_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton37 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
array_params.f=str2num(get(handles.edit87,'string'));
array_params.fo=str2num(get(handles.edit87,'string'));
array_params.nelem=str2num(get(handles.edit88,'string'));
array_params.d=str2num(get(handles.edit90,'string'))*(11.803/array_params.fo);%半径
array_params.EF=str2num(get(handles.edit89,'string'));
array_params.wgtflag=0;

theta_angle.numpts=721;
theta_angle.min=-90;
theta_angle.max=90;
theta_angle.scan=0;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
plotcommand.EP=get(handles.popupmenu26,'value')-1;
plotcommand.AF=get(handles.popupmenu28,'value')-1;
plotcommand.PAT=get(handles.popupmenu29,'value')-1;
%plotcommand.ALL=get(handles.popupmenu30,'value')-1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% compute patterns

if array_params.wgtflag == 0
    array_params.amp_wgts=ones(array_params.nelem,1);
end

theta_angle.vec=linspace(theta_angle.min,theta_angle.max,theta_angle.numpts);
theta_angle.uvec=sind(theta_angle.vec);
theta_angle.uo=sind(theta_angle.scan);

array.size=size(theta_angle.vec);
array.EP=zeros(size(array.size));
array.AF=zeros(size(array.size));
array.PAT=zeros(size(array.size));

% % compute patterns

%compute AF
[array.AF,array.AF_mag,array.AF_dB,array.AF_dBnorm]=compute_1D_AF(array_params.amp_wgts,array_params.nelem,array_params.d,array_params.f,array_params.fo,theta_angle.uvec,theta_angle.uo);

%compute EP
[array.EP,array.EP_mag,array.EP_dB,array.EP_dBnorm]=compute_1D_EP(theta_angle.vec,array_params.EF);

%compute PAT
[array.PAT,array.PAT_mag,array.PAT_dB,array.PAT_dBnorm]=compute_1D_PAT(array.EP,array.AF);


% % plotting

if plotcommand.EP == 1
    %figure,clf
    axes(handles.axes14);
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.EP_dBnorm,'--','color',[0 0 0]),hold
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title('Element Pattern')
    xlabel('\\theta(degree)'),ylabel('dB')
end

if plotcommand.AF == 1
    %figure,clf
    axes(handles.axes14);
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.AF_dBnorm,'color',[0.7  0.7 0])
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title(['Linear ',num2str(array_params.nelem),' Element Array Factor'])
    xlabel('\\theta(degree)'),ylabel('dB')
end

if plotcommand.PAT == 1
    %figure,clf
    axes(handles.axes14);
    set(gcf,'DefaultLineLinewidth',2.5)
    plot(theta_angle.vec,array.PAT_dBnorm+array.EP_dBnorm,'color',[0 0 1]),hold
    grid
    axis([-90 90 -50 0])
    set(gca,'FontSize',16,'Fontweight','bold')
    title(['Linear ',num2str(array_params.nelem),' Element Array Pattern'])
    xlabel('\\theta(degree)'),ylabel('dB')
end


% --- Executes on button press in pushbutton38.
function pushbutton38_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton38 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit87,'string','');
set(handles.edit88,'string','');
set(handles.edit90,'string','');
set(handles.edit89,'string','');
try
    delete(allchild(handles.axes14));
end


% --- Executes on button press in pushbutton41.
function pushbutton41_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton41 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.uipanel35,'Visible','on');
set(handles.uipanel33,'Visible','on');
set(handles.uipanel16,'Visible','on');
set(handles.uipanel29,'Visible','on');
set(handles.uipanel26,'Visible','on');
set(handles.uipanel17,'Visible','on');
set(handles.uipanel24,'Visible','on');
set(handles.uipanel31,'Visible','on');
set(handles.uipanel2,'Visible','on');


% --- Executes on button press in pushbutton42.
function pushbutton42_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton42 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
set(handles.edit30,'string','');
set(handles.edit31,'string','');
set(handles.edit32,'string','');
set(handles.edit33,'string','');
set(handles.edit36,'string','');

try
    delete(allchild(handles.axes16));
end


% --- Executes during object creation, after setting all properties.
function uipanel2_CreateFcn(hObject, eventdata, handles)
handles.output = hObject;
background = axes('units','normalized','pos',[0 0 1 1]);
uistack(background,'bottom');
bag = imread('01.jpg');
image(bag)
set(background,'handlevisibility','off','visible','off');

% hObject    handle to uipanel2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    empty - handles not created until after all CreateFcns called


% --- Executes when uipanel2 is resized.
function uipanel2_SizeChangedFcn(hObject, eventdata, handles)
% hObject    handle to uipanel2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
