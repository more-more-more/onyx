--!nocheck
--!nolint

--[[
    Onyx
    GNU GPL v3, see LICENSE and NOTICE.md.

    @build       "Release"
    @version     "v0.0.0"
    @generated   "December 28, 2026 at 01:26 AM CST"

     Bundled with darklua. This file is generated, do not
     edit it by hand. Change the sources and rebuild.
--]]

_P = {
    genDate = "December 28, 2026 at 01:26 AM CST",
    cfg = "Release",
    vers = "v0.0.0"
}

local a a={cache={},load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}
end return a.cache[b].c end}do function a.a()local b=game:GetService'Players'
local c=game:GetService'CoreGui'local d=game:GetService'TweenService'local e={
Dim=Color3.new(0,0,0),Card=Color3.fromRGB(12,12,14),Outline=Color3.fromRGB(46,46
,50),Text=Color3.fromRGB(236,237,240),Inactive=Color3.fromRGB(150,152,158),
Element=Color3.fromRGB(24,24,27),Hovered=Color3.fromRGB(48,48,54),Danger=Color3.
fromRGB(214,92,84),Accent=Color3.fromRGB(196,198,206)}local f=
'rbxassetid://12187365364'local g=TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.
EasingDirection.Out)local h={}function h.WaitForCharacter()local i=b.LocalPlayer
while true do local j=i.Character local k=j and j:FindFirstChild
'HumanoidRootPart'if k and j:IsDescendantOf(workspace)then return j end if j
then j:WaitForChild('HumanoidRootPart',5)task.wait(0.1)else i.CharacterAdded:
Wait()end end end local i=function(i,j,k)local l=Instance.new(i)for m,n in j do
l[m]=n end l.Parent=k return l end local j=function(j,k)i('UICorner',{
CornerRadius=UDim.new(0,k)},j)end local k=function(k,l)i('UIStroke',{Color=l,
ApplyStrokeMode=Enum.ApplyStrokeMode.Border},k)end local l=function(l)return
Font.new(f,l)end function h.Ask(m)local n=c if typeof(gethui)=='function'then
pcall(function()n=gethui()end)end local o=i('ScreenGui',{Name='OnyxWarning',
IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=10000,ZIndexBehavior=Enum.
ZIndexBehavior.Sibling},n)local p=i('TextButton',{Text='',AutoButtonColor=false,
Modal=true,BackgroundColor3=e.Dim,BackgroundTransparency=1,Size=UDim2.fromScale(
1,1)},o)local q=i('CanvasGroup',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2
.new(0.5,0,0.5,12),Size=UDim2.fromOffset(380,0),AutomaticSize=Enum.AutomaticSize
.Y,BackgroundColor3=e.Card,GroupTransparency=1},o)j(q,6)k(q,e.Outline)i(
'UIPadding',{PaddingTop=UDim.new(0,18),PaddingBottom=UDim.new(0,16),PaddingLeft=
UDim.new(0,18),PaddingRight=UDim.new(0,18)},q)i('UIListLayout',{Padding=UDim.
new(0,10),SortOrder=Enum.SortOrder.LayoutOrder},q)i('TextLabel',{LayoutOrder=1,
Text=m.Title or'Warning',FontFace=l(Enum.FontWeight.Bold),TextSize=17,TextColor3
=m.Accent or e.Danger,TextXAlignment=Enum.TextXAlignment.Left,
BackgroundTransparency=1,Size=UDim2.new(1,0,0,20)},q)i('TextLabel',{LayoutOrder=
2,Text=m.Text or'',FontFace=l(Enum.FontWeight.Medium),TextSize=14,TextColor3=e.
Text,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=
Enum.TextYAlignment.Top,BackgroundTransparency=1,Size=UDim2.new(1,0,0,0),
AutomaticSize=Enum.AutomaticSize.Y},q)if m.Code then local r=i('TextBox',{
LayoutOrder=3,Text=m.Code,Font=Enum.Font.RobotoMono,TextSize=12,TextColor3=e.
Text,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=
Enum.TextYAlignment.Top,TextEditable=false,ClearTextOnFocus=false,MultiLine=true
,BackgroundColor3=e.Element,Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.
AutomaticSize.Y},q)j(r,4)k(r,e.Outline)i('UIPadding',{PaddingTop=UDim.new(0,7),
PaddingBottom=UDim.new(0,7),PaddingLeft=UDim.new(0,8),PaddingRight=UDim.new(0,8)
},r)end local r=false if m.Remember then local s=i('TextButton',{LayoutOrder=4,
Text='',AutoButtonColor=false,BackgroundTransparency=1,Size=UDim2.new(1,0,0,18)}
,q)local t=i('Frame',{Position=UDim2.fromOffset(1,2),Size=UDim2.fromOffset(14,14
),BackgroundColor3=e.Element},s)j(t,3)k(t,e.Outline)local u=i('Frame',{Position=
UDim2.fromOffset(3,3),Size=UDim2.fromOffset(8,8),BackgroundColor3=m.Accent or e.
Danger,BackgroundTransparency=1},t)j(u,2)i('TextLabel',{Text=
'Remember my answer',FontFace=l(Enum.FontWeight.Medium),TextSize=13,TextColor3=e
.Inactive,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1,
Position=UDim2.fromOffset(23,0),Size=UDim2.new(1,-23,1,0)},s)s.MouseButton1Click
:Connect(function()r=not r d:Create(u,g,{BackgroundTransparency=if r then 0 else
1}):Play()end)end local s=i('Frame',{LayoutOrder=5,BackgroundTransparency=1,Size
=UDim2.new(1,0,0,32)},q)i('UIListLayout',{FillDirection=Enum.FillDirection.
Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,Padding=UDim.new(0
,8),SortOrder=Enum.SortOrder.LayoutOrder},s)local t=function(t,u,v,w)local x=i(
'TextButton',{LayoutOrder=u,Text=t,FontFace=l(Enum.FontWeight.SemiBold),TextSize
=14,TextColor3=e.Text,AutoButtonColor=false,BackgroundColor3=v,Size=UDim2.
fromOffset(110,32)},s)j(x,4)k(x,w)return x end local u=t(m.Cancel or'Cancel',1,e
.Element,e.Outline)local v=t(m.Confirm or'Continue',2,m.Accent or e.Danger,m.
Accent or e.Danger)for w,x in{u,v}do local y=x.BackgroundColor3 x.MouseEnter:
Connect(function()d:Create(x,g,{BackgroundColor3=y:Lerp(e.Hovered,0.35)}):Play()
end)x.MouseLeave:Connect(function()d:Create(x,g,{BackgroundColor3=y}):Play()end)
end d:Create(p,g,{BackgroundTransparency=0.45}):Play()d:Create(q,TweenInfo.new(
0.2,Enum.EasingStyle.Quad),{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5
)}):Play()local w local x=m.Delay or 0 local y=v.Text task.spawn(function()for z
=x,1,-1 do if w~=nil then return end v.Text=`{y} ({z})`v.BackgroundTransparency=
0.5 task.wait(1)end v.Text=y v.BackgroundTransparency=0 x=0 end)local z=Instance
.new'BindableEvent'v.MouseButton1Click:Connect(function()if x>0 or w~=nil then
return end w=true z:Fire()end)u.MouseButton1Click:Connect(function()if w~=nil
then return end w=false z:Fire()end)if w==nil then z.Event:Wait()end z:Destroy()
d:Create(p,g,{BackgroundTransparency=1}):Play()local A=d:Create(q,g,{
GroupTransparency=1})A:Play()A.Completed:Wait()o:Destroy()return w,r end return
h end function a.b()local b=function(b)local c,d=pcall(b)return c and d==true
end local c={}c.Hooks=b(function()local d=function()return 1 end local e=
hookfunction(d,function()return 2 end)local f,g=pcall(d)if typeof(
restorefunction)=='function'then restorefunction(d)else hookfunction(d,e)end
return g==2 and type(e)=='function'end)c.Upvalues=b(function()local d={1}local e
=function()return d[1]end if debug.getupvalue(e,1)~=d or debug.getupvalues(e)[1]
~=d or type(debug.getinfo(e))~='table'then return false end debug.setupvalue(e,1
,{2})local f,g=pcall(e)return g==2 end)c.Readonly=b(function()local d=table.
freeze{}setreadonly(d,false)d[1]=true return d[1]==true end)c.Modules=b(function
()return type(getloadedmodules)=='function'end)c.Immediate=b(function()return
type(DrawingImmediate.GetPaint)=='function'end)c.Drawing=b(function()Drawing.new
'Line':Remove()return true end)c.Draws=c.Immediate or c.Drawing c.Files=b(
function()return type(writefile)=='function'and type(readfile)=='function'and
type(isfile)=='function'and type(isfolder)=='function'and type(makefolder)==
'function'end)c.Assets=c.Files and b(function()return type(getcustomasset)==
'function'end)function c.GetUpvalues(d)return if c.Upvalues then debug.
getupvalues(d)else{}end return c end function a.c()local b=game:GetService
'Players'local c=game:GetService'UserInputService'local d=game:GetService
'RunService'local e=game:GetService'HttpService'local f=
'rbxassetid://12187365364'local g,h=Vector2.new,UDim2.new local i=UDim2.
fromOffset local j=Color3.fromRGB local k,l=math.floor,math.round local m=99
local n={Pad=10,Gap=6,SectionGap=10,Radius=4,SmallRadius=2,CardRadius=7,
PillRadius=6,PopupRadius=7,FloatRadius=6,WindowRadius=10,WindowW=780,WindowH=620
,MinWindowW=640,MinWindowH=380,SidebarW=171,ContentX=172,ColumnW=289,TabW=151,
TabH=26,TabPitch=27,CategoryToTab=22,TabToCategory=28,FirstCategory=72,SearchH=
28,TopH=50,SearchW=170,Row=16,HeaderH=24,HeaderDescH=40,DividerH=9,SliderH=33,
DropdownH=47,InputH=26,ButtonH=28,ListRowH=24,ToggleW=28,ToggleH=16,ToggleKnob=
10,Knob=12,PickerKnob=8,TrackH=6,TrackY=25,TrackInset=5,ChipH=16,ValueChipH=17,
Swatch=14,ChipGap=2}local o={Onyx={Background=j(10,10,12),Tab=j(16,16,19),
Outline=j(38,38,44),Inline=j(23,23,27),Text=j(244,244,247),InactiveText=j(134,
135,145),Accent=j(228,230,238),Element=j(34,34,40),Gradient=j(214,214,222),
Shadow=j(0,0,0),HoveredElement=j(50,50,58)},['Rust Belt']={Background=j(27,25,23
),Tab=j(34,31,28),Outline=j(68,58,48),Inline=j(43,38,33),Text=j(234,226,212),
InactiveText=j(138,126,110),Accent=j(214,108,48),Element=j(48,42,36),Gradient=j(
196,172,140),Shadow=j(0,0,0),HoveredElement=j(66,57,47)},Quarantine={Background=
j(18,22,18),Tab=j(24,29,23),Outline=j(52,64,46),Inline=j(31,38,29),Text=j(222,
234,208),InactiveText=j(112,130,100),Accent=j(186,214,56),Element=j(36,45,33),
Gradient=j(160,188,130),Shadow=j(0,0,0),HoveredElement=j(50,62,44)},[
'Dead of Night']={Background=j(13,15,20),Tab=j(18,21,28),Outline=j(40,46,62),
Inline=j(25,29,39),Text=j(220,226,240),InactiveText=j(104,114,138),Accent=j(196,
58,66),Element=j(30,35,47),Gradient=j(128,140,176),Shadow=j(0,0,0),
HoveredElement=j(44,51,68)},Blossom={Background=j(42,44,52),Tab=j(48,50,58),
Outline=j(65,68,80),Inline=j(56,58,68),Text=j(232,234,245),InactiveText=j(126,
130,148),Accent=j(113,159,226),Element=j(54,57,68),Gradient=j(172,187,209),
Shadow=j(0,0,0),HoveredElement=j(72,77,90)},Afterglow={Background=j(34,28,25),
Tab=j(30,23,20),Outline=j(60,46,38),Inline=j(42,33,29),Text=j(240,232,226),
InactiveText=j(140,122,110),Accent=j(255,145,60),Element=j(49,34,27),Gradient=j(
172,167,163),Shadow=j(0,0,0),HoveredElement=j(70,51,42)},Frostbite={Background=
j(22,30,38),Tab=j(16,25,32),Outline=j(42,58,72),Inline=j(27,38,47),Text=j(228,
240,248),InactiveText=j(114,136,152),Accent=j(86,219,255),Element=j(28,39,52),
Gradient=j(164,172,178),Shadow=j(0,0,0),HoveredElement=j(44,60,74)},Volt={
Background=j(24,24,20),Tab=j(18,18,14),Outline=j(54,54,40),Inline=j(32,32,26),
Text=j(242,242,226),InactiveText=j(134,134,112),Accent=j(255,250,76),Element=j(
32,32,26),Gradient=j(170,170,158),Shadow=j(0,0,0),HoveredElement=j(58,58,44)},
Obsidian={Background=j(16,16,18),Tab=j(12,11,14),Outline=j(44,42,52),Inline=j(24
,24,29),Text=j(234,232,244),InactiveText=j(118,114,134),Accent=j(159,109,255),
Element=j(24,23,31),Gradient=j(166,164,175),Shadow=j(0,0,0),HoveredElement=j(236
,240,248)},['Sakura Drift']={Background=j(38,28,34),Tab=j(32,23,29),Outline=j(70
,50,62),Inline=j(48,35,43),Text=j(248,234,242),InactiveText=j(150,122,138),
Accent=j(255,155,205),Element=j(44,46,48),Gradient=j(176,166,172),Shadow=j(0,0,0
),HoveredElement=j(77,53,67)},['Neon Mirage']={Background=j(22,16,34),Tab=j(17,
12,28),Outline=j(54,40,82),Inline=j(32,23,48),Text=j(238,232,252),InactiveText=
j(128,114,160),Accent=j(255,86,255),Element=j(30,21,46),Gradient=j(144,163,182),
Shadow=j(0,0,0),HoveredElement=j(56,39,84)},['Copper Dust']={Background=j(39,30,
25),Tab=j(34,25,20),Outline=j(72,54,42),Inline=j(49,36,28),Text=j(244,232,220),
InactiveText=j(148,124,104),Accent=j(243,152,86),Element=j(51,34,22),Gradient=j(
173,164,155),Shadow=j(0,0,0),HoveredElement=j(77,56,42)},Abyss={Background=j(12,
20,28),Tab=j(8,15,22),Outline=j(30,48,62),Inline=j(18,30,40),Text=j(222,236,246)
,InactiveText=j(100,128,148),Accent=j(52,176,238),Element=j(16,28,38),Gradient=
j(158,169,176),Shadow=j(0,0,0),HoveredElement=j(32,51,67)},Porcelain={Background
=j(250,248,244),Tab=j(236,234,230),Outline=j(214,212,208),Inline=j(255,255,255),
Text=j(44,46,54),InactiveText=j(140,142,150),Accent=j(133,176,255),Element=j(255
,255,255),Gradient=j(214,218,226),Shadow=j(120,120,120),HoveredElement=j(255,255
,255)},Graphite={Background=j(32,30,30),Tab=j(40,40,40),Outline=j(58,60,62),
Inline=j(42,45,46),Text=j(236,236,250),InactiveText=j(128,128,134),Accent=j(105,
159,237),Element=j(44,46,46),Gradient=j(190,190,190),Shadow=j(0,0,0),
HoveredElement=j(67,70,72)},Evergreen={Background=j(22,32,27),Tab=j(17,26,21),
Outline=j(44,64,53),Inline=j(29,42,35),Text=j(228,242,234),InactiveText=j(112,
138,124),Accent=j(92,214,142),Element=j(28,41,34),Gradient=j(162,174,167),Shadow
=j(0,0,0),HoveredElement=j(46,68,56)},Crimson={Background=j(30,20,22),Tab=j(24,
15,17),Outline=j(64,40,44),Inline=j(40,27,30),Text=j(246,232,234),InactiveText=
j(146,116,122),Accent=j(240,74,92),Element=j(40,26,29),Gradient=j(174,162,164),
Shadow=j(0,0,0),HoveredElement=j(70,44,49)},['Lavender Haze']={Background=j(36,
33,48),Tab=j(30,27,41),Outline=j(64,58,84),Inline=j(45,41,60),Text=j(240,236,252
),InactiveText=j(138,130,164),Accent=j(180,152,255),Element=j(44,40,59),Gradient
=j(170,166,182),Shadow=j(0,0,0),HoveredElement=j(68,61,90)},Lagoon={Background=
j(18,32,34),Tab=j(13,26,28),Outline=j(36,64,66),Inline=j(24,42,44),Text=j(224,
244,242),InactiveText=j(104,140,140),Accent=j(46,214,190),Element=j(23,41,43),
Gradient=j(160,174,172),Shadow=j(0,0,0),HoveredElement=j(38,68,70)},Twilight={
Background=j(24,26,44),Tab=j(19,20,36),Outline=j(48,52,86),Inline=j(32,34,58),
Text=j(232,234,252),InactiveText=j(120,124,166),Accent=j(122,140,255),Element=j(
31,33,56),Gradient=j(164,166,184),Shadow=j(0,0,0),HoveredElement=j(50,54,92)},
Honey={Background=j(28,24,18),Tab=j(22,19,13),Outline=j(60,51,36),Inline=j(37,32
,24),Text=j(246,240,226),InactiveText=j(146,134,110),Accent=j(240,182,64),
Element=j(36,31,23),Gradient=j(176,170,158),Shadow=j(0,0,0),HoveredElement=j(64,
54,38)},Matcha={Background=j(32,34,26),Tab=j(26,28,20),Outline=j(60,64,46),
Inline=j(41,44,33),Text=j(238,242,226),InactiveText=j(134,140,112),Accent=j(172,
212,98),Element=j(40,43,32),Gradient=j(170,174,160),Shadow=j(0,0,0),
HoveredElement=j(64,68,49)},Slate={Background=j(28,29,31),Tab=j(22,23,25),
Outline=j(52,54,58),Inline=j(36,37,40),Text=j(236,237,240),InactiveText=j(128,
130,136),Accent=j(132,142,160),Element=j(35,36,39),Gradient=j(180,180,184),
Shadow=j(0,0,0),HoveredElement=j(58,60,64)},Glacier={Background=j(240,244,248),
Tab=j(226,232,239),Outline=j(204,212,222),Inline=j(250,252,255),Text=j(34,42,54)
,InactiveText=j(128,138,152),Accent=j(62,138,232),Element=j(250,252,255),
Gradient=j(208,216,228),Shadow=j(110,120,135),HoveredElement=j(255,255,255)},
Sandstone={Background=j(246,240,230),Tab=j(234,226,213),Outline=j(214,203,186),
Inline=j(252,248,241),Text=j(58,46,36),InactiveText=j(148,132,116),Accent=j(212,
120,62),Element=j(252,248,241),Gradient=j(222,212,198),Shadow=j(130,115,100),
HoveredElement=j(255,252,246)}}local p={'Onyx','Rust Belt','Quarantine',
'Dead of Night','Blossom','Afterglow','Frostbite','Volt','Obsidian',
'Sakura Drift','Neon Mirage','Copper Dust','Abyss','Porcelain','Graphite',
'Evergreen','Crimson','Lavender Haze','Lagoon','Twilight','Honey','Matcha',
'Slate','Glacier','Sandstone'}local q={{'Background','Background'},{'Tab','Tab'}
,{'Outline','Outline'},{'Inline','Inline'},{'Text','Text'},{'Inactive Text',
'InactiveText'},{'Accent','Accent'},{'Element','Element'},{'Gradient','Gradient'
},{'Shadow','Shadow'},{'Hovered Element','HoveredElement'}}local r={'Normal',
'Lower Case','Upper Case','Bold Case'}local s={Inter=f,['Builder Sans']=
'rbxasset://fonts/families/BuilderSans.json',Roboto=
'rbxasset://fonts/families/Roboto.json',Montserrat=
'rbxasset://fonts/families/Montserrat.json',['Source Sans Pro']=
'rbxasset://fonts/families/SourceSansPro.json',Ubuntu=
'rbxasset://fonts/families/Ubuntu.json',Nunito=
'rbxasset://fonts/families/Nunito.json',Arimo=
'rbxasset://fonts/families/Arimo.json'}local t={'Inter','Builder Sans','Roboto',
'Montserrat','Source Sans Pro','Ubuntu','Nunito','Arimo'}local u={'Regular',
'Medium','SemiBold','Bold'}local v=table.clone(o.Blossom)local w='Normal'local x
=f local y=Enum.FontWeight.SemiBold local z={Fast={W=42,Z=1},Knob={W=44,Z=0.86},
Follow={W=34,Z=1},Smooth={W=26,Z=1},Soft={W=19,Z=1},Settle={W=24,Z=0.8}}local A,
B,C={},{},{}local D={number=0.0015,Color3=0.003,UDim2=0.4,Vector2=0.4}local E=
function(E)local F=typeof(E)if F=='number'then return{E}end if F=='Color3'then
return{E.R,E.G,E.B}end if F=='UDim2'then return{E.X.Scale,E.X.Offset,E.Y.Scale,E
.Y.Offset}end if F=='Vector2'then return{E.X,E.Y}end error('cannot animate '..F)
end local F=function(F,G)if F=='number'then return G[1]end if F=='Color3'then
return Color3.new(math.clamp(G[1],0,1),math.clamp(G[2],0,1),math.clamp(G[3],0,1)
)end if F=='UDim2'then return h(G[1],l(G[2]),G[3],l(G[4]))end return g(l(G[1]),
l(G[2]))end local G=function(G)G.Dead=true local H=B[G.Target]if H and H[G.Prop]
==G then H[G.Prop]=nil if next(H)==nil then B[G.Target]=nil end end end local H=
function(H,I,J,K,L)local M=B[H]local N=M and M[I]if not N then local O=H[I]if O
==J and not L then return end if not M then M={}B[H]=M end local P=E(O)local Q={
}for R=1,#P do Q[R]=0 end N={Target=H,Prop=I,Kind=typeof(J),X=P,V=Q}M[I]=N table
.insert(A,N)end N.G,N.Goal=E(J),J N.P=z[K or'Smooth']N.Done=L and L.Done or nil
N.Step=L and L.Step or nil end local I=function(I,J,K)local L=B[I]local M=L and
L[J]if M then G(M)end I[J]=K end local J=function(J,K,L,M,N)if M then H(J,K,L,N)
else I(J,K,L)end end local K=function(K,L)local M=K.C if M and K.Dt==L then
return M end if not M then M={}K.C=M end K.Dt=L local N,O=K.W,K.Z if O>=1 then
local P=math.exp(-N*L)M[1],M[2],M[3],M[4]=P*(1+N*L),P*L,-P*N*N*L,P*(1-N*L)else
local P=N*math.sqrt(1-O*O)local Q,R,S=math.exp(-O*N*L),math.cos(P*L),math.sin(P*
L)M[1],M[2],M[3],M[4]=Q*(R+O*N*S/P),Q*S/P,-Q*N*N*S/P,Q*(R-O*N*S/P)end return M
end local L=function(L)L=math.min(L,5E-2)local M=1 while M<=#A do local N=A[M]if
N.Dead then A[M]=A[#A]A[#A]=nil else local O=K(N.P,L)local P,Q,R=N.X,N.V,N.G
local S,T=D[N.Kind],true local U=S*N.P.W for V=1,#P do local W=P[V]-R[V]local X=
O[3]*W+O[4]*Q[V]local Y=O[1]*W+O[2]*Q[V]P[V],Q[V]=R[V]+Y,X local Z=(N.Kind==
'UDim2'and V%2==1)and 0.0005 or S if math.abs(Y)>Z or math.abs(X)>U then T=false
end end if T then N.Target[N.Prop]=N.Goal if N.Step then N.Step(N.Goal)end local
V=N.Done G(N)A[M]=A[#A]A[#A]=nil if V then task.spawn(V)end else local V=F(N.
Kind,P)if V~=N.Last then N.Last=V N.Target[N.Prop]=V if N.Step then N.Step(V)end
end M+=1 end end end end local M local N local O,P=0,0 local Q={Idle={0,0,0},
Held={0,0,0},Drag={0,0,0}}local R=0 local S=true local T=false local U={}local V
=function()if M then return end M=d.RenderStepped:Connect(function(V)local W=os.
clock()L(V)table.clear(U)for X in C do table.insert(U,X)end for X,Y in U do if C
[Y]then Y(V)end end N()local X=os.clock()-W O+=X P+=1 if T then local Y=Q.Idle
if R>0 then Y=Q.Drag elseif select(2,pcall(c.IsMouseButtonPressed,c,Enum.
UserInputType.MouseButton1))==true then Y=Q.Held end Y[1]+=V Y[2]+=X Y[3]+=1 end
end)end local W,X,Y,Z,_,aa={},{},{},{},{},{}local ab=function(ab)if type(ab)==
'function'then return ab()end return v[ab]end local ac=function(ac)local ad=W[ac
]if ad then for ae,af in ad do if type(af)=='string'then local ag=X[af]if ag
then ag[ac]=nil end end end end local ae=B[ac]if ae then for af,ag in ae do ag.
Dead=true end end W[ac],Y[ac],Z[ac],B[ac],_[ac],aa[ac]=nil,nil,nil,nil,nil,nil
end local ad=function(ad)if aa[ad]then return end aa[ad]=true ad.Destroying:
Once(function()ac(ad)end)end local ae=function(ae,af,ag)local ah=W[ae]if not ah
then ah={}W[ae]=ah ad(ae)end ah[af]=ag if type(ag)=='string'then local ai=X[ag]
if not ai then ai={}X[ag]=ai end ai[ae]=af else Y[ae]=true end ae[af]=ab(ag)end
local af=function(af,ag)local ah=W[af]if not ah then return end local ai=B[af]
for aj,ak in ah do local al=ab(ak)if not(ai and ai[aj])and af[aj]==al then
continue end if ag==false or typeof(al)=='ColorSequence'then I(af,aj,al)else H(
af,aj,al,ag or'Fast')end end end local ag=function(ag)if w=='Lower Case'then
return string.lower(ag)end if w=='Upper Case'or w=='Bold Case'then return string
.upper(ag)end return ag end local ah=function(ah)if w=='Bold Case'then ah=Enum.
FontWeight.Bold end return Font.new(x,ah or y,Enum.FontStyle.Normal)end local ai
=function(ai,aj,ak)ak=ak or'Text'local al=Z[ai]if not al then al={}Z[ai]=al end
if al[ak]==aj then return end al[ak]=aj ai[ak]=ag(aj)end local aj=function()for
aj,ak in Z do for al,am in ak do if al=='Text'or al=='PlaceholderText'then aj[al
]=ag(am)end end aj.FontFace=ah(ak.Weight)end end local ak={TextLabel=true,
TextButton=true,TextBox=true}local al=function(al,am,an)local ao=Instance.new(al
)if ao:IsA'GuiObject'then ao.BorderSizePixel=0 ao.BackgroundTransparency=1 end
if al=='ScrollingFrame'then ao.ScrollBarThickness=0 ao.
ScrollBarImageTransparency=1 end if al=='TextButton'then ao.AutoButtonColor=
false ao.Text=''end if ak[al]then if al~='TextButton'then Z[ao]={}ad(ao)end ao.
FontFace=ah(nil)ao.TextSize=13 ao.TextXAlignment=Enum.TextXAlignment.Left ao.
TextYAlignment=Enum.TextYAlignment.Top end local ap,aq,ar,as if am then for at,
au in am do if at=='Bg'then ap=au elseif at=='Fg'then aq=au elseif at=='Radius'
then ar=au elseif at=='Border'then as=au elseif at=='Weight'then Z[ao].Weight=au
ao.FontFace=ah(au)elseif(at=='Text'and al~='TextBox'or at=='PlaceholderText')and
ak[al]then ai(ao,au,at)else ao[at]=au end end end if ap then if not(am and am.
BackgroundTransparency)then ao.BackgroundTransparency=0 end ae(ao,
'BackgroundColor3',ap)end if aq then ae(ao,'TextColor3',aq)end if ar then local
at=Instance.new'UICorner'at.CornerRadius=ar>=m and UDim.new(0.5,0)or UDim.new(0,
ar)at.Parent=ao end if as then local at=Instance.new'UIStroke'at.ApplyStrokeMode
=Enum.ApplyStrokeMode.Border at.Thickness=1 ae(at,'Color',as)at.Parent=ao end if
an then ao.Parent=an end return ao end local am=function(am,an)local ao=l(an*0.7
)return math.ceil((am-ao)/2-l(an*0.16))end local an=function(an,ao)local ap,aq=
ao.TextSize or 12,ao.RowH or n.Row local ar=ao.X or 0 return al('TextLabel',{Fg=
ao.Fg or'Text',Text=ao.Text or'',TextSize=ap,Weight=ao.Weight,TextTruncate=ao.
Truncate,TextTransparency=ao.TextTransparency,ZIndex=ao.ZIndex,Position=i(ar,(ao
.Y or 0)+am(aq,ap)),Size=ao.W and i(ao.W,aq)or h(1,-ar-(ao.Right or 0),0,aq)},an
)end local ao=function(ao,ap,aq)aq.Truncate=Enum.TextTruncate.AtEnd local ar=an(
ao,aq)local as,at=ar.Position.Y.Offset,aq.RowH or n.Row local au=function()ar.
Size=i(ap-12,at)ar.Position=i(k((ap-math.min(math.ceil(ar.TextBounds.X),ap-12))/
2),as)end ar:GetPropertyChangedSignal'TextBounds':Connect(au)au()return ar,
function(av)ap=av au()end end local ap local aq=function(aq)return ap==aq or aq:
IsFocused()end local ar=function(ar)local as={}for at,au in utf8.codes(ar)do
table.insert(as,utf8.char(au))end return as end local as=120 local at=function(
at,au)local av,aw=au.TextSize or 13,au.RowH local ax=am(aw,av)local ay=al(
'Frame',{Name='Field',Position=au.Position,Size=au.Size,ClipsDescendants=true},
at)local az=al('Frame',{Size=h(1,0,1,0)},ay)local aA=al('Frame',{Bg='Accent',
BackgroundTransparency=1,Position=i(0,ax-2),Size=i(0,av+4),Radius=n.SmallRadius}
,az)local aB=an(az,{Fg='InactiveText',Text=au.Placeholder or'',TextSize=av,RowH=
aw})local aC=al('Frame',{Name='Caret',Bg='Text',BackgroundTransparency=1,
Position=i(0,ax-1),Size=i(1,av+3),ZIndex=2},az)local aD=al('TextBox',{Fg='Text',
Text=au.Default or'',TextSize=av,TextTransparency=1,ClearTextOnFocus=false,
TextYAlignment=Enum.TextYAlignment.Center,Size=h(1,0,1,0),ZIndex=3},ay)local aE=
{Box=aD,Clip=ay,Placeholder=aB,Glyphs={},Labels={}}local aF,aG=aE.Glyphs,aE.
Labels local aH,aI,aJ=0,false,0 local aK local aL,aM,aN={},{},{}local aO={}local
aP=false local aQ=function()aP=false table.clear(aM)table.clear(aO)aK(false)end
local aR=function(aR)local aS=aL[aR]if not aS then aS=al('TextLabel',{TextSize=
av,TextTransparency=1,Position=i(0,aw+40),Size=i(10,aw)},ay)aS.Text=aR aL[aR]=aS
aN[aS]=aS.TextBounds.X aS:GetPropertyChangedSignal'TextBounds':Connect(function(
)local aT=aS.TextBounds.X if aT==aN[aS]then return end aN[aS]=aT if not aP then
aP=true task.defer(aQ)end end)end return aN[aS]end local aS=function(aS)local aT
=aM[aS]if aT then return aT end if string.find(aS,'^%s$')then aT=aR('x'..aS..'x'
)-aR'xx'else aT=aR(aS)end aT=math.max(aT,0)aM[aS]=aT return aT end local aT=
function(aT)if aT<=0 then return 0 end local aU=aO[aT]if aU then return aU end
local aV=0 for aW=1,aT do aV+=aS(aF[aW])if not aO[aW]then aO[aW]=l(aV)end end
return aO[aT]end local aU=function()local aU,aV=aD.CursorPosition,aD.Text if aU<
1 then return#aF end return math.clamp(utf8.len(aV,1,math.min(aU-1,#aV))or#aF,0,
#aF)end local aV=function()if#aD.Text>as then I(aC,'BackgroundTransparency',1)
return end local aV,aW,aX=aT(aU()),aT(#aF),ay.AbsoluteSize.X if aX>0 then if aW
<=aX-2 then aH=0 elseif aV-aH>aX-2 then aH=aV-aX+2 elseif aV<aH then aH=aV end
end H(az,'Position',i(-aH,0),'Smooth')H(aC,'Position',i(aV,ax-1),'Follow')aJ=0
if aI then I(aC,'BackgroundTransparency',0)end local aY,aZ=aD.SelectionStart,aD.
CursorPosition if aI and aY~=-1 and aZ~=-1 and aY~=aZ then local a_=aD.Text
local a0=utf8.len(a_,1,math.min(math.min(aY,aZ)-1,#a_))or 0 local a1=utf8.len(a_
,1,math.min(math.max(aY,aZ)-1,#a_))or 0 local a2,a3=aT(a0),aT(a1)aA.Position,aA.
Size=i(a2,ax-2),i(a3-a2,av+4)H(aA,'BackgroundTransparency',0.7,'Fast')else H(aA,
'BackgroundTransparency',1,'Fast')end end local aW=false local aX=function(aX)if
aW==aX then return end aW=aX aD.TextTransparency=aX and 0 or 1 if aX then for aY
,aZ in aG do aZ:Destroy()end table.clear(aG)table.clear(aF)table.clear(aO)I(aB,
'TextTransparency',1)I(aC,'BackgroundTransparency',1)I(aA,
'BackgroundTransparency',1)end end function aK(aY)aX(#aD.Text>as)if aW then
return end local aZ=ar(aD.Text)local a_=0 while a_<#aF and a_<#aZ and aF[a_+1]==
aZ[a_+1]do a_+=1 end local a0=0 while a0<#aF-a_ and a0<#aZ-a_ and aF[#aF-a0]==aZ
[#aZ-a0]do a0+=1 end for a1 in aO do if a1>a_ then aO[a1]=nil end end for a1=#aF
-a0,a_+1,-1 do local a2=table.remove(aG,a1)table.remove(aF,a1)if aY then H(a2,
'Position',i(a2.Position.X.Offset,ax-3),'Fast')H(a2,'TextTransparency',1,'Fast',
{Done=function()a2:Destroy()end})else a2:Destroy()end end local a1={}for a2=a_+1
,#aZ-a0 do local a3=al('TextLabel',{Fg='Text',TextSize=av,TextTransparency=aY
and 1 or 0,Size=i(av,aw)},az)a3.Text=aZ[a2]table.insert(aG,a2,a3)table.insert(aF
,a2,aZ[a2])a1[a3]=true end local a2=0 for a3,a4 in aG do local a5=aT(a3)a4.Size=
i(math.max(a5-a2,1),aw)if a1[a4]and aY then a4.Position=i(a2,ax+5)H(a4,
'Position',i(a2,ax),'Settle')H(a4,'TextTransparency',0,'Fast')else J(a4,
'Position',i(a2,ax),aY and not a1[a4],'Smooth')end a2=a5 end if#aF==0 then J(aB,
'TextTransparency',0,aY,'Fast')else I(aB,'TextTransparency',1)end aV()end
function aE.TypePlaceholder(aY)local aZ={}aE.TypeToken=aZ local a_=ar(aY or au.
Placeholder or'')ai(aB,'')local a0,a1=0,0 local function a2(a3)if aE.TypeToken~=
aZ then C[a2]=nil return end a0+=a3 local a4=math.min(#a_,math.floor(a0/0.018)+1
)if a4~=a1 then a1=a4 ai(aB,table.concat(a_,'',1,a4))end if a1>=#a_ then C[a2]=
nil end end C[a2]=true end function aE.Relayout()aK(false)end aD:
GetPropertyChangedSignal'Text':Connect(function()aK(true)end)aD:
GetPropertyChangedSignal'CursorPosition':Connect(aV)aD:GetPropertyChangedSignal
'SelectionStart':Connect(aV)local aY=function(aY)aJ+=aY local aZ=(aW or aJ%1.06
>=0.6)and 1 or 0 if aC.BackgroundTransparency~=aZ then aC.BackgroundTransparency
=aZ end end aD.Focused:Connect(function()aI=true C[aY]=true aV()end)aD.FocusLost
:Connect(function()if aq(aD)then return end aI=false C[aY]=nil H(aC,
'BackgroundTransparency',1,'Fast')aV()end)aK(false)return aE end local au=
function(au)local av=Instance.new'UIGradient'av.Rotation=90 ae(av,'Color',
function()return ColorSequence.new(Color3.new(1,1,1),v.Gradient)end)av.Parent=au
return av end local av={Large={Blur=10,Spread=0,Transparency=0.3},PickerKnob={
Blur=6,Spread=6,Transparency=0.5}}local aw=setmetatable({},{__mode='k'})local ax
=pcall(function()Instance.new'UIShadow':Destroy()end)local ay=function(ay,az)if
not ax then return nil end local aA=av[az]local aB=Instance.new'UIShadow'aB.
BlurRadius=UDim.new(0,aA.Blur)aB.Spread=i(aA.Spread,aA.Spread)aB.Transparency=aA
.Transparency ae(aB,'Color','Shadow')aB.Parent=ay aw[aB]=ay return aB end local
az=function(az,...)if az then task.spawn(az,...)end end local aA=function(aA)if
aA.Swatch then return aA.Value,aA.Alpha end if aA.Chip~=nil then return aA.Key,
aA.Mode end return aA.Value end local aB=function(aB)if not aB.Connected then
return end aB.Connected=false local aC=aB.List local aD=aC and table.find(aC,aB)
if aD then table.remove(aC,aD)end end local aC=function(aC,aD,aE)local aF={Fn=aD
,Connected=true,List=aC,FireNow=aE==true,Disconnect=aB}table.insert(aC,aF)return
aF end local aD=function(aD)aD.Listeners={}function aD:OnChanged(aE,aF)local aG=
aC(aD.Listeners,aE,aF)if aF then az(aE,aA(aD))end return aG end end local aE=
function(aE,...)az(aE.Callback,...)if not aE.Listeners then return end for aF,aG
in table.clone(aE.Listeners)do az(aG.Fn,...)end end local aF=function(aF,aG,aH)
local aI=aF.PendingFlags and aF.PendingFlags[aG]if not aI then return end aF.
PendingFlags[aG]=nil for aJ,aK in aI do if aK.Connected then aK.List=aH.
Listeners table.insert(aH.Listeners,aK)if aK.FireNow then az(aK.Fn,aA(aH))end
end end end local aG=function(aG)return math.clamp(aG,0,1)end local aH=function(
aH)return aH.UserInputType==Enum.UserInputType.MouseButton1 or aH.UserInputType
==Enum.UserInputType.Touch end local aI local aJ=function()local aJ=c:
GetMouseLocation()if aI then return aJ+aI.AbsolutePosition end return aJ end
local aK=function(aK)return aI and aK-aI.AbsolutePosition or aK end local aL=
function(aL,aM,aN)aN=aN or 0 local aO,aP=aL.AbsolutePosition,aL.AbsoluteSize
return aM.X>=aO.X-aN and aM.X<=aO.X+aP.X+aN and aM.Y>=aO.Y-aN and aM.Y<=aO.Y+aP.
Y+aN end local aM=function(aM,aN,aO)R+=1 local aP local aQ=function(aQ)local aR=
aJ()if not aP or aR~=aP then aP=aR if aM then aM(aR)end end if aO then aO(aR,aQ)
end end C[aQ]=true local aR aR=c.InputEnded:Connect(function(aS)if aH(aS)then aR
:Disconnect()C[aQ]=nil R=math.max(0,R-1)local aT=aJ()if aM and aT~=aP then aM(aT
)end if aN then aN(aT)end end end)end local aN local aO={}local aP=function(aP)
local aQ=aP while aQ and aQ:IsA'GuiObject'do if not aQ.Visible then return false
end aQ=aQ.Parent end return true end local aQ=function(aQ,aR)local aS=aN if not
aS then return false end local aT=aS.OpenDropdown if aT then if aQ:
IsDescendantOf(aT.Panel)then return false end if aL(aT.Panel,aR)then return true
end end local aU=aS.ActivePopup if aU and aL(aU.Frame,aR)then if not aQ:
IsDescendantOf(aU.Frame)then return true end else local aV=aS.ShownPanel if aV
and aL(aV.Frame,aR)and not aQ:IsDescendantOf(aV.Frame)then return true end end
if aS.Search and aS.Search.Open and not aQ:IsDescendantOf(aS.Search.Overlay)then
return true end return false end local aR=function(aR,aS,aT)local aU=false local
aV=function()if not aU then return end aU=false aO[aR]=nil aT()end aR.MouseEnter
:Connect(function()if aU or aQ(aR,aJ())then return end aU=true aO[aR]=aV aS()end
)aR.MouseLeave:Connect(aV)aR.Destroying:Once(function()aO[aR]=nil end)end
function N()if next(aO)==nil then return end local aS=aJ()for aT,aU in aO do if
not aL(aT,aS)or not aP(aT)or aQ(aT,aS)then aU()end end end local aS={}aS.__index
=aS local aT=function(aT)return setmetatable({Root=aT,Alpha=1,Entries=nil},aS)
end local aU=function(aU)local aV={}local aW=function(aW,aX)if _[aW]or(B[aW]and
B[aW][aX])then return end local aY=aW[aX]if aY<1 then table.insert(aV,{aW,aX,aY}
)end end local function aX(aY)if aY:IsA'GuiObject'then if aY~=aU and not aY.
Visible then return end aW(aY,'BackgroundTransparency')if ak[aY.ClassName]then
aW(aY,'TextTransparency')end if aY:IsA'ImageLabel'or aY:IsA'ViewportFrame'then
aW(aY,'ImageTransparency')end elseif aY:IsA'UIStroke'or aY.ClassName=='UIShadow'
then aW(aY,'Transparency')end for aZ,a_ in aY:GetChildren()do aX(a_)end end aX(
aU)return aV end function aS:_apply(aV)local aW=self.Entries if not aW then
return end for aX,aY in aW do aY[1][aY[2] ]=1-(1-aY[3])*aV end end function aS:
_Jump(aV,aW)local aX=B[self]if aX and aX.Alpha then G(aX.Alpha)end if self.
Entries then self:_apply(1)self.Entries=nil end self.Alpha=aV and 1 or 0 self.
Root.Visible=aV if aW then task.defer(aW)end end function aS:Show(aV,aW)if S
then return self:_Jump(true,aV)end if not self.Entries then self.Entries=aU(self
.Root)self.Alpha=0 self:_apply(0)end self.Root.Visible=true H(self,'Alpha',1,aW
or'Smooth',{Step=function(aX)self:_apply(aX)end,Done=function()self.Entries=nil
if aV then aV()end end})end function aS:Hide(aV,aW)if S then return self:_Jump(
false,aV)end if not self.Entries then self.Entries=aU(self.Root)self.Alpha=1 end
H(self,'Alpha',0,aW or'Fast',{Step=function(aX)self:_apply(aX)end,Done=function(
)self.Root.Visible=false self:_apply(1)self.Entries=nil if aV then aV()end end})
end local aV=function(aV,aW,aX)local aY=al('CanvasGroup',{Name='FadeGroup',
BackgroundTransparency=1,GroupTransparency=1,Visible=false,Position=i(-aX,-aX),
Size=h(1,aX*2,1,aX*2)},aV)local aZ={Group=aY,Content=aW,Host=aV}local a_,a0=aW.
Position,aW.Size local a1=function(a1)local a2=c:GetFocusedTextBox()if not(a2
and a2:IsDescendantOf(aW))then aW.Parent=a1 return end local a3,a4=a2.
CursorPosition,a2.SelectionStart ap=a2 aW.Parent=a1 if not a2:IsFocused()then a2
:CaptureFocus()a2.CursorPosition,a2.SelectionStart=a3,a4 end ap=nil end local a2
=function()if aW.Parent~=aY then aW.Position=i(aX,aX)aW.Size=h(1,-aX*2,1,-aX*2)
a1(aY)end aY.Visible=true end local a3=false local a4=function()if a3 then
return end if aW.Parent~=aV then a1(aV)end aW.Position,aW.Size=a_,a0 aY.Visible=
false end local a5=function(a5,a6)local a7=B[aY]if a7 and a7.GroupTransparency
then G(a7.GroupTransparency)end a3=false a4()aY.GroupTransparency=1 aV.Visible=
a5 if a6 then task.defer(a6)end end function aZ:Show(a6,a7)if S then return a5(
true,a6)end aV.Visible=true a2()a3=true H(aY,'GroupTransparency',0,a7 or'Smooth'
,{Done=function()a3=false a4()if a6 then a6()end end})end function aZ:Hide(a6,a7
)if S then return a5(false,a6)end a2()a3=true H(aY,'GroupTransparency',1,a7 or
'Fast',{Done=function()a3=false aV.Visible=false a4()if a6 then a6()end end})end
return aZ end local aW={target={{'f',0.5,0.5,15,15,m},{'h',3,3,10,10,m},{'f',4.8
,4.8,6.4,6.4,m}},bullet={{'f',1,4,3,8,1},{'f',5,4,6,8,1},{'f',8.2,5.2,5.6,5.6,1,
45}},smile={{'f',1,1,14,14,m},{'h',4.4,5,2.6,2.6,m},{'h',9,5,2.6,2.6,m},{'h',4.6
,9.8,6.8,2,m}},globe={{'f',1,1,14,14,m},{'h',3,3.2,4.4,3,m,-20},{'h',8.2,8,4.6,
3.8,m,20},{'h',9.8,2.8,2.6,2,m},{'h',3.4,9.6,2.6,2.6,m}},bomb={{'f',1,4,11,11,m}
,{'f',9.2,2.8,4,3,0.5,45},{'f',12.8,0.8,2.4,2.4,m}},file={{'f',3,1,10,14,1.5},{
'h',10.6,-0.8,4.2,4.2,0,45},{'h',5.5,7.5,5,1.1,0},{'h',5.5,10.3,5,1.1,0}},gear={
{'f',6.5,0.8,3,14.4,0.6,0},{'f',6.5,0.8,3,14.4,0.6,45},{'f',6.5,0.8,3,14.4,0.6,
90},{'f',6.5,0.8,3,14.4,0.6,135},{'f',2.6,2.6,10.8,10.8,m},{'h',5.6,5.6,4.8,4.8,
m}},robot={{'f',7.2,2,1.6,3.5,0},{'f',6.4,0.5,3.2,3.2,m},{'f',2.2,5,11.6,9.4,2},
{'f',0.2,8,1.4,4,0.5},{'f',14.4,8,1.4,4,0.5},{'h',4.6,7.6,2.5,2.5,m},{'h',8.9,
7.6,2.5,2.5,m},{'h',5.4,11.4,5.2,1.1,0}},wrench={{'f',5.6,4.2,3.8,12.6,1.4,45},{
'f',8.8,0.8,6.6,6.6,m},{'h',11.4,-1.2,3.2,5.8,0,45}},cube={{'f',4,1.1,8,13.8,0,0
},{'f',4,1.1,8,13.8,0,60},{'f',4,1.1,8,13.8,0,120},{'h',7.5,8,1,6.6,0,0},{'h',
4.6,2.6,1,6.8,0,120},{'h',10.4,2.6,1,6.8,0,60}},search={{'r',2,2,9,9,m,0,1.7},{
'f',9.6,11.2,5.6,2,m,45}},user={{'f',5,1,6,6,m},{'f',2.5,8.5,11,6.5,3}},key={{
'f',1,8.5,7,7,m},{'f',6.2,5,9,2.2,0.6,-45},{'f',11.2,4.6,3.4,2,0.4,45},{'h',3.1,
10.6,2.8,2.8,m}},eye={{'f',0.5,3.5,15,9,m},{'h',4.8,4.8,6.4,6.4,m},{'f',6.4,6.4,
3.2,3.2,m}},crosshair={{'r',3.2,3.2,9.6,9.6,m,0,1.7},{'f',7.2,0,1.6,5,0},{'f',
7.2,11,1.6,5,0},{'f',0,7.2,5,1.6,0},{'f',11,7.2,5,1.6,0}},box={{'f',0.8,2,14.4,4
,1},{'f',1.8,7,12.4,7.4,1},{'h',5.8,8.6,4.4,1.5,m}},bag={{'r',5.2,1.6,5.6,6,2,0,
1.6},{'f',1.8,4.8,12.4,10.2,2},{'h',4.6,8.8,6.8,1.5,m}},car={{'f',3.4,2.6,9.2,6,
2},{'f',0.8,6.8,14.4,5.2,1.5},{'f',2,10.6,3,3.6,1},{'f',11,10.6,3,3.6,1},{'h',5,
4.2,6,2.4,0.6},{'h',2.4,8.4,2.4,1.7,m},{'h',11.2,8.4,2.4,1.7,m}},forward={{'f',1
,5,7.4,2,m,45},{'f',1,9,7.4,2,m,-45},{'f',7,5,7.4,2,m,45},{'f',7,9,7.4,2,m,-45}}
,pin={{'f',4.9,6.2,6.2,6.2,0.6,45},{'f',3,0.8,10,10,m},{'h',6,3.8,4,4,m}},skull=
{{'f',1.5,0.8,13,10.6,5},{'f',4.4,8.6,7.2,6.4,1},{'h',3.8,4.8,3.2,3.4,m},{'h',9,
4.8,3.2,3.4,m},{'h',7.5,11.8,1,3.2,0}},brush={{'f',9,-0.4,3.2,10.4,1.4,45},{'f',
1.6,8.4,6,6,2},{'f',0.8,12.2,4,2.6,m}},burst={{'f',7.1,0.6,1.8,14.8,m,0},{'f',
7.1,0.6,1.8,14.8,m,90},{'f',7.1,2.2,1.8,11.6,m,45},{'f',7.1,2.2,1.8,11.6,m,135}}
,sliders={{'f',1,2.6,14,1.6,m},{'f',1,7.2,14,1.6,m},{'f',1,11.8,14,1.6,m},{'f',
9.4,1.4,4,4,m},{'f',3,6,4,4,m},{'f',8,10.6,4,4,m}},plus={{'f',7,1.6,2,12.8,m},{
'f',1.6,7,12.8,2,m}},grip={{'f',5.5,11.3,11,1.5,m,-45},{'f',10.2,12.7,5.6,1.5,m,
-45}},check={{'f',2,8.4,6.2,2,m,45},{'f',5.2,6.8,10,2,m,-45}},chevron={{'f',1.7,
7.2,7.6,2,m,45},{'f',6.7,7.2,7.6,2,m,-45}},info={{'f',0.5,0.5,15,15,m},{'h',7,
6.8,2,5.6,m},{'h',7,3.6,2,2,m}},layout={{'f',0.5,1,15,4.5,1},{'f',0.5,6.5,7,8.5,
1},{'f',8.5,6.5,7,8.5,1}},reset={{'r',2.6,2.6,10.8,10.8,m,0,1.8},{'h',9.5,0.5,6,
5.5,0},{'f',9.2,1.2,4.6,4.6,0.5,45}},logo=(function()local aW={{'f',0.6,0.6,14.8
,14.8,m}}for aX=0,2 do for aY=0,3 do local aZ=aX*120+aY*42 local a_,a0=math.rad(
aZ),6.3-aY*1.45 local a1,a2=8+math.cos(a_)*a0,8+math.sin(a_)*a0 table.insert(aW,
{'h',a1-2,a2-0.6,4,1.2,m,aZ+118})end end table.insert(aW,{'h',7,7,2,2,m})return
aW end)()}local aX=function(aX,aY,aZ,a_,a0,a1)a1=a1 or{}local a2=al('Frame',{
Name='Icon',Size=i(aZ,aZ),Position=a1.Position,AnchorPoint=a1.AnchorPoint,ZIndex
=a1.ZIndex},aX)local a3={Root=a2,Parts={}}if type(aY)=='string'and string.match(
aY,'^rbx%a+://')then local a4=al('ImageLabel',{Size=h(1,0,1,0),Image=aY,
ScaleType=Enum.ScaleType.Fit},a2)ae(a4,'ImageColor3',a_)table.insert(a3.Parts,a4
)else local a4=aZ/16 for a5,a6 in aW[aY]or aW.cube do local a7,a8,a9,ba,bb,bc,bd
,be=table.unpack(a6,1,8)local bf=al('Frame',{Position=UDim2.fromScale(a8/16,a9/
16),Size=UDim2.fromScale(ba/16,bb/16),Rotation=bd or 0,Radius=bc and bc>0 and(bc
>=m and m or math.max(1,l(bc*a4)))or nil},a2)if a7=='r'then local bg=al(
'UIStroke',{Thickness=(be or 1.5)*a4},bf)ae(bg,'Color',a_)table.insert(a3.Parts,
bg)else bf.BackgroundTransparency=0 ae(bf,'BackgroundColor3',a7=='h'and a0 or a_
)table.insert(a3.Parts,bf)end end end function a3.Update(a4)for a5,a6 in a3.
Parts do af(a6,a4)end end return a3 end local aY=Color3.new(1,1,1)local aZ=
function(aZ)if type(aZ)=='number'or(type(aZ)=='string'and string.match(aZ,
'^%d+$'))then return'rbxassetid://'..aZ end return aZ or'logo'end local a_=
function(a_,a0,a1,a2)local a3=aZ(a_.Logo)local a4=string.match(a3,'^rbx%a+://')
~=nil if not a4 and not aW[a3]then if a_.WarnedLogo~=a3 then a_.WarnedLogo=a3
warn(('Blossom: unknown logo "%s", using "logo".'):format(tostring(a3)))end a3=
'logo'end local a5=(a4 and not a_.TintLogo)and function()return aY end or
'Accent'return aX(a0,a3,a1,a5,'Background',{Position=a2})end local a0=function(
a0,a1,a2,a3,a4)local a5={Hover=false,Press=false}local a6=a4 or a0 ae(a0,
'BackgroundColor3',function()if a5.Press and a3 then return v[a3]end if a5.Hover
then return v[a2 or'HoveredElement']end return v[a1]end)aR(a6,function()a5.Hover
=true af(a0)end,function()a5.Hover,a5.Press=false,false af(a0)end)if a6:IsA
'GuiButton'then a6.MouseButton1Down:Connect(function()a5.Press=true af(a0)end)a6
.MouseButton1Up:Connect(function()a5.Press=false af(a0)end)end return a5 end
local a1,a2,a3,a4={},{},{},{}a1.__index,a2.__index,a3.__index,a4.__index=a1,a2,
a3,a4 local a5=function(a5,a6)if a6 and a6>0 then return string.format('%.'..a6
..'f',a5)end return tostring(k(a5+0.5))end local a6={LeftShift='LS',RightShift=
'RS',LeftControl='LC',RightControl='RC',LeftAlt='LA',RightAlt='RA',MouseButton1=
'M1',MouseButton2='M2',MouseButton3='M3',Return='Ent',Backspace='Bk',One='1',Two
='2',Three='3',Four='4',Five='5',Six='6',Seven='7',Eight='8',Nine='9',Zero='0'}
local a7=function(a7)if a7==nil then return'-'end return a6[a7.Name]or a7.Name
end local a8=function(a8,a9,ba,bb)local bc=(bb or n.ChipH)-2 local bd=al('Frame'
,{Bg='Element',Radius=n.Radius,Border='Outline',Size=i(16,bc),AnchorPoint=ba and
g(1,0)or nil},a8)au(bd)local be=an(bd,{Fg='InactiveText',Text=a9,TextSize=11,X=4
,RowH=bc})return bd,be end local a9=function(a9,ba,bb,bc)local bd=a9.Size.Y.
Offset local be=function(be)local bf=math.max((bb or 2)-2,be+8)a9.Size=i(bf,bd)
ba.Position=i(k((bf-be)/2),ba.Position.Y.Offset)if bc then bc(bf+2)end return bf
end local bf=function()be(math.ceil(ba.TextBounds.X))end ba:
GetPropertyChangedSignal'TextBounds':Connect(bf)bf()return be,bf end local ba=
function(ba,bb,bc,bd,be,bf)local bg=ba.Size.Y.Offset local bh=al('TextButton',{
Size=h(1,0,1,0),ZIndex=2},ba)a0(ba,'Element',nil,nil,bh)local bi=false local bj=
ba:FindFirstChildOfClass'UIStroke'ae(bj,'Color',function()return bi and v.Accent
or v.Outline end)local bk=al('TextBox',{Fg='Text',TextSize=11,Visible=false,
ZIndex=3,ClearTextOnFocus=false,Position=i(4,am(bg,11)),Size=h(1,-8,0,bg)},ba)bk
:GetPropertyChangedSignal'Text':Connect(function()if bi then be(math.ceil(bk.
TextBounds.X))end end)bh.MouseButton1Click:Connect(function()bi=true af(bj)bk.
Text=bc()bb.Visible,bk.Visible=false,true bk:CaptureFocus()bk.CursorPosition=#bk
.Text+1 bk.SelectionStart=1 end)bk.FocusLost:Connect(function()if not bi or aq(
bk)then return end bi=false af(bj)local bl=tonumber(string.match(bk.Text,
'%-?%d*%.?%d+')or'')bk.Visible,bb.Visible=false,true if bl then bd(bl)end bf()
end)end function a4:Layout(bb)local bc=0 for bd,be in self.Sections do be.Y=bc
if not be.Dragging and not be.Dropping and be.PlacedY~=bc then be.PlacedY=not bb
and bc or nil J(be.Root,'Position',i(0,bc),bb,'Settle')end bc+=be.TotalH+n.
SectionGap end self.ContentH=math.max(0,bc-n.SectionGap)self.Scroll.CanvasSize=
i(0,self.ContentH)self:ClampScroll()end function a4:ClampScroll()self.Target=
math.clamp(self.Target,0,math.max(0,self.ContentH-(self.Tab.Window.Height-n.TopH
-n.Pad)))end function a4:ScrollTo(bb)self.Target=bb self:ClampScroll()H(self.
Scroll,'CanvasPosition',g(0,self.Target),'Soft')end function a3:Layout(bb)local
bc,bd=n.Pad,false for be,bf in self.Items do if bf.Visible then bf.Y,bd=bc,true
if bf.PlacedY~=bc then bf.PlacedY=not bb and bc or nil J(bf.Frame,'Position',i(0
,bc),bb)end bc+=bf.Height+n.Gap end end if bd then bc-=n.Gap end self.CardH=bc+n
.Pad if self.Collapsed or(not bd and#self.Items>0)then self.TotalH=self.HeaderH-
8 local be=self.Card self.PlacedCard=nil if bb then H(be,'Size',h(1,-2,0,0),
'Smooth',{Done=function()if self.TotalH==self.HeaderH-8 then be.Visible=false
end end})else I(be,'Size',h(1,-2,0,0))be.Visible=false end else self.TotalH=self
.HeaderH+self.CardH self.Card.Visible=true if self.PlacedCard~=self.CardH then
self.PlacedCard=not bb and self.CardH or nil J(self.Card,'Size',h(1,-2,0,self.
CardH-2),bb)end end if not self.Dragging and self.PlacedH~=self.TotalH then self
.PlacedH=not bb and self.TotalH or nil J(self.Root,'Size',h(1,0,0,self.TotalH),
bb)end if self.Column then self.Column:Layout(bb)end end local bb=function(bb,bc
)local bd=math.rad(bc)local be,bf=math.cos(bd),math.sin(bd)for bg,bh in bb.Parts
do local bi=aW.chevron[bg]local bj,bk=bi[4],bi[5]local bl,bm=bi[2]+bj/2-8,bi[3]+
bk/2-8 local bn,bo=8+bl*be-bm*bf,8+bl*bf+bm*be bh.Position=UDim2.fromScale((bn-
bj/2)/16,(bo-bk/2)/16)bh.Rotation=bi[7]+bc end end function a3:SetCollapsed(bc,
bd)bc=bc==true if bc==(self.Collapsed==true)then return end self.Collapsed=bc if
self.CollapseFlag then self.CollapseFlag.Value=bc end if bc then self.Window:
CloseFloating()end local be=self.Chevron if be then self.ChevronAngle=self.
ChevronAngle or 0 local bf=bc and-90 or 0 if bd==false then I(self,
'ChevronAngle',bf)bb(be,bf)else H(self,'ChevronAngle',bf,'Smooth',{Step=function
(bg)bb(be,bg)end})end end self:Layout(bd~=false)end function a3:_item(bc,bd,be,
bf)local bg=al('Frame',{Size=h(1,0,0,bc)},self.Body)local bh={Frame=bg,Height=bc
,Kind=bd,Name=be,Section=self,Slots={},Visible=true,Y=0}table.insert(self.Items,
bh)if be and bf~=false then table.insert(self.Window.Index,bh)end self:Layout(
false)return bh end local bc=function(bc)local bd=0 for be,bf in bc.Slots do if
bf.Hidden then continue end bd+=bf.Gap bf.Frame.Position=h(1,-bd-1,0,k((n.Row-bf
.Height)/2)+1)bd+=bf.Width end if bc.Label then bc.Label.Size=h(1,-(bd+n.Gap+(bc
.Warned and 17 or 0)),0,n.Row)end end local bd=function(bd,be,bf,bg,bh)local bi=
{Frame=be,Width=bf,Height=bg,Gap=#bd.Slots==0 and 0 or bh}be.AnchorPoint=g(1,0)
table.insert(bd.Slots,bi)bc(bd)return bi end local be=function(be,bf,bg)local bh
=be.Window local bi={Owner=bf,Key=bg.Key,Mode=bg.Mode or'Toggle',Listening=false
,OnPress=bg.OnPress,OnRelease=bg.OnRelease,Name=bg.Name}aD(bi)local bj,bk,bl
local bm={Width=18,Height=n.ChipH,Gap=#bf.Slots==0 and 0 or n.Gap,Hidden=true}
table.insert(bf.Slots,bm)bi.Chip=false local bn=function()bj,bk=a8(bf.Frame,a7(
bi.Key),true)bm.Frame,bm.Hidden=bj,false local bn=al('TextButton',{Size=h(1,0,1,
0),ZIndex=2},bj)bl=select(2,a9(bj,bk,18,function(bo)bm.Width=bo bc(bf)end))a0(bj
,'Element',nil,nil,bn)ae(bk,'TextColor3',function()if bi.Listening then return v
.Accent end return v.InactiveText end)bn.MouseButton1Click:Connect(function()bh:
_Listen(bi)end)bn.MouseButton2Click:Connect(function()bh:OpenKeybindMenu(bj,bi)
end)bi.Chip,bi.Label=bj,bk end local bo=function()local bo=bg.Auto==true and bi.
Key==nil and not bi.Listening if not bj then if not bo then bn()end elseif bm.
Hidden~=bo then bm.Hidden=bo bj.Visible=not bo if not bo then bl()end bc(bf)end
end function bi.Refresh()bo()if bj then ai(bk,bi.Listening and'...'or a7(bi.Key)
)af(bk)end if bi.OnKeyChanged then bi.OnKeyChanged()end end function bi:Set(bp,
bq)bi.Key=bp bi.Refresh()if not bq then aE(bi,bi.Key,bi.Mode)end end bo()table.
insert(bh.Binds,bi)return bi end local bf=function(bf,bg,bh)local bi=bf.Window
local bj={Value=bh.Default or Color3.new(1,1,1),Alpha=bh.Alpha or 0,Animation=
'None',Callback=bh.Callback,Flag=bh.Flag}aD(bj)local bk=al('TextButton',{Size=i(
n.Swatch-2,n.Swatch-2),Radius=n.Radius,BackgroundTransparency=0,BackgroundColor3
=bj.Value,Border='Outline'},bg.Frame)bd(bg,bk,n.Swatch,n.Swatch,n.Gap)bj.Swatch=
bk function bj:Set(bl,bm,bn)bj.Value=bl if bm~=nil then bj.Alpha=bm end bk.
BackgroundColor3=bl if bi.Picker.Target==bj and bi.ActivePopup==bi.Picker and
not bi.Picker.Dragging then bi.Picker.Sync()end if not bn then aE(bj,bl,bj.Alpha
)end end bk.MouseButton1Click:Connect(function()bi:OpenPicker(bk,bj)end)table.
insert(bi.Colors,bj)return bj end local bg=function(bg,bh,bi,bj,bk)local bl,bm
if bi.Color then bm=bf(bg,bh,{Default=bi.Color,Alpha=bi.ColorAlpha,Callback=bi.
ColorCallback})end if(bk and not bi.NoBind)or(not bk and bi.Keybind~=nil)then bl
=be(bg,bh,{Key=bi.Keybind or nil,Mode=bi.KeybindMode,Name=bi.KeybindName or bj,
Auto=bk})end return bl,bm end local bh=function(bh,bi,bj,bk)local bl=bh.Window
bl.FlagOwners[bk]=bi if not bi.Listeners then aD(bi)end if bj.NoSave then return
nil end local bm=bh.FlagPrefix or(bh.Tab.Name..'/'..bh.Name)local bn=bj.Flag or(
bm..'/'..tostring(bj.Name or bk.Kind))local bo,bp=bn,1 while bl.Flags[bo]do bp+=
1 bo=bn..'#'..bp end bl.Flags[bo]=bi bi.Flag=bo aF(bl,bo,bi)return bo end local
bi,bj=11,3 local bk=function(bk)local bl=al('TextLabel',{TextSize=bk.TextSize,
TextWrapped=true,TextTransparency=1,Text='',Position=bk.Position,Size=h(1,0,0,
2000)},bk.Parent)bl.FontFace=bk.FontFace _[bl]=true local bm=Z[bk]ai(bl,bm and
bm.Text or bk.Text)if bm and bm.Weight then Z[bl].Weight=bm.Weight end return bl
end local bl=function(bl,bm,bn)ai(bl,bn)ai(bm,bn)end local bm=function(bm,bn,bo,
bp)if bp==nil or bp==''then return end local bq=bn.Height local br=al(
'TextLabel',{Fg='InactiveText',TextSize=bi,TextWrapped=true,Text=bp,Position=i(0
,bq+bj),Size=h(1,0,0,bi+2)},bn.Frame)local bs=bk(br)local bt=function()local bt=
math.max(math.ceil(bs.TextBounds.Y),bi+2)br.Size=h(1,0,0,bt)local bu=bq+bj+bt if
bu~=bn.Height then bn.Height=bu bn.Frame.Size=h(1,0,0,bu)bm:Layout(false)end end
bs:GetPropertyChangedSignal'TextBounds':Connect(bt)table.insert(bm.Window.
ResizeJobs,bt)bt()bo.Description=br function bo:SetDescription(bu)bl(br,bs,bu)
bt()end end local bn=220 local bo=function(bo,bp,bq,br,bs)if bp.Panel then
return bp.Panel end if bo.IsPanel then error(
[[Blossom: settings panels can't hold settings panels of their own]],3)end local
bt=bo.Window local bu=false local bv local bw=type(bs)=='table'and bs.Width or
bn local bx=function()return k(math.min(bt.ColumnW,bw))end local by=al(
'TextButton',{Name='Settings',Size=i(14,14),ZIndex=2},bq.Frame)local bz=aX(by,
'gear',14,function()if bv and bt.ShownPanel==bv then return v.Accent end return
bu and v.Text or v.InactiveText end,'Inline',{ZIndex=2})bd(bq,by,14,14,n.Gap-2)
local bA=al('Frame',{Name='ElementSettings',Size=i(bx(),10),Visible=false,Active
=true},bt.Panels)local bB=al('Frame',{Size=h(1,0,1,0)},bA)local bC=al(
'TextButton',{Bg='Background',Position=i(1,1),Size=h(1,-2,0,0),Radius=n.
PopupRadius,Border='Outline'},bB)ay(bC,'Large')local bD=al('Frame',{Position=i(n
.Pad-1,-1),Size=h(1,-(n.Pad-1)*2,1,2)},bC)local bE=al('Frame',{Name='Spare',
Visible=false},bA)bv=setmetatable({Window=bt,Tab=bo.Tab,Name=bo.Name,Root=bE,
Card=bC,Body=bD,Items={},HeaderH=0,TotalH=0,CardH=0,Y=0,Dragging=false,Dropping=
false,Absent=bq.Absent,IsPanel=true,Owner=bp,OwnerItem=bq,OwnerSection=bo,Frame=
bA,Cog=by,Slide=0,FlagPrefix=bp.Flag or(bo.Tab.Name..'/'..bo.Name..'/'..
tostring(br))},a3)bv.Column={Layout=function()bA.Size=i(bx(),bv.TotalH)end}bv.
Fader=aV(bA,bB,16)function bv:_item(...)local bF=a3._item(self,...)bF.Group=br
bF.CellWidth=bx()-n.Pad*2 return bF end function bv.Follow()local bF,bG=by.
AbsolutePosition,by.AbsoluteSize local bH,bI=bt.Screen.AbsoluteSize,bA.
AbsoluteSize local bJ=aK(g(bF.X-8,bF.Y+bG.Y+n.Pad))local bK=bJ.Y if bK+bI.Y>bH.Y
-8 then local bL=aK(g(bF.X,bF.Y-n.Pad)).Y-bI.Y if bL>=8 then bK=bL end end local
bL=math.clamp(k(bJ.X),8,math.max(8,bH.X-bI.X-8))bK=math.clamp(k(bK),8,math.max(8
,bH.Y-bI.Y-8))local bM=i(bL,bK+l(bv.Slide))if bA.Position~=bM then bA.Position=
bM end end function bv.InView()if not aP(by)then return false end local bF=bo.
Column local bG=bF and bF.Scroll if not bG then return true end local bH,bI=by.
AbsolutePosition.Y,bG.AbsolutePosition.Y return bH+by.AbsoluteSize.Y>bI and bH<
bI+bG.AbsoluteSize.Y end function bv.Paint()bz.Update'Fast'end aR(by,function()
bu=true bv.Paint()end,function()bu=false bv.Paint()end)by.MouseButton1Click:
Connect(function()if bt.ShownPanel==bv then bt:CloseSettings()else bt:
OpenSettings(bv)end end)table.insert(bt.ResizeJobs,function()bA.Size=i(bx(),bv.
TotalH)for bF,bG in bv.Items do bG.CellWidth=bx()-n.Pad*2 end end)bv:Layout(
false)bp.Panel=bv bo.Tab.Panels=bo.Tab.Panels or{}table.insert(bo.Tab.Panels,bv)
return bv end local bp=function(bp)local bq=v.Accent local br=bq.R*0.3+bq.G*0.59
+bq.B*0.11 if bp or br>0.7 then return j(16,16,19)end return aY end function a3:
Toggle(bq)local br,bs,bt=self.Window,bq.Name,self local bu=self:_item(n.Row,
'Toggle',bs)local bv={Value=bq.Default==true,Item=bu,Callback=bq.Callback}local
bw=al('TextButton',{Position=i(0,-3),Size=h(1,0,1,6)},bu.Frame)local bx=false
local by=an(bu.Frame,{Text=bs,Truncate=Enum.TextTruncate.AtEnd,Fg=function()if
bv.Value then return v.Text end return v.InactiveText:Lerp(v.Text,bx and 0.75 or
0.4)end})bu.Label=by local bz=al('Frame',{Bg=function()if not bv.Value then
return v.Element end return bq.Warning and Color3.fromRGB(236,170,72)or v.Accent
end,Size=i(n.ToggleW-2,n.ToggleH-2),Radius=m,Border='Outline'},bu.Frame)au(bz)
local bA=al('Frame',{Bg=function()return if bv.Value then bp(bq.Warning)else v.
InactiveText end,Size=i(n.ToggleKnob,n.ToggleKnob),Radius=m},bz)bd(bu,bz,n.
ToggleW,n.ToggleH,0)local bB=function(bB)local bC=bv.Value and n.ToggleW-2-n.
ToggleKnob-2 or 2 J(bA,'Position',i(bC,2),bB,'Knob')local bD=bB and'Fast'or
false af(bz,bD)af(bA,bD)af(by,bD)end local bC=function()if bv.Keybind then br:
SetHotkeyActive(bv.Keybind,bv.Value)end end function bv:Set(bD,bE)bD=bD==true if
bD==bv.Value then return end bv.Value=bD bB(true)bC()if bD and type(bq.Warning)
=='string'then br:Notify{Text=bq.Warning,Icon='info',Color=Color3.fromRGB(236,
170,72)}elseif bD and bq.Warning and not br.WarningShown then br.WarningShown=
true br:Notify{Text='Amber features can be detected or rubberband you.',Icon=
'info',Color=Color3.fromRGB(236,170,72)}end if not bE then aE(bv,bD)end end aR(
bw,function()bx=true af(by)end,function()bx=false af(by)end)bw.MouseButton1Click
:Connect(function()bv:Set(not bv.Value)end)local bD=bq.KeybindName or(bs==
'Enabled'and self.Name)or bs bq.KeybindName=bD bv.Keybind,bv.Color=bg(self,bu,bq
,bD,true)if bv.Keybind then bv.Keybind.OnPress=function()if bv.Keybind.Mode==
'Hold'then bv:Set(true)else bv:Set(not bv.Value)end end bv.Keybind.OnRelease=
function()if bv.Keybind.Mode=='Hold'then bv:Set(false)end end bv.Keybind.
OnKeyChanged=bC end bB(false)bC()bm(self,bu,bv,bq.Description)local bE=bh(self,
bv,bq,bu)if bE and bv.Keybind then br.Flags[bE..'/Key']=bv.Keybind aF(br,bE..
'/Key',bv.Keybind)end if bE and bv.Color then br.Flags[bE..'/Color']=bv.Color
aF(br,bE..'/Color',bv.Color)end function bv:Settings(bF)return bo(bt,bv,bu,bs,bF
)end if type(bq.Settings)=='function'then bq.Settings(bv:Settings())end return
bv end function a3:Label(bq)local br=bq.Name or bq.Text local bs=self:_item(n.
Row,'Label',br,false)local bt=an(bs.Frame,{Text=br,Truncate=Enum.TextTruncate.
AtEnd})bs.Label=bt local bu={Item=bs,Instance=bt}function bu:Set(bv)ai(bt,bv)end
bu.Keybind,bu.Color=bg(self,bs,bq,br)bm(self,bs,bu,bq.Description)local bv=self
function bu:Settings(bw)return bo(bv,bu,bs,br,bw)end if type(bq.Settings)==
'function'then bq.Settings(bu:Settings())end return bu end function a3:Divider(
bq)if type(bq)=='string'then bq={Text=bq}end local br=bq and(bq.Text or bq.Name)
if br==''then br=nil end local bs=br and n.Row or n.DividerH local bt=self:
_item(bs,'Divider',nil,false)local bu=k((bs-n.DividerH)/2)local bv=al('Frame',{
Bg='Element',Position=i(1,bu+1),Size=h(1,-2,0,n.DividerH-2),Radius=m,Border=
'Outline'},bt.Frame)local bw={Item=bt,Bar=bv}if br then local bx=an(bt.Frame,{
Text=br,Fg='InactiveText',Weight=Enum.FontWeight.SemiBold})bw.Instance=bx local
by=function()local by=math.ceil(bx.TextBounds.X)+n.Gap+2 bx.Size=i(by,n.Row)bv.
Position=i(by+1,bu+1)bv.Size=h(1,-by-2,0,n.DividerH-2)end bx:
GetPropertyChangedSignal'TextBounds':Connect(by)by()function bw:Set(bz)ai(bx,bz)
by()end end return bw end function a3:Keybind(bq)local br=self:_item(n.Row,
'Keybind',bq.Name)br.Label=an(br.Frame,{Text=bq.Name,Truncate=Enum.TextTruncate.
AtEnd})local bs=be(self,br,{Key=bq.Default,Mode=bq.Mode,Name=bq.Name,OnPress=bq.
Callback})bs.Item=br bm(self,br,bs,bq.Description)bh(self,bs,bq,br)return bs end
function a3:Colorpicker(bq)local br=self:_item(n.Row,'Colorpicker',bq.Name,bq.
Indexed)br.Label=an(br.Frame,{Text=bq.Name,Truncate=Enum.TextTruncate.AtEnd})
local bs=bf(self,br,bq)bs.Item=br bm(self,br,bs,bq.Description)bh(self,bs,bq,br)
return bs end local bq=function(bq,br)if br and br.CellWidth then return br.
CellWidth-2 end local bs=br and br.Section and br.Section.Tab local bt=bs and bs
.Wide and bq.ColumnW*2+n.Pad or bq.ColumnW return bt-n.Pad*2-2 end local br=
function(br)local bs=al('Frame',{Bg='Element',Position=i(1,n.TrackY+1),Size=h(1,
-2,0,n.TrackH-2),Radius=m,Border='Outline'},br)au(bs)local bt=al('Frame',{Name=
'Fill',Bg='Accent',Radius=m,Size=h(0,0,1,0)},bs)au(bt)local bu=al('TextButton',{
Position=i(-4,n.Row),Size=h(1,8,0,n.Row+1),ZIndex=4},br)return bs,bt,bu end
local bs=function(bs)return al('Frame',{Name='Knob',Bg='Text',Size=i(n.Knob,n.
Knob),Radius=m,ZIndex=3},bs)end local bt=function(bt,bu)return l(n.TrackInset+bt
*(bu-n.TrackInset*2))end local bu=function(bu,bv,bw)J(bu,'Position',i(bv-k(n.
Knob/2),k((n.TrackH-2-n.Knob)/2)),bw,'Follow')end local bv=function(bv,bw)local
bx=n.TrackInset return aG((bw.X-bv.AbsolutePosition.X-bx)/(bv.AbsoluteSize.X-bx*
2))end function a3:Slider(bw)local bx=self:_item(n.SliderH,'Slider',bw.Name)
local by=an(bx.Frame,{Text=bw.Name,Truncate=Enum.TextTruncate.AtEnd})bx.Caption=
by local bz,bA=bw.Min or 0,bw.Max or 100 local bB,bC=bw.Decimals or 0,bw.Suffix
or''local bD={Value=bz,Item=bx,Callback=bw.Callback}function bD.Display()return
a5(bD.Value,bB)..bC end local bE,bF=a8(bx.Frame,'',true,n.ValueChipH)bE.Position
=h(1,-1,0,0)local bG,bH=a9(bE,bF,24,function(bG)by.Size=h(1,-(bG+n.Gap),0,n.Row)
end)local bI,bJ,bK=br(bx.Frame)local bL=bs(bI)local bM=function(bM)local bN=bA==
bz and 0 or(bD.Value-bz)/(bA-bz)local bO=bt(bN,bq(self.Window,bx))bu(bL,bO,bM)J(
bJ,'Size',h(0,bO,1,0),bM,'Follow')end function bD:Set(bN,bO,bP)local bQ=10^-bB
bN=math.clamp(k(bN/bQ+0.5)*bQ,bz,bA)local bR=bN~=bD.Value bD.Value=bN ai(bF,a5(
bN,bB)..bC)bM(bP~=false)if bR and not bO then aE(bD,bN)end end ba(bE,bF,function
()return a5(bD.Value,bB)end,function(bN)bD:Set(bN)end,bG,bH)local bN=function(bN
)bD:Set(bz+(bA-bz)*bv(bI,bN))end bK.InputBegan:Connect(function(bO)if not aH(bO)
then return end bN(aJ())aM(bN)end)table.insert(self.Window.ResizeJobs,function()
bM(false)end)bD:Set(bw.Default or bz,true,false)bm(self,bx,bD,bw.Description)bh(
self,bD,bw,bx)return bD end function a3:RangeSlider(bw)local bx=self:_item(n.
SliderH,'Range Slider',bw.Name)local by=an(bx.Frame,{Text=bw.Name,Truncate=Enum.
TextTruncate.AtEnd})bx.Caption=by local bz,bA=bw.Min or 0,bw.Max or 100 local bB
,bC=bw.Decimals or 0,bw.Suffix or''local bD=bw.Default or{bz,bA}local bE={Value=
{bD[1],bD[2]},Item=bx,Callback=bw.Callback}function bE.Display()return a5(bE.
Value[1],bB)..' - '..a5(bE.Value[2],bB)..bC end local bF,bG=a8(bx.Frame,'',true,
n.ValueChipH)local bH,bI=a8(bx.Frame,'',true,n.ValueChipH)bF.Position=h(1,-1,0,0
)local bJ,bK=24,24 local bL=function()bH.Position=h(1,-(bJ+n.ChipGap+1),0,0)by.
Size=h(1,-(bJ+bK+n.ChipGap+n.Gap),0,n.Row)end local bM,bN=a9(bF,bG,24,function(
bM)bJ=bM bL()end)local bO,bP=a9(bH,bI,24,function(bO)bK=bO bL()end)local bQ,bR,
bS=br(bx.Frame)local bT,bU=bs(bQ),bs(bQ)local bV=function(bV)if bA==bz then
return 0 end return(bV-bz)/(bA-bz)end local bW=function(bW)local bX=bq(self.
Window,bx)local bY,bZ=bt(bV(bE.Value[1]),bX),bt(bV(bE.Value[2]),bX)bu(bT,bY,bW)
bu(bU,bZ,bW)J(bR,'Position',h(0,bY,0,0),bW,'Follow')J(bR,'Size',h(0,bZ-bY,1,0),
bW,'Follow')end local bX=function(bX)local bY=10^-bB return math.clamp(k(bX/bY+
0.5)*bY,bz,bA)end function bE:Set(bY,bZ,b_)local b0,b1=bX(bY[1]),bX(bY[2])bE.
Value={math.min(b0,b1),math.max(b0,b1)}ai(bI,a5(bE.Value[1],bB)..bC)ai(bG,a5(bE.
Value[2],bB)..bC)bW(b_~=false)if not bZ then aE(bE,bE.Value)end end ba(bH,bI,
function()return a5(bE.Value[1],bB)end,function(bY)bE:Set{math.min(bX(bY),bE.
Value[2]),bE.Value[2]}end,bO,bP)ba(bF,bG,function()return a5(bE.Value[2],bB)end,
function(bY)bE:Set{bE.Value[1],math.max(bX(bY),bE.Value[1])}end,bM,bN)local bY=1
local bZ=function(bZ)return bX(bz+(bA-bz)*bv(bQ,bZ))end local b_=function(b_)
local b0,b1=bZ(b_),{bE.Value[1],bE.Value[2]}if bY==1 then b1[1]=math.min(b0,b1[2
])else b1[2]=math.max(b0,b1[1])end if b1[1]==bE.Value[1]and b1[2]==bE.Value[2]
then return end bE:Set(b1)end bS.InputBegan:Connect(function(b0)if not aH(b0)
then return end local b1=aJ()local b2=bZ(b1)bY=math.abs(b2-bE.Value[1])<=math.
abs(b2-bE.Value[2])and 1 or 2 b_(b1)aM(b_)end)table.insert(self.Window.
ResizeJobs,function()bW(false)end)bE:Set(bE.Value,true,false)bm(self,bx,bE,bw.
Description)bh(self,bE,bw,bx)return bE end local bw,bx,by,bz=0.4,0.12,0.03,1.6
local bA=function(bA)local bB=string.format('%.6f',bA)bB=string.gsub(bB,'0+$',''
)local bC=string.find(bB,'.',1,true)return bC and#bB-bC or 0 end function a3:
Number(bB)local bC=self.Window local bD=self:_item(n.Row,'Number',bB.Name)bD.
Label=an(bD.Frame,{Text=bB.Name,Truncate=Enum.TextTruncate.AtEnd})local bE,bF=bB
.Min or-math.huge,bB.Max or math.huge local bG=bB.Step or 1 local bH,bI=bB.
Decimals or bA(bG),bB.Suffix or''local bJ={Value=0,Item=bD,Callback=bB.Callback}
function bJ.Display()return a5(bJ.Value,bH)..bI end local bK=n.ChipH-2 local bL=
al('Frame',{Size=i(60,bK)},bD.Frame)local bM=bd(bD,bL,60,n.ChipH,n.Gap)local bN,
bO=a8(bL,'-')local bP,bQ=a8(bL,'')local bR,bS=a8(bL,'+')local bT=function(bT)
local bU=bK+2+n.ChipGap local bV=bU+bT+n.ChipGap bN.Position=i(0,0)bP.Position=
i(bU,0)bR.Position=i(bV,0)bL.Size=i(bV+bK,bK)bM.Width=bV+bK+2 bc(bD)end local bU
=function(bU,bV)bU.Size=i(bK,bK)local bW=function()bV.Position=i(k((bK-math.
ceil(bV.TextBounds.X))/2),bV.Position.Y.Offset)end bV:GetPropertyChangedSignal
'TextBounds':Connect(bW)bW()local bX=al('TextButton',{Size=h(1,0,1,0),ZIndex=2},
bU)a0(bU,'Element',nil,nil,bX)return bX end local bV,bW=bU(bN,bO),bU(bR,bS)local
bX,bY=a9(bP,bQ,32,bT)function bJ:Set(bZ,b_)bZ=tonumber(bZ)if not bZ or bZ~=bZ
then return end local b0=10^bH bZ=math.clamp(k(bZ*b0+0.5)/b0,bE,bF)local b1=bZ~=
bJ.Value bJ.Value=bZ ai(bQ,bJ.Display())if b1 and not b_ then aE(bJ,bZ)end end
local bZ=function(bZ)bJ:Set(bJ.Value+bZ*bG)end ba(bP,bQ,function()return a5(bJ.
Value,bH)end,function(b_)bJ:Set(b_)end,bX,bY)local b_=function(b_)bZ(b_)local b0
,b1=0,bw aM(nil,nil,function(b2,b3)b0+=b3 while b0>=b1 do bZ(b_)b1+=bx+(by-bx)*
aG((b0-bw)/bz)end end)end bV.InputBegan:Connect(function(b0)if aH(b0)then b_(-1)
end end)bW.InputBegan:Connect(function(b0)if aH(b0)then b_(1)end end)bC:
_onWheel(bD,function(b0,b1)if not bD.Visible or self.Collapsed==true or self.Tab
~=bC.CurrentTab or not aL(bL,b0,1)then return false end bZ(b1>0 and 1 or-1)
return true end)bJ:Set(bB.Default or 0,true)bm(self,bD,bJ,bB.Description)bh(self
,bJ,bB,bD)return bJ end local bB=function(bB)if bB==nil then return{}end if
type(bB)~='table'then return{bB}end local bC={}for bD,bE in bB do if type(bD)==
'number'then table.insert(bC,bE)elseif bE==true then table.insert(bC,bD)end end
return bC end local bC=function(bC,bD,bE)local bF={Options=bE.Options or{},Multi
=bE.Multi==true,Open=false,Value=nil,Callback=bE.Callback}if bF.Multi then bF.
Value={}for bG,bH in bB(bE.Default)do bF.Value[bH]=true end else bF.Value=bB(bE.
Default)[1]end local bG=al('TextButton',{Position=i(1,(bE.Y or 0)+1),Size=h(1,-2
,0,n.InputH-2),Radius=n.Radius,BackgroundTransparency=0},bD)a0(bG,'Element')au(
bG)local bH=al('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness
=1},bG)ae(bH,'Color',function()return bF.Open and v.Accent or v.Outline end)
local bI=an(bG,{Fg='InactiveText',TextSize=13,X=7,RowH=n.InputH-2,Right=28,
Truncate=Enum.TextTruncate.AtEnd})aX(bG,'chevron',14,'InactiveText','Element',{
AnchorPoint=g(1,0),Position=h(1,-5,0,5)})local bJ=al('TextButton',{Bg=
'Background',BackgroundTransparency=1,Radius=n.Radius,Visible=false,Size=i(10,0)
},bC.Dropdowns)local bK=al('UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.
Border,Thickness=1,Transparency=1},bJ)ae(bK,'Color','Outline')local bL=al(
'ScrollingFrame',{Size=h(1,0,1,0),ScrollBarThickness=0,CanvasSize=i(0,0)},bJ)
local bM,bN,bO={},0,false local bP=false local bQ=an(bJ,{Fg='InactiveText',Text=
bE.Empty or'No options',TextSize=13,X=9,RowH=n.ListRowH,Right=8,TextTransparency
=1})bF.Reveal=0 local bR=function(bR)if bF.Multi then return bF.Value[bR]==true
end return bF.Value==bR end local bS=function()if not bF.Multi then return bF.
Value and tostring(bF.Value)or'None'end local bS={}for bT,bU in bF.Options do if
bF.Value[bU]then table.insert(bS,tostring(bU))end end return#bS>0 and table.
concat(bS,', ')or'None'end local bT=function(bT)local bU=bF.Reveal bT.Button.
BackgroundTransparency=1-math.max(bT.Sel,bT.Hov)*bU bT.Bar.
BackgroundTransparency=1-bT.Sel*bU bT.Text.TextTransparency=1-bU end local bU=
function()local bU=bF.Reveal bJ.BackgroundTransparency=1-bU bK.Transparency=1-bU
bQ.TextTransparency=1-bU for bV,bW in bM do bT(bW)end end local bV=function(bV)
local bW=bV and'Fast'or false for bX,bY in bM do local bZ=bR(bY.Option)if bV
then H(bY,'Sel',bZ and 1 or 0,'Fast',{Step=function()bT(bY)end})else I(bY,'Sel',
bZ and 1 or 0)bT(bY)end J(bY.Text,'Position',i(bZ and 17 or 8,bY.TextY),bV,
'Smooth')af(bY.Text,bW)af(bY.Button,bW)end ai(bI,bS())end local bW=function()for
bW,bX in bM do bX.Button:Destroy()end bM={}local bW=#bF.Options bL.CanvasSize=i(
0,bW*n.ListRowH)bQ.Visible=bW==0 bP=not bJ.Visible if bP then ai(bI,bS())return
end for bX,bY in bF.Options do local bZ={Option=bY,Sel=0,Hov=0,Hovering=false}bZ
.Button=al('TextButton',{Bg=function()return bZ.Hovering and v.Inline or v.Tab
end,BackgroundTransparency=1,Position=i(0,(bX-1)*n.ListRowH),Size=h(1,0,0,n.
ListRowH),Radius=(bX==1 or bX==bW)and n.Radius or nil},bL)bZ.Bar=al('Frame',{Bg=
'Accent',BackgroundTransparency=1,Position=i(7,6),Size=i(2,12)},bZ.Button)bZ.
Text=an(bZ.Button,{Text=tostring(bY),X=8,TextSize=13,RowH=n.ListRowH,Right=18,
Truncate=Enum.TextTruncate.AtEnd,TextTransparency=1,Fg=function()return bR(bY)
and v.Text or v.InactiveText end})bZ.TextY=bZ.Text.Position.Y.Offset local b_=
function()bT(bZ)end aR(bZ.Button,function()bZ.Hovering=true af(bZ.Button)H(bZ,
'Hov',1,'Fast',{Step=b_})end,function()bZ.Hovering=false af(bZ.Button)H(bZ,'Hov'
,0,'Fast',{Step=b_})end)bZ.Button.MouseButton1Click:Connect(function()if bF.
Multi then bF.Value[bY]=not bF.Value[bY]or nil bV(true)aE(bF,bF.Value)else bF:
Set(bY)bF:Toggle(false)end end)table.insert(bM,bZ)end bV(false)end local bX=
function()bN=math.clamp(#bF.Options,1,bE.MaxRows or 10)*n.ListRowH end local bY=
function()local bY,bZ=bG.AbsolutePosition,bG.AbsoluteSize local b_=bC.Screen.
AbsolutePosition.Y+bC.Screen.AbsoluteSize.Y bO=bY.Y+bZ.Y+6+bN>b_-8 and bY.Y-6-bN
>bC.Screen.AbsolutePosition.Y+8 local b0=aK(g(bY.X,bO and bY.Y-6 or bY.Y+bZ.Y+6)
)bJ.AnchorPoint=bO and g(0,1)or g(0,0)bJ.Position=i(b0.X,b0.Y)end bF.Follow=bY
bF.Display=bS function bF:Toggle(bZ)if bZ==nil then bZ=not bF.Open end if bZ==bF
.Open then return end bF.Open=bZ af(bH)local b_=bG.AbsoluteSize.X if bZ then if
bC.OpenDropdown and bC.OpenDropdown~=bF then bC.OpenDropdown:Toggle(false)end bC
.OpenDropdown=bF bX()bY()bJ.Visible=true if bP then bW()end bJ.Size=i(b_,bN)H(bF
,'Reveal',1,'Fast',{Step=bU})local b0=not bF.Multi and table.find(bF.Options,bF.
Value)local b1=math.max(0,#bF.Options*n.ListRowH-bN)bL.CanvasPosition=g(0,b0 and
math.clamp(k((b0-1)*n.ListRowH-(bN-n.ListRowH)/2),0,b1)or 0)for b2,b3 in bM do
local b4=(b2-1)*n.ListRowH b3.Button.Position=i(0,b4+6)task.delay(math.min(b2,10
)*0.012,function()if b3.Button.Parent then J(b3.Button,'Position',i(0,b4),bF.
Open,'Smooth')end end)end else if bC.OpenDropdown==bF then bC.OpenDropdown=nil
end H(bF,'Reveal',0,'Fast',{Step=bU,Done=function()bJ.Visible=false end})end end
function bF:Set(bZ,b_)if bF.Multi then bF.Value={}for b0,b1 in bB(bZ)do bF.Value
[b1]=true end else bF.Value=bB(bZ)[1]end bV(true)if not b_ then aE(bF,bF.Value)
end end function bF:SetOptions(bZ)bF.Options=bZ bW()if bF.Open then bX()bJ.Size=
i(bG.AbsoluteSize.X,bN)end end bF.Input,bF.Panel=bG,bJ bG.Destroying:Once(
function()ac(bF)bJ:Destroy()end)bG.MouseButton1Click:Connect(function()if bC.
DropdownClosedBy==bG and os.clock()-bC.DropdownClosedAt<0.25 then return end bF:
Toggle()end)bW()return bF end function a3:Dropdown(bD)local bE=self:_item(n.
DropdownH,'Dropdown',bD.Name)an(bE.Frame,{Text=bD.Name,Truncate=Enum.
TextTruncate.AtEnd})bD.Y=n.DropdownH-n.InputH local bF=bC(self.Window,bE.Frame,
bD)bF.Item=bE bm(self,bE,bF,bD.Description)bh(self,bF,bD,bE)return bF end
function a3:Chips(bD)local bE,bF,bG=self.Window,self,bD.Name local bH=self:
_item(n.Row,'Chips',bG)local bI=bD.Multi~=false local bJ=bD.Stretch~=false local
bK={Item=bH,Multi=bI,Options=bD.Options or{},Callback=bD.Callback,Pills={}}local
bL,bM,bN=7,22,4 local bO=bG and bL+16+5 or bL local bP=al('Frame',{Bg='Inline',
Position=i(1,1),Size=h(1,-2,1,-2),Radius=n.Radius,Border='Outline'},bH.Frame)if
bG then an(bP,{Text=bG,X=bL,Y=bL-1,RowH=16,Right=bL,Truncate=Enum.TextTruncate.
AtEnd})end if bI then bK.Value={}for bQ,bR in bB(bD.Default)do bK.Value[bR]=true
end else bK.Value=bB(bD.Default)[1]end function bK:IsSelected(bQ)if bI then
return bK.Value[bQ]==true end return bK.Value==bQ end function bK.Display()local
bQ={}for bR,bS in bK.Options do if bK:IsSelected(bS)then table.insert(bQ,
tostring(bS))end end return#bQ>0 and table.concat(bQ,', ')or'None'end local bQ=
function(bQ,bR)af(bQ.Button,bR)af(bQ.Stroke,bR)af(bQ.Text,bR)end local bR=
function(bR)for bS,bT in bK.Pills do bQ(bT,bR and'Fast'or false)end end local bS
local bT=false local bU=function()if bT then return end bT=true task.defer(
function()bT=false if bP.Parent then bS(false)end end)end function bS(bV)local
bW=bq(bE,bH)-bL*2 local bX,bY,bZ={},0 for b_,b0 in bK.Pills do local b1=math.
ceil(b0.Text.TextBounds.X)+14 b0.Natural=b1 local b2=math.min(b1,bW)if not bZ or
(bY>0 and bY+bN+b2>bW)then bZ,bY={},0 table.insert(bX,bZ)end bY+=(bY>0 and bN or
0)+b2 table.insert(bZ,b0)end local b_=bO for b0,b1 in bX do local b2,b3={},0 for
b4,b5 in b1 do b2[b4]=math.min(b5.Natural,bW)b3+=b2[b4]end local b4=bJ and math.
max(0,bW-b3-bN*(#b1-1))or 0 local b5,b6=k(b4/#b1),b4%#b1 local b7=0 for b8,b9 in
b1 do local ca=b2[b8]+b5+((b8>#b1-b6)and 1 or 0)b9.Y=b_ b9.Button.
ClipsDescendants=b9.Natural>bW b9.Button.Size=i(ca-2,bM-2)local cb=b9.Natural-14
local cc=b9.Natural>bW and 6 or k((ca-2-cb)/2)b9.Text.Position=i(cc,b9.Text.
Position.Y.Offset)J(b9.Button,'Position',i(bL+b7+1,b_+1),bV,'Smooth')b7+=ca+bN
end if b0<#bX then b_+=bM+bN end end local b0=#bK.Pills>0 and b_+bM or bO-(bG
and 5 or 0)local b1=b0+bL+2 if b1~=bH.Height then bH.Height=b1 bH.Frame.Size=h(1
,0,0,b1)bF:Layout(bV)end end local bV=function(bV)local bW={Option=bV,Hover=
false,Y=0}bW.Button=al('TextButton',{Bg=function()local bX=bK:IsSelected(bV)and
v.Element:Lerp(v.Accent,0.14)or v.Element return bW.Hover and bX:Lerp(v.
HoveredElement,0.5)or bX end,Border=function()if bK:IsSelected(bV)then return v.
Accent end return bW.Hover and v.Outline:Lerp(v.InactiveText,0.35)or v.Outline
end,BackgroundTransparency=0,Radius=n.Radius,Size=i(20,bM-2),Position=i(bL+1,bO+
1)},bP)bW.Stroke=bW.Button:FindFirstChildOfClass'UIStroke'au(bW.Button)bW.Text=
an(bW.Button,{Text=tostring(bV),TextSize=12,X=6,W=1000,RowH=bM-2,Fg=function()if
bK:IsSelected(bV)then return v.Text end return bW.Hover and v.InactiveText:Lerp(
v.Text,0.45)or v.InactiveText end})bW.Text:GetPropertyChangedSignal'TextBounds':
Connect(bU)aR(bW.Button,function()bW.Hover=true bQ(bW,'Fast')end,function()bW.
Hover=false bQ(bW,'Fast')end)bW.Button.MouseButton1Click:Connect(function()if bI
then bK.Value[bV]=not bK.Value[bV]or nil elseif bK.Value==bV then return else bK
.Value=bV end bR(true)aE(bK,bK.Value)end)bW.Entry=setmetatable({Name=tostring(bV
),Kind='Option',Group=bG,Section=bF,Frame=bW.Button,Option=bV},{__index=function
(bX,bY)if bY=='Y'then return bH.Y+1+bW.Y end if bY=='Visible'then return bH.
Visible end return nil end})table.insert(bE.Index,bW.Entry)bE.FlagOwners[bW.
Entry]=bK return bW end local bW=function()for bW,bX in bK.Pills do local bY=
table.find(bE.Index,bX.Entry)if bY then table.remove(bE.Index,bY)end bE.
FlagOwners[bX.Entry]=nil bX.Button:Destroy()end bK.Pills={}for bW,bX in bK.
Options do table.insert(bK.Pills,bV(bX))end bR(false)end function bK:Set(bX,bY)
if bI then bK.Value={}for bZ,b_ in bB(bX)do bK.Value[b_]=true end else bK.Value=
bB(bX)[1]end bR(true)if not bY then aE(bK,bK.Value)end end function bK:
SetOptions(bX)bK.Options=bX or{}bW()bS(true)end bW()bS(false)table.insert(bE.
ResizeJobs,function()bS(false)end)bh(self,bK,bD,bH)return bK end function a3:
Button(bD)local bE=self:_item(n.ButtonH,'Button',bD.Name)local bF=self.Window
local bG=al('TextButton',{Position=i(1,1),Size=h(1,-2,0,n.ButtonH-2),Radius=n.
Radius,Border='Outline',BackgroundTransparency=0},bE.Frame)a0(bG,'Element',
'HoveredElement','Inline')au(bG)local bH={Item=bE,Instance=bG,Callback=bD.
Callback,Armed=false}local bI,bJ=ao(bG,bq(bF,bE),{Text=bD.Name,TextSize=13,RowH=
n.ButtonH-2,Fg=function()return bH.Armed and v.Accent or v.Text end})local bK=bD
.Confirm==true and'Confirm?'or bD.Confirm local bL=bD.ConfirmTime or 3 local bM=
bG:FindFirstChildOfClass'UIStroke'ae(bM,'Color',function()return bH.Armed and v.
Accent or v.Outline end)local bN,bO local bP=bq(bF,bE)local bQ=function()if not
bN then return end local bQ=bP-12 bN.Size=i(bQ,n.ButtonH-2)bO.Size=bN.Size local
bR=math.min(math.ceil(bO.TextBounds.X),bQ)bN.Position=i(k((bP-bR)/2),bN.Position
.Y.Offset)end local bR=function(bR)if not bN then bN=an(bG,{Text='',TextSize=13,
RowH=n.ButtonH-2,Fg='Accent'})bO=an(bG,{Text='',TextSize=13,RowH=n.ButtonH-2,
TextTransparency=1})_[bO]=true bO:GetPropertyChangedSignal'TextBounds':Connect(
bQ)end ai(bN,bR)ai(bO,(string.gsub(bR,'%d','0')))bQ()end table.insert(bF.
ResizeJobs,function()bP=bq(bF,bE)bJ(bP)bQ()end)local bS local function bT(bU)if
bH.Armed==bU then return end bH.Armed=bU if bS then C[bS]=nil bS=nil end bI.
Visible=not bU if bN then bN.Visible=bU end af(bM,'Fast')af(bI,'Fast')if not bU
then return end local bV,bW=bL local bX=function()local bX=('%s (%.1fs)'):
format(bK,math.ceil(math.max(bV,0)*10-1e-6)/10)if bX~=bW then bW=bX bR(bW)end
end bX()bS=function(bY)bV-=bY if bV<=0 then bT(false)else bX()end end C[bS]=true
V()end bH.Disarm=function()bT(false)end bG.Destroying:Once(function()if bS then
C[bS]=nil bS=nil end end)bG.MouseButton1Click:Connect(function()if bK and not bH
.Armed then bT(true)return end bT(false)az(bH.Callback)end)return bH end
function a3:Textbox(bD)local bE=self:_item(n.InputH,'Textbox',bD.Name or bD.
Placeholder)local bF=al('Frame',{Bg='Element',Position=i(1,1),Size=h(1,-2,0,n.
InputH-2),Radius=n.Radius,Border='Outline'},bE.Frame)au(bF)local bG=at(bF,{
Position=i(7,0),Size=h(1,-14,1,0),RowH=n.InputH-2,TextSize=13,Placeholder=bD.
Placeholder or bD.Name or'',Default=bD.Default})local bH=bG.Box local bI={Item=
bE,Instance=bH,Field=bG,Value=bH.Text,Callback=bD.Callback}function bI:Set(bJ,bK
)bH.Text=bJ bI.Value=bJ if not bK then aE(bI,bJ)end end local bJ=bF:
FindFirstChildOfClass'UIStroke'local bK=false ae(bJ,'Color',function()return bK
and v.Accent or v.Outline end)bH.Focused:Connect(function()bK=true af(bJ)end)bH.
FocusLost:Connect(function()if aq(bH)then return end bK=false af(bJ)bI:Set(bH.
Text)end)bh(self,bI,bD,bE)return bI end function a3:Listbox(bD)local bE=bD.
Height or 177 local bF=self:_item(bE,'Listbox',bD.Name,false)local bG=al(
'ScrollingFrame',{Bg='Inline',Position=i(1,1),Size=h(1,-2,0,bE-2),Radius=n.
Radius,Border='Outline',ScrollBarThickness=0,CanvasSize=i(0,0)},bF.Frame)local
bH={Options={},Value=nil,Item=bF,Callback=bD.Callback}aD(bH)local bI={}local bJ=
an(bG,{Fg='InactiveText',Text=bD.Empty or'Nothing here yet',TextSize=13,X=10,Y=2
,RowH=n.ListRowH,Right=8})local bK=function(bK)local bL=bK and'Fast'or false for
bM,bN in bI do local bO=bH.Value==bN.Option af(bN.Text,bL)J(bN.Text,'Position',
i(bO and 17 or 8,bN.TextY),bK,'Smooth')J(bN.Bar,'BackgroundTransparency',bO and
0 or 1,bK,'Fast')end end function bH:Set(bL,bM)bH.Value=bL bK(true)if not bM
then aE(bH,bL)end end function bH:SetOptions(bL)for bM,bN in bI do bN.Button:
Destroy()end bI,bH.Options={},bL for bM,bN in bL do local bO={Option=bN}bO.
Button=al('TextButton',{Bg='HoveredElement',BackgroundTransparency=1,Position=i(
2,2+(bM-1)*n.ListRowH),Size=h(1,-4,0,n.ListRowH),Radius=n.SmallRadius},bG)_[bO.
Button]=true bO.Bar=al('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(
6,6),Size=i(2,12)},bO.Button)bO.Text=an(bO.Button,{Text=bN,X=8,TextSize=13,RowH=
n.ListRowH,Right=18,Truncate=Enum.TextTruncate.AtEnd,Fg=function()return bH.
Value==bN and v.Text or v.InactiveText end})bO.TextY=bO.Text.Position.Y.Offset
aR(bO.Button,function()H(bO.Button,'BackgroundTransparency',0,'Fast')end,
function()H(bO.Button,'BackgroundTransparency',1,'Fast')end)bO.Button.
MouseButton1Click:Connect(function()bH:Set(bN)end)table.insert(bI,bO)end bG.
CanvasSize=i(0,4+#bL*n.ListRowH)bJ.Visible=#bL==0 bK(false)end bH:SetOptions(bD.
Options or{})return bH end function a3:Gallery(bD)local bE=self.Window local bF,
bG,bH=bD.Columns or 4,bD.CellHeight or 84,n.Gap local bI=bD.Height or(3*bG+2*bH)
local bJ=bG+bH local bK=(math.ceil(bI/bJ)+1)*bF local bL=self:_item(bI,'Gallery'
,bD.Name,false)local bM={Item=bL,Items={},Value=nil,Callback=bD.Callback}aD(bM)
local bN=al('ScrollingFrame',{Size=h(1,0,1,0),CanvasSize=i(0,0),ClipsDescendants
=true,ScrollingDirection=Enum.ScrollingDirection.Y},bL.Frame)bN.
ScrollBarThickness,bN.ScrollBarImageTransparency=3,0 ae(bN,
'ScrollBarImageColor3','Accent')local bO=al('Frame',{Position=i(1,1),Size=h(1,-8
,0,0)},bN)local bP=an(bL.Frame,{Fg='InactiveText',Text=bD.Empty or
'Nothing here yet',TextSize=13,X=10,Y=8,Right=8})local bQ={}local bR=function()
for bR,bS in bQ do af(bS.Button)af(bS.Stroke)af(bS.Name)end end for bS=1,bK do
local bT={Entry=nil,Hover=false}local bU=function()return bT.Entry~=nil and bT.
Entry.Key==bM.Value end bT.Button=al('TextButton',{Bg=function()return bT.Hover
and v.HoveredElement or v.Element end,Size=h(1/bF,-math.ceil(bH*(bF-1)/bF),0,bG)
,Radius=n.CardRadius,Visible=false},bO)bT.Stroke=al('UIStroke',{ApplyStrokeMode=
Enum.ApplyStrokeMode.Border,Thickness=1},bT.Button)ae(bT.Stroke,'Color',function
()return bU()and v.Accent or v.Outline end)bT.View=al('ViewportFrame',{Position=
i(4,9),Size=h(1,-8,1,-31)},bT.Button)bT.Name=an(bT.Button,{X=8,Y=bG-23,TextSize=
11,RowH=16,Right=6,Truncate=Enum.TextTruncate.AtEnd,Fg=function()return bU()and
v.Text or v.InactiveText end})bT.Tag=an(bT.Button,{Fg='Accent',X=6,Y=3,TextSize=
9,RowH=10,W=50,Weight=Enum.FontWeight.Bold,ZIndex=2})bT.Note=an(bT.Button,{Fg=
'InactiveText',X=6,Y=3,TextSize=9,RowH=10,Right=6,ZIndex=2})bT.Note.
TextXAlignment=Enum.TextXAlignment.Right bT.Bar=al('Frame',{
BackgroundTransparency=0,Position=h(0,8,1,-4),Size=h(1,-16,0,2),Radius=m},bT.
Button)aR(bT.Button,function()bT.Hover=true af(bT.Button)end,function()bT.Hover=
false af(bT.Button)end)bT.Button.MouseButton1Click:Connect(function()if bT.Entry
then bM:Set(bT.Entry.Key)end end)bQ[bS]=bT end local bS=function(bS,bT)bS.Entry=
bT bS.Button.Visible=bT~=nil for bU,bV in bS.View:GetChildren()do bV:Destroy()
end if not bT then return end ai(bS.Name,bT.Name or'')ai(bS.Tag,bT.Tag or'')ai(
bS.Note,bT.Note or'')bS.Bar.Visible=bT.Color~=nil if bT.Color then bS.Bar.
BackgroundColor3=bT.Color end if bT.Draw then local bU,bV=pcall(bT.Draw,bS.View)
if not bU then warn('gallery:',bV)end end af(bS.Stroke,false)af(bS.Name,false)
end local bT=function()local bT=math.max(0,math.floor(bN.CanvasPosition.Y/bJ))*
bF for bU=bT+1,bT+bK do local bV=bQ[(bU-1)%bK+1]local bW=bM.Items[bU]if bV.Entry
~=bW then bS(bV,bW)end if bW then local bX,bY=(bU-1)%bF,math.floor((bU-1)/bF)bV.
Button.Position=h(bX/bF,math.ceil(bX*bH/bF),0,bY*bJ)end end end bN:
GetPropertyChangedSignal'CanvasPosition':Connect(bT)bE:_onWheel(bL,function(bU)
if not bL.Visible or self.Collapsed==true or self.Tab~=bE.CurrentTab then return
false end if not aL(bN,bU)or not aL(self.Column.Scroll,bU)then return false end
return bN.CanvasSize.Y.Offset>bI end)function bM:SetItems(bU)bM.Items=bU for bV,
bW in bQ do bS(bW,nil)end local bV=math.ceil(#bU/bF)local bW=math.max(0,bV*bJ-bH
+2)bO.Size=h(1,-8,0,bW)bN.CanvasSize=i(0,bW)bN.CanvasPosition=g(0,0)bP.Visible=#
bU==0 bT()end function bM:SetSelected(bU)bM.Value=bU bR()end function bM:Set(bU,
bV)bM:SetSelected(bU)if not bV then aE(bM,bU)end end bM:SetItems{}return bM end
function a3:Paragraph(bD)if type(bD)=='string'then bD={Text=bD}end local bE,bF=
self,bD.Title local bG=self:_item(n.Row,'Paragraph',bF,false)local bH=bF and n.
Row+3 or 0 if bF then an(bG.Frame,{Text=bF,Truncate=Enum.TextTruncate.AtEnd})end
local bI=al('TextLabel',{Fg=bD.Color and function()return bD.Color end or
'InactiveText',TextSize=12,TextWrapped=true,Text=bD.Text or'',Position=i(0,bH),
Size=h(1,0,0,14)},bG.Frame)local bJ=bk(bI)local bK={Item=bG,Instance=bI}local bL
=function()local bL=math.ceil(bJ.TextBounds.Y)local bM=math.max(bH+bL,n.Row)bI.
Size=h(1,0,0,math.max(bL,14))if bM~=bG.Height then bG.Height=bM bG.Frame.Size=h(
1,0,0,bM)bE:Layout(false)end end bJ:GetPropertyChangedSignal'TextBounds':
Connect(bL)table.insert(self.Window.ResizeJobs,bL)bL()function bK:Set(bM)bl(bI,
bJ,bM)bL()end return bK end function a3:Segmented(bD)local bE,bF=self.Window,bD.
Name local bG=bF and n.DropdownH or n.InputH local bH=self:_item(bG,'Segmented',
bF)if bF then bH.Label=an(bH.Frame,{Text=bF,Truncate=Enum.TextTruncate.AtEnd})
end local bI=bG-n.InputH local bJ=n.InputH-2 local bK=al('Frame',{Bg='Element',
Position=i(1,bI+1),Size=h(1,-2,0,bJ),Radius=n.Radius,Border='Outline'},bH.Frame)
au(bK)local bL=al('Frame',{Bg=function()return v.Element:Lerp(v.Accent,0.22)end,
Border='Accent',Radius=n.SmallRadius,Position=i(3,3),Size=i(10,bJ-6),Visible=
false},bK)local bM={Item=bH,Options=bD.Options or{},Value=bB(bD.Default)[1],
Callback=bD.Callback,Segments={}}local bN=function()local bN,bO=bq(bE,bH),math.
max(#bM.Options,1)local bP,bQ={},{}for bR=1,bO do local bS=bM.Segments[bR]bP[bR]
=(bS and math.ceil(bS.Meter.TextBounds.X)or 0)+16 end local bR,bS=bN,bO local bT
=true while bT and bS>0 do bT=false local bU=bR/bS for bV=1,bO do if not bQ[bV]
and bP[bV]<=bU then bQ[bV],bR,bS,bT=bP[bV],bR-bP[bV],bS-1,true end end end local
bU={}for bV=1,bO do bU[bV]=bQ[bV]or bR/math.max(bS,1)end if bS==0 then local bV=
0 for bW=1,bO do bV=math.max(bV,bP[bW])end for bW=1,bO do bU[bW]=bV*bO<=bN and
bN/bO or bP[bW]+bR/bO end end return bU end local bO=function(bO,bP)local bQ=0
for bR=1,bP-1 do bQ+=bO[bR]end return k(bQ),k(bQ+bO[bP])end local bP=function(bP
)local bQ=bN()for bR,bS in bM.Segments do local bT,bU=bO(bQ,bR)bS.Button.
Position=i(bT,0)bS.Button.Size=i(bU-bT,bJ)bS.SetWidth(bU-bT)af(bS.Text,bP and
'Fast'or false)end local bR=table.find(bM.Options,bM.Value)if bR then local bS,
bT=bO(bQ,bR)local bU=not bL.Visible bL.Visible=true J(bL,'Position',i(bS+3,3),bP
and not bU,'Smooth')J(bL,'Size',i(bT-bS-6,bJ-6),bP and not bU,'Smooth')else bL.
Visible=false end end for bQ,bR in bM.Options do local bS={Option=bR,Hover=false
}bS.Button=al('TextButton',{Size=i(10,bJ),ZIndex=2},bK)bS.Text,bS.SetWidth=ao(bS
.Button,10,{Text=tostring(bR),TextSize=12,RowH=bJ,ZIndex=2,Fg=function()if bM.
Value==bR then return v.Text end return bS.Hover and v.InactiveText:Lerp(v.Text,
0.45)or v.InactiveText end})bS.Meter=an(bK,{Text=tostring(bR),TextSize=12,W=1000
,RowH=bJ,TextTransparency=1})bS.Meter:GetPropertyChangedSignal'TextBounds':
Connect(function()bP(false)end)aR(bS.Button,function()bS.Hover=true af(bS.Text)
end,function()bS.Hover=false af(bS.Text)end)bS.Button.MouseButton1Click:Connect(
function()if bM.Value==bR then return end bM:Set(bR)end)bM.Segments[bQ]=bS end
function bM:Set(bQ,bR)bM.Value=bB(bQ)[1]bP(true)if not bR then aE(bM,bM.Value)
end end function bM.Display()return bM.Value~=nil and tostring(bM.Value)or'None'
end bP(false)table.insert(bE.ResizeJobs,function()bP(false)end)bm(self,bH,bM,bD.
Description)bh(self,bM,bD,bH)return bM end function a3:PlayerDropdown(bD)local
bE=self.Window local bF=b.LocalPlayer local bG=function(bG)local bH={}for bI,bJ
in b:GetPlayers()do if bJ~=bG and not(bD.ExcludeSelf and bJ==bF)then table.
insert(bH,bJ.Name)end end table.sort(bH,function(bI,bJ)return string.lower(bI)<
string.lower(bJ)end)return bH end local bH=table.clone(bD)bH.Options=bG()bH.
Empty=bD.Empty or'No players'bH.DependsOn,bH.Tooltip=nil,nil local bI=self:
Dropdown(bH)local bJ=function(bJ)local bK=bG(bJ)bI:SetOptions(bK)if bI.Multi
then local bL,bM={},false for bN in bI.Value do if table.find(bK,bN)then table.
insert(bL,bN)else bM=true end end if bM then bI:Set(bL)end elseif bI.Value~=nil
and bJ and bI.Value==bJ.Name then bI:Set(nil)end end table.insert(bE.Connections
,b.PlayerAdded:Connect(function()bJ()end))table.insert(bE.Connections,b.
PlayerRemoving:Connect(function(bK)bJ(bK)end))local bK=function(bK)for bL,bM in
b:GetPlayers()do if bM.Name==bK then return bM end end return nil end function
bI:GetPlayer()if bI.Multi then local bL={}for bM in bI.Value do local bN=bK(bM)
if bN then table.insert(bL,bN)end end return bL end return bI.Value and bK(bI.
Value)or nil end return bI end local bD={Whitelist={Text='Whitelisted',Color=
Color3.fromRGB(96,200,120)},Target={Text='Target',Color=Color3.fromRGB(230,88,88
)}}local bE,bF=30,20 function a3:PlayerList(bG)local bH,bI=self.Window,b.
LocalPlayer local bJ=bG.Actions or{'Whitelist','Target','Spectate'}local bK={}
for bL,bM in bG.Momentary or{'Spectate'}do bK[bM]=true end local bL=bG.Search~=
false local bM,bN=bE,4 local bO=bG.Height or 6*bM+4 local bP=bL and n.InputH+bN
or 0 local bQ=bP+bO+bN local bR=bO local bS=self:_item(bP+bO+(#bJ>0 and bN+n.
ButtonH or 0),'PlayerList',bG.Name,false)local bT={Item=bS,Selected=nil,Tags={},
Value={},Callback=bG.Callback}local bU,bV,bW={},{},{}local bX=''local bY=8+bF+8
local bZ=function(bZ)local b_=bD[bZ]or{}local b0=bG.TagColors return b_.Text or
bZ,b0 and b0[bZ]or b_.Color end if bL then local b_=al('Frame',{Bg='Element',
Position=i(1,1),Size=h(1,-2,0,n.InputH-2),Radius=n.Radius,Border='Outline'},bS.
Frame)au(b_)local b0=at(b_,{Position=i(7,0),Size=h(1,-14,1,0),RowH=n.InputH-2,
TextSize=13,Placeholder=bG.Placeholder or'Search players'})local b1,b2=b_:
FindFirstChildOfClass'UIStroke',false ae(b1,'Color',function()return b2 and v.
Accent or v.Outline end)b0.Box.Focused:Connect(function()b2=true af(b1)end)b0.
Box.FocusLost:Connect(function()if aq(b0.Box)then return end b2=false af(b1)end)
bT.SearchBox=b0.Box b0.Box:GetPropertyChangedSignal'Text':Connect(function()bX=
string.lower(b0.Box.Text)bT:_arrange()end)end local b_=al('ScrollingFrame',{Bg=
'Inline',Position=i(1,bP+1),Size=h(1,-2,0,bO-2),Radius=n.Radius,Border='Outline'
,ScrollBarThickness=0,CanvasSize=i(0,0)},bS.Frame)local b0=an(b_,{Fg=
'InactiveText',Text=bG.Empty or'No players',TextSize=13,X=10,Y=2,RowH=n.ListRowH
,Right=8})bH:_onWheel(bS,function(b1)if not bS.Visible or self.Collapsed==true
or self.Tab~=bH.CurrentTab or not aL(b_,b1)then return false end return b_.
AbsoluteCanvasSize.Y>b_.AbsoluteWindowSize.Y+1 end)local b1=function(b1)return
bT.Tags[b1.UserId]end local b2=function(b2)local b3=bT.Selected local b4=b3 and
b1(b3)return b4~=nil and b4[b2]==true end local b3=function()for b3,b4 in bW do
af(b4.Text,'Fast')af(b4.Stroke,'Fast')end end local b4=function(b4,b5)for b6,b7
in{16,14}do local b8=bN*(#b4-1)for b9,ca in b4 do b8+=ca.Natural+b7 end if b8<=
b5 then local b9=b5-b8 local ca,cb=k(b9/#b4),b9%#b4 local cc={}for cd,ce in b4
do cc[cd]=ce.Natural+b7+ca+((cd>#b4-cb)and 1 or 0)end return cc end end return
nil end local b5=function()local b5,b6=bq(bH,bS),#bW if b6==0 then return end
for b7,b8 in bW do b8.Natural=math.ceil(b8.Meter.TextBounds.X)end local b7,b8,b9
={},{},0 for ca,cb in bW do local cc=cb.Natural+14 if#b8>0 and b9+bN+cc>b5 then
table.insert(b7,b8)b8,b9={},0 end b9+=(#b8>0 and bN or 0)+cc table.insert(b8,cb)
end table.insert(b7,b8)local ca=(#b7-1)*(n.ButtonH+bN)bR=bO-ca b_.Size=h(1,-2,0,
bR-2)for cb,cc in b7 do local cd=b4(cc,b5)local ce=bQ-ca+(cb-1)*(n.ButtonH+bN)
local cf=0 for cg,ch in cc do local ci=cd and cd[cg]or(k(cg*(b5+bN)/#cc)-bN-k((
cg-1)*(b5+bN)/#cc))ch.Button.Position=i(1+cf,ce+1)ch.Button.Size=i(ci-2,n.
ButtonH-2)ch.SetWidth(ci-2)cf+=ci+bN end end end local b6=function(b6)local b7=
b1(b6)if not b7 then return nil end local b8={}for b9,ca in bJ do if b7[ca]then
table.insert(b8,ca)end end for b9 in b7 do if not table.find(b8,b9)then table.
insert(b8,b9)end end if#b8==0 then return nil end local b9,ca=bZ(b8[1])return#b8
>1 and b9..' +'..(#b8-1)or b9,ca or v.Accent,b8[1]end local b7=function(b7)local
b8=bq(bH,bS)-4 b7.Button.Size=i(b8,bM)local b9=b7.TagText and math.ceil(b7.
TagMeter.TextBounds.X)or 0 local ca=b9>0 and b9+16 or 8 b7.Tag.Position=i(b8-8-
b9,b7.TagY)b7.Tag.Size=i(b9,bM)local cb=math.min(math.ceil(b7.NameMeter.
TextBounds.X),math.max(b8-bY-ca,0))b7.Name.Size=i(cb,bM)local cc=bY+cb+6 b7.
Handle.Position=i(cc,b7.HandleY)b7.Handle.Size=i(math.max(b8-ca-cc,0),bM)b7.
Handle.Visible=b8-ca-cc>=40 end local b8=function(b8,b9)local ca=bT.Selected==b8
.Player af(b8.Button,b9 and'Fast'or false)J(b8.Button,'BackgroundTransparency',(
ca or b8.Hover)and 0 or 1,b9,'Fast')J(b8.Bar,'BackgroundTransparency',ca and 0
or 1,b9,'Fast')end local b9=function(b9)local ca,cb=b6(b9.Player)b9.TagText,b9.
TagColor=ca,cb ai(b9.Tag,ca or'')ai(b9.TagMeter,ca or'')af(b9.Tag)b7(b9)end
local ca=function(ca)if bX==''then return true end return string.find(string.
lower(ca.DisplayName),bX,1,true)~=nil or string.find(string.lower(ca.Name),bX,1,
true)~=nil end function bT:_arrange()local cb,cc=2,0 for cd,ce in bV do local cf
=ca(ce.Player)ce.Button.Visible=cf if cf then ce.Button.Position=i(2,cb)cb+=bM
cc+=1 end b7(ce)end b_.CanvasSize=i(0,cb+2)b0.Visible=cc==0 ai(b0,#bV>0 and
'No matches'or(bG.Empty or'No players'))end local cb=function(cb)local cc={
Player=cb,Hover=false}cc.Button=al('TextButton',{Bg=function()return bT.Selected
==cb and v.HoveredElement:Lerp(v.Accent,0.18)or v.HoveredElement end,
BackgroundTransparency=1,Size=i(10,bM),Radius=n.SmallRadius},b_)_[cc.Button]=
true cc.Bar=al('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(2,k((bM-
14)/2)),Size=i(2,14)},cc.Button)cc.Avatar=al('ImageLabel',{Bg='Element',Position
=i(8,k((bM-bF)/2)),Size=i(bF,bF),Radius=m,Image=(
'rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48'):format(cb.UserId)},cc.Button)
cc.Name=an(cc.Button,{Text=cb.DisplayName,X=bY,TextSize=13,RowH=bM,Truncate=Enum
.TextTruncate.AtEnd})cc.Handle=an(cc.Button,{Text='@'..cb.Name,X=bY,TextSize=12,
RowH=bM,Fg='InactiveText',Truncate=Enum.TextTruncate.AtEnd})cc.Tag=an(cc.Button,
{Text='',X=0,TextSize=12,RowH=bM,W=10,Fg=function()return cc.TagColor or v.
InactiveText end})cc.NameMeter=an(cc.Button,{Text=cb.DisplayName,TextSize=13,W=
1000,RowH=bM,TextTransparency=1})cc.TagMeter=an(cc.Button,{Text='',TextSize=12,W
=1000,RowH=bM,TextTransparency=1})_[cc.NameMeter],_[cc.TagMeter]=true,true cc.
HandleY,cc.TagY=cc.Handle.Position.Y.Offset,cc.Tag.Position.Y.Offset cc.
NameMeter:GetPropertyChangedSignal'TextBounds':Connect(function()b7(cc)end)cc.
TagMeter:GetPropertyChangedSignal'TextBounds':Connect(function()b7(cc)end)aR(cc.
Button,function()cc.Hover=true b8(cc,true)end,function()cc.Hover=false b8(cc,
true)end)cc.Button.MouseButton1Click:Connect(function()bT:Select(bT.Selected~=cb
and cb or nil)end)b9(cc)b8(cc,false)return cc end local cc=function(cc,cd)local
ce={}for cf,cg in b:GetPlayers()do if cg~=cc and not(bG.ExcludeLocal~=false and
cg==bI)and(bG.Filter==nil or bG.Filter(cg))then ce[cg]=true end end for cf,cg in
bU do if cd or not ce[cf]then cg.Button:Destroy()bU[cf]=nil end end for cf in ce
do if not bU[cf]then bU[cf]=cb(cf)end end table.clear(bV)for cf,cg in bU do
table.insert(bV,cg)end table.sort(bV,function(cf,cg)local ch,ci=string.lower(cf.
Player.DisplayName),string.lower(cg.Player.DisplayName)if ch~=ci then return ch<
ci end return cf.Player.UserId<cg.Player.UserId end)if bT.Selected and not bU[bT
.Selected]then bT.Selected=nil b3()end for cf,cg in bV do b8(cg,false)end bT:
_arrange()end local cd=function(cd)for ce,cf in b:GetPlayers()do if cf.UserId==
cd then return cf end end return nil end local ce=function()local ce={}for cf,cg
in bT.Tags do ce[tostring(cf)]=table.clone(cg)end bT.Value=ce end local cf=
function(cf,cg,ch)local ci=bT.Tags[cf]if ch then if ci and ci[cg]then return
false end if not ci then ci={}bT.Tags[cf]=ci end ci[cg]=true else if not(ci and
ci[cg])then return false end ci[cg]=nil if next(ci)==nil then bT.Tags[cf]=nil
end end ce()for cj,ck in bV do if ck.Player.UserId==cf then b9(ck)end end b3()
return true end function bT:SetTag(cg,ch,ci,cj)local ck=type(cg)=='number'and cg
or cg.UserId if ci==nil then ci=true end ci=ci and true or false if not cf(ck,ch
,ci)then return false end if not cj then local cl=type(cg)=='table'and cg or cd(
ck)if cl then aE(bT,cl,ch,ci)end end return true end function bT:GetTagged(cg)
local ch={}for ci,cj in bV do local ck=b1(cj.Player)if ck and ck[cg]then table.
insert(ch,cj.Player)end end return ch end function bT:Select(cg)local ch=cg and
bU[cg]bT.Selected=ch and cg or nil for ci,cj in bV do b8(cj,true)end b3()if ch
and ch.Button.Visible then local ci,cj=ch.Button.Position.Y.Offset,bR-2 local ck
=b_.CanvasPosition.Y if ci<ck then b_.CanvasPosition=g(0,math.max(ci-2,0))elseif
ci+bM>ck+cj then b_.CanvasPosition=g(0,ci+bM-cj+2)end end az(bG.OnSelect,bT.
Selected)end function bT:Refresh()cc(nil,true)end function bT:Set(cg,ch)local ci
={}if type(cg)=='table'then for cj,ck in cg do local cl=tonumber(cj)if cl and
type(ck)=='table'then for cm,cn in ck do if cn==true then ci[cl]=ci[cl]or{}ci[cl
][cm]=true end end end end end local cj={}for ck,cl in bT.Tags do for cm in cl
do if not(ci[ck]and ci[ck][cm])then table.insert(cj,{ck,cm,false})end end end
for ck,cl in ci do for cm in cl do if not(bT.Tags[ck]and bT.Tags[ck][cm])then
table.insert(cj,{ck,cm,true})end end end for ck,cl in cj do bT:SetTag(cl[1],cl[2
],cl[3],ch)end end function bT.Display()local cg=0 for ch,ci in bT.Tags do for
cj in ci do cg+=1 end end return cg..' tagged'end for cg,ch in bJ do local ci={
Name=ch}ci.Button=al('TextButton',{Radius=n.Radius,Border='Outline',
BackgroundTransparency=0},bS.Frame)a0(ci.Button,'Element','HoveredElement',
'Inline')au(ci.Button)ci.Stroke=ci.Button:FindFirstChildOfClass'UIStroke'ae(ci.
Stroke,'Color',function()return not bK[ch]and b2(ch)and v.Accent or v.Outline
end)ci.Text,ci.SetWidth=ao(ci.Button,10,{Text=ch,TextSize=12,RowH=n.ButtonH-2,Fg
=function()if not bT.Selected then return v.InactiveText end return not bK[ch]
and b2(ch)and v.Accent or v.Text end})ci.Meter=an(ci.Button,{Text=ch,TextSize=12
,W=1000,RowH=n.ButtonH-2,TextTransparency=1})_[ci.Meter]=true ci.Meter:
GetPropertyChangedSignal'TextBounds':Connect(function()b5()end)ci.Button.
MouseButton1Click:Connect(function()local cj=bT.Selected if not cj then return
end if bK[ch]then aE(bT,cj,ch,true)else bT:SetTag(cj,ch,not b2(ch))end end)bW[cg
]=ci end table.insert(bH.Connections,b.PlayerAdded:Connect(function()cc()end))
table.insert(bH.Connections,b.PlayerRemoving:Connect(function(cg)cc(cg)end))
table.insert(bH.ResizeJobs,function()b5()for cg,ch in bV do b7(ch)end end)b5()
cc()bm(self,bS,bT,bG.Description)bh(self,bT,bG,bS)return bT end function a3:Row(
bG)bG=bG or{}local bH,bI=self,self.Window local bJ=self:_item(n.Row,'Row',nil,
false)local bK={Item=bJ,Cells={},Gap=bG.Gap or n.Gap+2}local bL=function(bL)
local bM={}for bN,bO in bK.Cells do if bO.Item and bO.Item.Visible then table.
insert(bM,bO)end end local bN=bH.Tab and bH.Tab.Wide and bI.ColumnW*2+n.Pad or
bI.ColumnW local bO,bP=bJ.CellWidth or bN-n.Pad*2,bK.Gap local bQ=(bO-bP*math.
max(#bM-1,0))/math.max(#bM,1)local bR=0 for bS,bT in bM do bR=math.max(bR,bT.
Item.Height)end for bS,bT in bM do local bU=k((bS-1)*(bQ+bP))local bV=bS==#bM
and bO or k((bS-1)*(bQ+bP)+bQ)local bW=bV-bU local bX=bT.Item.CellWidth~=bW bT.
Item.CellWidth=bW bT.Holder.Size=i(bW,bT.Item.Height)J(bT.Holder,'Position',i(bU
,bR-bT.Item.Height),bL and not bX)if bX then for bY,bZ in bT.Jobs do bZ()end end
end local bS=#bM>0 local bT=bS~=bJ.Visible or(bS and bR~=bJ.Height)bJ.Visible=bS
if bS then bJ.Height=bR bJ.Frame.Size=h(1,0,0,bR)end return bT end function bK:
Layout(bM)bL(bM)bH:Layout(bM)end local bM=function()local bM={Jobs={}}bM.Holder=
al('Frame',{Size=i(0,0)},bJ.Frame)bM.Proxy=setmetatable({_item=function(bN,bO,bP
,bQ,bR)local bS=al('Frame',{Size=h(1,0,0,bO)},bM.Holder)local bT=setmetatable({
Frame=bS,Height=bO,Kind=bP,Name=bQ,Section=bM.Proxy,Slots={},Visible=true,Row=bK
},{__index=function(bT,bU)if bU=='Y'then return bJ.Y+bM.Holder.Position.Y.Offset
end return nil end})bM.Item=bT if bQ and bR~=false then table.insert(bI.Index,bT
)end bK:Layout(false)return bT end,Layout=function(bN,bO)bK:Layout(bO)end},{
__index=bH,__newindex=bH})table.insert(bK.Cells,bM)return bM end setmetatable(bK
,{__index=function(bN,bO)local bP=a3[bO]if type(bP)~='function'or string.sub(bO,
1,1)=='_'then return nil end return function(bQ,...)local bR=bM()local bS=#bI.
ResizeJobs local bT=bP(bR.Proxy,...)for bU=bS+1,#bI.ResizeJobs do table.insert(
bR.Jobs,bI.ResizeJobs[bU])end if not bR.Item then bR.Holder:Destroy()table.
remove(bK.Cells,table.find(bK.Cells,bR))end bK:Layout(false)return bT end end})
table.insert(bI.ResizeJobs,function()bL(false)end)bJ.Visible=false bH:Layout(
false)return bK end local bG=function(bG)if type(bG)=='table'then return next(bG
)~=nil end return bG~=nil and bG~=false end local bH=function(bH,bI,bJ,bK)if
type(bI)=='function'then return bI end local bL=bB(bJ)return function()local bM=
type(bI)=='string'and bH.Flags[bI]or bI if type(bM)~='table'then return bK end
local bN=bM.Value if bJ==nil then return bG(bN)end for bO,bP in bL do if type(bN
)=='table'then if bN[bP]then return true end elseif bN==bP then return true end
end return false end end local bI=function(bI,bJ)return bH(bI,bJ.DependsOn,bJ.
DependsValue,true)end local bJ=function(bJ,bK,bL,bM)if bJ.Visible==bK then
return end bJ.Visible=bK bJ.Fader=bJ.Fader or aT(bJ.Frame)if bK then bJ.Frame.
Visible=true if bL then bJ.Fader:Show(nil,'Fast')end elseif bL then bJ.Fader:
Hide(function()if not bJ.Visible then bJ.Frame.Visible=false end end,'Fast')else
bJ.Frame.Visible=false end local bN=bJ.Section.Window if bK then bN:ClosePopup()
else bN:CloseFloating(true)end if not bM then bJ.Section:Layout(bL)end end local
bK=function(bK,bL,bM)local bN=bK.Window local bO={Item=bL,Check=bI(bN,bM)}
function bO:Evaluate()local bP,bQ=pcall(self.Check)return not bP or(bQ and true
or false)end function bO:Update(bP)bJ(self.Item,self:Evaluate(),true,bP)end
table.insert(bN.Dependents,bO)bJ(bL,bO:Evaluate(),false)end local bL=function(bL
,bM,bN)aR(bM.Frame,function()if not bM.Locked then bL:_showTip(bM,bN)end end,
function()bL:_hideTip(bM)end)end local bM=0.55 local bN=function(bN,bO)local bP=
(bO.LockManual or bO.LockCond)and true or false local bQ=bO.LockOverlay if bP==(
bO.Locked==true)and(bQ or not bP)then return end local bR=not bO.LockReady bO.
Locked=bP if bO.Object then bO.Object.Locked=bP end if bP then bN:CloseFloating(
true)bN:_hideTip()if not bQ then bQ=al('TextButton',{Name='Locked',Bg=
'Background',Size=h(1,0,1,0),ZIndex=40,Active=true,BackgroundTransparency=1},bO.
Frame)bO.LockOverlay=bQ aR(bQ,function()if bO.LockedReason and bO.LockedReason~=
''then bN:_showTip(bO,bO.LockedReason)end end,function()bN:_hideTip(bO)end)end
bQ.Visible=true J(bQ,'BackgroundTransparency',bM,not bR)elseif bQ then bN:
_hideTip(bO)H(bQ,'BackgroundTransparency',1,'Fast',{Done=function()if not bO.
Locked then bQ.Visible=false end end})end end local bO=function(bO,bP,bQ,bR)
local bS=bO.Window bP.Object=bQ bP.LockedReason=bR.LockedReason bP.LockManual=bR
.Locked==true function bQ:SetLocked(bT,bU)if bU~=nil then bP.LockedReason=bU end
bP.LockManual=bT and true or false bN(bS,bP)end if bR.LockedWhen~=nil then local
bT={Item=bP,Check=bH(bS,bR.LockedWhen,bR.LockedValue,false)}function bT:Evaluate
()local bU,bV=pcall(self.Check)return bU and bV and true or false end bS.Lockers
=bS.Lockers or{}table.insert(bS.Lockers,bT)bP.LockCond=bT:Evaluate()end bQ.
Locked=false bN(bS,bP)bP.LockReady=true end local bP=Color3.fromRGB(236,170,72)
local bQ='This could be detected, and might cause rubberbanding.'local bR=
function(bR)bR.Warned=true local bS=bR.Label or bR.Caption if not bS then return
end local bT=al('Frame',{Name='Warning',BackgroundTransparency=0,
BackgroundColor3=bP,Size=i(12,12),Radius=m},bR.Frame)al('TextLabel',{Fg=function
()return Color3.fromRGB(30,22,10)end,TextSize=10,Text='!',Weight=Enum.FontWeight
.Bold,TextXAlignment=Enum.TextXAlignment.Center,Size=h(1,0,1,0)},bT)local bU=0
local bV=function()local bV=bS.TextBounds.X if bV<=0 then local bW=bS.
AbsoluteSize.X bV=if bW>0 then math.min(bU,bW)else bU end bT.Visible=bV>0 bT.
Position=i(math.ceil(bV)+5,k((n.Row-12)/2))end local bW=function()task.spawn(
function()local bW,bX=pcall(function()local bW=Instance.new'GetTextBoundsParams'
bW.Text,bW.Font,bW.Size,bW.Width=bS.Text,bS.FontFace,bS.TextSize,1000 return
game:GetService'TextService':GetTextBoundsAsync(bW)end)if bW then bU=bX.X bV()
end end)end bS:GetPropertyChangedSignal'TextBounds':Connect(bV)bS:
GetPropertyChangedSignal'Text':Connect(bW)bS:GetPropertyChangedSignal'FontFace':
Connect(bW)bV()bW()if bR.Label then bc(bR)end end function a1:_unmet(bS)if bS==
nil or not self.Supports then return false end for bT,bU in if type(bS)=='table'
then bS else{bS}do if not self.Supports[bU]then return true end end return false
end function a1:_takeAway(bS,bT)bS.Absent,bT.Absent=true,true if type(bT.Value)
=='boolean'and bT.Set then bT:Set(false,true)function bT:Set()end end bS.Visible
=false bS.Frame.Visible=false bS.Section:Layout(false)end function a1:Prune()
local bS={}for bT=#self.Sections,1,-1 do local bU=self.Sections[bT]local bV=#bU.
Items>0 for bW,bX in bU.Items do if not bX.Absent then bV=false break end end if
bV then table.remove(self.Sections,bT)bU.Root.Visible=false local bW=bU.Column
table.remove(bW.Sections,table.find(bW.Sections,bU))bW:Layout(false)bS[bU.Tab]=
true end end for bT in bS do local bU=0 for bV,bW in bT.Columns do bU+=#bW.
Sections end if bU>0 then continue end bT.Button.Visible=false table.remove(self
.Tabs,table.find(self.Tabs,bT))for bV,bW in self.CategoryList do local bX=table.
find(bW.Tabs,bT)if bX then table.remove(bW.Tabs,bX)if#bW.Tabs==0 then bW.Label.
Visible=false table.remove(self.CategoryList,table.find(self.CategoryList,bW))
end break end end local bV=table.find(self.RootTabs,bT)if bV then table.remove(
self.RootTabs,bV)end if self.CurrentTab==bT then bT.Page.Visible=false bT.Page.
Parent=self.Park self.CurrentTab=nil if self.Tabs[1]then self:SelectTab(self.
Tabs[1],true)end end end if next(bS)then self:Relayout()end end for bS,bT in{
'Toggle','Label','Keybind','Colorpicker','Slider','RangeSlider','Number',
'Dropdown','Chips','Button','Textbox','Listbox','Paragraph','Segmented',
'PlayerDropdown','PlayerList','Divider'}do local bU=a3[bT]a3[bT]=function(bV,bW,
...)local bX=bU(bV,bW,...)local bY=type(bW)=='table'and type(bX)=='table'and bX.
Item if bY and(bV.Absent or bV.Window:_unmet(bW.Needs))then bV.Window:_takeAway(
bY,bX)elseif bY then local bZ=bW.Tooltip if bW.Warning then local b_=type(bW.
Warning)=='string'and bW.Warning or bQ bZ=bZ and(bZ..'\n\n'..b_)or b_ bR(bY)end
if bZ then bL(bV.Window,bY,bZ)end bV.Window:_track(bT,bV,bW,bX)if bW.DependsOn~=
nil then bK(bV,bY,bW)end bO(bV,bY,bX,bW)end return bX end end function a3:
_beginDrag()if self.Dropping then return end local bS,bT=self.Window,aJ()local
bU=bT-self.Root.AbsolutePosition local bV=self.Card:FindFirstChildOfClass
'UIStroke'local bW,bX,bY=false local bZ=function(bZ)return bZ.Scroll.
AbsolutePosition+g(0,self.Y-bZ.Scroll.CanvasPosition.Y)end local b_=function(b_)
local b0=self.Tab local b1,b2=b0.Columns[1],b0.Columns[2]local b3=b1 if b2 and
b_.X>=(b1.Scroll.AbsolutePosition.X+b1.Scroll.AbsoluteSize.X+b2.Scroll.
AbsolutePosition.X)/2 then b3=b2 end local b4=table.find(b3.Sections,self)local
b5=1 for b6,b7 in b3.Sections do if b7~=self then local b8=b3.Scroll.
AbsolutePosition.Y-b3.Scroll.CanvasPosition.Y+b7.Y+b7.TotalH/2 local b9=(b4 and
b6<b4)and-14 or 14 if b_.Y>b8+b9 then b5+=1 end end end return b3,b5 end local
b0=function()bW=true self.Dragging,self.PlacedY,self.PlacedH=true,nil,nil bS:
CloseFloating()local b0,b1=self.Root.AbsolutePosition,self.Root.AbsoluteSize
local b2=aK(b0)self.Root.Parent=bS.DragLayer self.Root.Size=i(b1.X,self.TotalH)
self.Root.Position=i(b2.X,b2.Y)af(bV)bX=al('Frame',{Bg='Accent',
BackgroundTransparency=0.92,Radius=n.CardRadius,Border='Accent',Position=i(b2.X,
b2.Y),Size=i(b1.X,self.TotalH),ZIndex=-1},bS.DragLayer)bY=aT(bX)bX.Visible=false
bY:Show(nil,'Fast')end local b1=function(b1)if not bW then if(b1-bT).Magnitude<5
then return end b0()end local b2=aK(b1-bU)J(self.Root,'Position',i(b2.X,b2.Y),
not S,'Follow')local b3,b4=b_(b1)local b5=table.find(b3.Sections,self)if b3~=
self.Column or b5~=b4 then local b6=self.Column table.remove(b6.Sections,table.
find(b6.Sections,self))table.insert(b3.Sections,math.min(b4,#b3.Sections+1),self
)self.Column=b3 if b6~=b3 then b6:Layout(true)end b3:Layout(true)end end local
b2=function(b2)if not bW then return end local b3=self.Column local b4=b3.Scroll
local b5,b6=b4.AbsolutePosition.Y,b4.AbsolutePosition.Y+b4.AbsoluteSize.Y if b2.
X>=b4.AbsolutePosition.X and b2.X<=b4.AbsolutePosition.X+b4.AbsoluteSize.X then
if b2.Y<b5+36 then b3:ScrollTo(b3.Target-8)elseif b2.Y>b6-36 then b3:ScrollTo(b3
.Target+8)end end local b7=aK(bZ(b3))H(bX,'Position',i(b7.X,b7.Y),'Smooth')end
aM(b1,function()if not bW then if self.Collapsible then self:SetCollapsed(not
self.Collapsed)end return end local b3=self.Column b3:Layout(true)self.Dragging=
false self.Dropping=true af(bV)local b4=aK(bZ(b3))local b5=bX bY:Hide(function()
b5:Destroy()end)H(self.Root,'Position',i(b4.X,b4.Y),'Smooth',{Done=function()
self.Dropping=false self.Root.Parent=b3.Scroll self.Root.Size=h(1,0,0,self.
TotalH)self.Root.Position=i(0,self.Y)end})end,b2)end local bS={}bS.Chain={{
'LowerTorso','HumanoidRootPart','RootRigAttachment'},{'UpperTorso','LowerTorso',
'WaistRigAttachment','Waist'},{'Head','UpperTorso','NeckRigAttachment','Neck'},{
'LeftUpperArm','UpperTorso','LeftShoulderRigAttachment','LeftShoulder'},{
'LeftLowerArm','LeftUpperArm','LeftElbowRigAttachment','LeftElbow'},{'LeftHand',
'LeftLowerArm','LeftWristRigAttachment','LeftWrist'},{'RightUpperArm',
'UpperTorso','RightShoulderRigAttachment','RightShoulder'},{'RightLowerArm',
'RightUpperArm','RightElbowRigAttachment','RightElbow'},{'RightHand',
'RightLowerArm','RightWristRigAttachment','RightWrist'},{'LeftUpperLeg',
'LowerTorso','LeftHipRigAttachment','LeftHip'},{'LeftLowerLeg','LeftUpperLeg',
'LeftKneeRigAttachment','LeftKnee'},{'LeftFoot','LeftLowerLeg',
'LeftAnkleRigAttachment','LeftAnkle'},{'RightUpperLeg','LowerTorso',
'RightHipRigAttachment','RightHip'},{'RightLowerLeg','RightUpperLeg',
'RightKneeRigAttachment','RightKnee'},{'RightFoot','RightLowerLeg',
'RightAnkleRigAttachment','RightAnkle'}}bS.Strip={'BasePart','JointInstance',
'WeldConstraint','LuaSourceContainer','Sound','ParticleEmitter','Beam','Trail',
'LayerCollector','Light','ProximityPrompt'}function bS.Copy(bT,bU)local bV,bW=
pcall(bT.Clone,bT)if not bV or not bW then return nil end for bX,bY in bW:
GetDescendants()do for bZ,b_ in bS.Strip do if bY:IsA(b_)then bY:Destroy()break
end end end pcall(function()local bX=game:GetService'CollectionService'local bY=
bW:GetDescendants()table.insert(bY,bW)for bZ,b_ in bY do for b0,b1 in bX:
GetTags(b_)do bX:RemoveTag(b_,b1)end end end)bW.Anchored=true bW.CFrame=bU
return bW end function bS.FromCharacter(bT)local bU=bT:FindFirstChild
'HumanoidRootPart'if not bU then return nil end local bV,bW,bX={HumanoidRootPart
=bU},{HumanoidRootPart=CFrame.new()},{}for bY,bZ in bS.Chain do local b_,b0,b1,
b2=bZ[1],bZ[2],bZ[3],bZ[4]local b3,b4=bT:FindFirstChild(b_),bV[b0]if not(b3 and
b3:IsA'BasePart'and b4)then return nil end local b5,b6=b4:FindFirstChild(b1),b3:
FindFirstChild(b1)local b7,b8 if b5 and b6 then b7,b8=b6.CFrame,b5.CFrame else
local b9=b3:FindFirstChildOfClass'Motor6D'if not b9 then return nil end b7,b8=b9
.C1,b9.C0 end bW[b_]=bW[b0]*b8*b7:Inverse()bV[b_]=b3 if b2 then bX[b2]=(bW[b_]*
b7).Position end end local bY={}local bZ={}local b_=bT:FindFirstChild'Equipped'
for b0,b1 in bT:GetDescendants()do if b1:IsA'JointInstance'or b1:IsA
'WeldConstraint'then local b2,b3=b1.Part0,b1.Part1 if b2 and b3 then bY[b2],bY[
b3]=bY[b2]or{},bY[b3]or{}table.insert(bY[b2],b3)table.insert(bY[b3],b2)end
elseif b1:IsA'BasePart'and not(b_ and b1:IsDescendantOf(b_))then table.insert(bZ
,b1)end end local b0,b1={},{}for b2,b3 in bV do b0[b3]=b2 table.insert(b1,b3)end
local b2=1 while b1[b2]do local b3=b1[b2]b2+=1 for b4,b5 in bY[b3]or{}do if not
b0[b5]then b0[b5]=b0[b3]table.insert(b1,b5)end end end local b3=Instance.new
'Model'for b4,b5 in bV do if b4~='HumanoidRootPart'then local b6=bS.Copy(b5,bW[
b4])if not b6 then b3:Destroy()return nil end b6.Parent=b3 end end for b4,b5 in
bZ do local b6=b0[b5]if b5==bV[b6]or b5.Transparency>=1 then continue end if not
b6 then local b7=math.huge for b8,b9 in bV do local ca=(b9.Position-b5.Position)
.Magnitude if ca<b7 then b6,b7=b8,ca end end end local b7=bS.Copy(b5,bW[b6]*bV[
b6].CFrame:ToObjectSpace(b5.CFrame))if b7 then b7.Parent=b3 end end for b4,b5 in
bT:GetChildren()do if b5:IsA'Clothing'or b5:IsA'ShirtGraphic'or b5:IsA
'BodyColors'then b5:Clone().Parent=b3 end end Instance.new'Humanoid'.Parent=b3
local b4={}for b5,b6 in bV do if b5~='HumanoidRootPart'then b4[b5]={CFrame=bW[b5
],Size=b6.Size}end end return{Model=b3,Limbs=b4,Joints=bX}end function bS.Dummy(
)local bT=Instance.new'Model'local bU,bV={},{}for bW,bX in{{'Head',0,1.5,1.2,1.2
},{'UpperTorso',0,0.1,2,1.6},{'LowerTorso',0,-0.9,2,0.4},{'LeftUpperArm',-1.5,
0.3,1,1.2},{'LeftLowerArm',-1.5,-0.8,1,1},{'LeftHand',-1.5,-1.5,1,0.4},{
'RightUpperArm',1.5,0.3,1,1.2},{'RightLowerArm',1.5,-0.8,1,1},{'RightHand',1.5,-
1.5,1,0.4},{'LeftUpperLeg',-0.5,-1.7,1,1.2},{'LeftLowerLeg',-0.5,-2.85,1,1.1},{
'LeftFoot',-0.5,-3.55,1,0.3},{'RightUpperLeg',0.5,-1.7,1,1.2},{'RightLowerLeg',
0.5,-2.85,1,1.1},{'RightFoot',0.5,-3.55,1,0.3}}do local bY=Instance.new'Part'bY.
Name=bX[1]bY.Size=Vector3.new(bX[4],bX[5],bX[1]=='Head'and 1.2 or 1)bY.CFrame=
CFrame.new(bX[2],bX[3],0)bY.Anchored=true bY.Color=Color3.fromRGB(163,162,165)if
bX[1]=='Head'then local bZ=Instance.new'SpecialMesh'bZ.MeshType=Enum.MeshType.
Head bZ.Scale=Vector3.new(1.25,1.25,1.25)bZ.Parent=bY end bY.Parent=bT bU[bX[1]
]={CFrame=bY.CFrame,Size=bY.Size}end for bW,bX in{Neck=Vector3.new(0,0.9,0),
Waist=Vector3.new(0,-0.7,0),LeftShoulder=Vector3.new(-1.2,0.6,0),LeftElbow=
Vector3.new(-1.5,-0.3,0),LeftWrist=Vector3.new(-1.5,-1.3,0),RightShoulder=
Vector3.new(1.2,0.6,0),RightElbow=Vector3.new(1.5,-0.3,0),RightWrist=Vector3.
new(1.5,-1.3,0),LeftHip=Vector3.new(-0.5,-1.1,0),LeftKnee=Vector3.new(-0.5,-2.3,
0),LeftAnkle=Vector3.new(-0.5,-3.4,0),RightHip=Vector3.new(0.5,-1.1,0),RightKnee
=Vector3.new(0.5,-2.3,0),RightAnkle=Vector3.new(0.5,-3.4,0)}do bV[bW]=bX end
return{Model=bT,Limbs=bU,Joints=bV}end function bS.Mark(bT)if not bT then return
''end local bU,bV=0,''for bW,bX in bT:GetDescendants()do if bX:IsA'BasePart'then
bU+=1 elseif bX:IsA'Shirt'then bV..=bX.ShirtTemplate elseif bX:IsA'Pants'then bV
..=bX.PantsTemplate end end return`{bU}{bV}`end function bS.Frame(bT,bU,bV,bW,bX
,bY,bZ,b_,b0)local b1,b2=math.huge,-math.huge local b3=function(b3,b4)local b5=
b3.Size/2 for b6=0,7 do b4(b3.CFrame*Vector3.new(b6%2==0 and b5.X or-b5.X,b6%4<2
and b5.Y or-b5.Y,b6<4 and b5.Z or-b5.Z))end end for b4,b5 in bT.Limbs do b3(b5,
function(b6)b1,b2=math.min(b1,b6.Y),math.max(b2,b6.Y)end)end local b4=(bV/2)/
math.tan(math.rad(bY/2))local b5=b4*(b2-b1)/bW/(b0 or 1)local b6=math.rad(15+(bZ
or 0))local b7=CFrame.Angles(0,math.pi-b6,0)*CFrame.Angles(math.rad(b_ or 0),0,0
)local b8=CFrame.new(0,(b2+b1)/2,0)*b7*Vector3.new(0,(bX-bV/2)*b5/b4,b5)local b9
=CFrame.new(b8)*b7 local ca=function(ca)local cb=b9:PointToObjectSpace(ca)local
cc=math.max(-cb.Z,0.1)return bU/2+cb.X*b4/cc,bV/2-cb.Y*b4/cc,b4/cc end local cb,
cc,cd,ce=math.huge,math.huge,-math.huge,-math.huge for cf,cg in bT.Limbs do b3(
cg,function(ch)local ci,cj=ca(ch)cb,cd=math.min(cb,ci),math.max(cd,ci)cc,ce=math
.min(cc,cj),math.max(ce,cj)end)end local cf={}for cg,ch in bT.Joints do local ci
,cj=ca(ch)cf[cg]={ci,cj}end for cg,ch in{'Head','LeftHand','RightHand',
'LeftFoot','RightFoot'}do local ci,cj=ca(bT.Limbs[ch].CFrame.Position)cf[ch]={ci
,cj}end local cg,ch,ci=ca(bT.Limbs.Head.CFrame.Position)return b9,{Left=math.
floor(cb)-1,Top=math.floor(cc)-1,Right=math.ceil(cd)+1,Bottom=math.ceil(ce)+1,
Points=cf,HeadX=cg,HeadY=ch,HeadRadius=bT.Limbs.Head.Size.Y/2*ci}end function a3
:EspPreview(bT)local bU,bV=self.Window,bT.Parts local bW,bX,bY,bZ=268,112,137,20
local b_=self:_item(bW,'EspPreview',bT.Name or'ESP Preview')local b0={Name='Top'
,Distance='Bottom',Item='Bottom',Health='Left',Flags='Right'}local b1={Top=true,
Bottom=true,Left=true,Right=true}local b2={Item=b_,Value=table.clone(b0),
Callback=bT.Callback,As='Enemy',Yaw=0,Pitch=0,Zoom=1}local b3=al('Frame',{Bg=
'Background',Position=i(1,1),Size=h(1,-2,1,-2),Radius=n.CardRadius,Border=
'Outline',ClipsDescendants=true},b_.Frame)local b4=al('TextButton',{Size=h(1,0,1
,0)},b3)local b5=an(b3,{Fg='InactiveText',Text='ESP is off',TextSize=11,X=8,Y=4,
RowH=14,W=120})an(b3,{Fg='InactiveText',Text='Drag to turn, scroll to zoom',
TextSize=10,X=8,Y=bW-20,RowH=14,W=180,ZIndex=9})local b6=function(b6,b7)local b8
=Instance.new(b6)b8.BorderSizePixel=0 b8.ZIndex=b7 b8.Parent=b3 return b8 end
local b7=function(b7,b8)local b9=Instance.new'UIStroke'b9.ApplyStrokeMode=Enum.
ApplyStrokeMode.Border b9.Color=b8 or Color3.new(0,0,0)b9.Thickness=1 b9.Parent=
b7 return b9 end local b8=function(b8)return math.floor(b8+0.5)end local b9=
function(b9,ca,cb,cc,cd)b9.Position=i(b8(ca),b8(cb))b9.Size=i(b8(cc),b8(cd))end
local ca=function(ca,cb,cc,cd,ce)local cf,cg=cd-cb,ce-cc ca.AnchorPoint=g(0.5,
0.5)b9(ca,(cb+cd)/2,(cc+ce)/2,math.sqrt(cf*cf+cg*cg),1)ca.Rotation=math.deg(math
.atan2(cg,cf))end local cb=b6('ViewportFrame',1)cb.BackgroundTransparency=1 cb.
Ambient=Color3.fromRGB(175,175,175)cb.LightColor=Color3.new(1,1,1)cb.
LightDirection=Vector3.new(0.4,-0.6,1)local cc=Instance.new'Camera'cc.
FieldOfView=bZ cc.Parent=cb cb.CurrentCamera=cc local cd=Instance.new
'WorldModel'cd.Parent=cb local ce,cf local cg=true local ch,ci=0 local cj=
function(cj,ck,cl,cm)local cn=Instance.new'UIGradient'cn.Transparency=
NumberSequence.new(ck,cl)cn.Rotation=cm cn.Parent=cj end local ck=b6('Frame',2)
cj(ck,0.98,0.66,90)local cl=b6('Frame',3)cj(cl,0.85,0,0)local cm,cn={},{}for co=
1,8 do cm[co]=b6('Frame',5)b7(cm[co])cn[co]=b6('Frame',4)cn[co].
BackgroundTransparency=0.78 end local co={}for cp,cq in{{'Head','Neck'},{'Neck',
'Waist'},{'Neck','LeftShoulder'},{'LeftShoulder','LeftElbow'},{'LeftElbow',
'LeftWrist'},{'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{'RightShoulder',
'RightElbow'},{'RightElbow','RightWrist'},{'RightWrist','RightHand'},{'Waist',
'LeftHip'},{'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'},{'LeftAnkle',
'LeftFoot'},{'Waist','RightHip'},{'RightHip','RightKnee'},{'RightKnee',
'RightAnkle'},{'RightAnkle','RightFoot'}}do local cr=b6('Frame',3)cr.
BackgroundColor3=Color3.new(0,0,0)table.insert(co,{From=cq[1],To=cq[2],Frame=b6(
'Frame',4),Under=cr})end local cp=function()local cp if bT.Subject then cp=bT.
Subject()else cp=b.LocalPlayer.Character end local cq=bS.Mark(cp)if ce and ce.
Character==cp and cq==cf then return end cf=cq local cr,cs=false if cp then cr,
cs=pcall(bS.FromCharacter,cp)end cs=(cr and cs)or bS.Dummy()cs.Character=cp if
ce then ce.Model:Destroy()end ce=cs ce.Model.Parent=cd ci=nil cg=true end local
cq=b6('Frame',6)cq.BackgroundTransparency=1 al('UICorner',{CornerRadius=UDim.
new(0.5,0)},cq)local cr=b7(cq)local cs=b6('Frame',6)local ct=b6('TextLabel',6)ct
.BackgroundTransparency=1 ct.Text,ct.TextSize=utf8.char(9664),14 b9(ct,6,bW/2-8,
16,16)local cu=b6('Frame',6)cu.BackgroundColor3=Color3.new(0,0,0)local cv=b6(
'Frame',7)cv.BackgroundColor3=Color3.new(1,1,1)local cw=Instance.new'UIGradient'
cw.Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(255,40,40)
),ColorSequenceKeypoint.new(0.7692307692307692,Color3.fromRGB(255,220,40)),
ColorSequenceKeypoint.new(1,Color3.fromRGB(197,230,46))}cw.Parent=cv local cx=
b6('TextLabel',8)cx.BackgroundTransparency=1 cx.Text='65'local cy=function(cy)
local cz=b6('TextButton',cy)cz.BackgroundTransparency=1 cz.AutoButtonColor=false
cz.Text=''return cz end local cz={Name=cy(8),Distance=cy(8),Item=cy(8),Flags=cy(
8),Health=cy(9)}local cA={'Name','Distance','Item','Flags'}local cB local cC=0
local cD={}local cE=function(cE)return cE~=nil and cE.Value==true end local cF=
function()cC=bq(bU,b_)if not ci or ch~=cC then local cF cF,ci=bS.Frame(ce,cC,bW-
2,bX,bY,bZ,b2.Yaw,b2.Pitch,b2.Zoom)cc.CFrame=cF cb.Size=i(cC,bW-2)ch=cC end
local cF=math.floor(cC/2)local cG,cH,cI,cJ=ci.Left,ci.Right,ci.Top,ci.Bottom
local cK,cL=ci.HeadX,ci.HeadY local cM=cB or b2.Value table.clear(cD)local cN=(
bV.Info and bV.Info.Value)or{}local cO,cP=b2.As=='Squad',b2.As=='Aiming'and cE(
bV.Warning)local cQ if cP then cQ=bV.Warning.Color.Value elseif b2.As=='Visible'
and cE(bV.Visible)then cQ=bV.Visible.Color.Value end local cR=function(cR,cS)if
cO and bV.SquadColor then return bV.SquadColor.Value end if cQ and not cS then
return cQ end return cR.Color.Value end local cS=function(cS,cT,cU,cV,cW,cX)if
cT then table.insert(cD,{cS,cU,cV,cW,cX})end end b5.Visible=not cE(bV.Enabled)
local cT=cE(bV.Snapline)cl.Visible=cT if cT then cl.BackgroundColor3=cR(bV.
Snapline)ca(cl,cF,bW,cF,cJ)cS(bV.Snapline,true,cF,bW,cF,cJ)end cT=cE(bV.Box)
local cU=bV.Glow==nil or bV.Glow.Value==true local cV=bV.Outline==nil or bV.
Outline.Value==true ck.Visible=cT and bV.BoxFill~=nil and bV.BoxFill.Value==true
local cW=bV.BoxStyle~=nil and bV.BoxStyle.Value=='Corners'for cX,cY in cm do cY.
Visible=cT and(cW or cX<=4)cn[cX].Visible=cY.Visible and cU end if cT then local
cX=cR(bV.Box)ck.BackgroundColor3,ck.BackgroundTransparency=cX,0 b9(ck,cG,cI,cH-
cG,cJ-cI)for cY,cZ in cm do cZ.BackgroundColor3=cX end if cW then local cY=math.
floor(math.min(cH-cG,cJ-cI)*0.25)b9(cm[1],cG,cI,cY,1)b9(cm[2],cG,cI,1,cY)b9(cm[3
],cH-cY,cI,cY,1)b9(cm[4],cH,cI,1,cY)b9(cm[5],cG,cJ,cY,1)b9(cm[6],cG,cJ-cY,1,cY)
b9(cm[7],cH-cY,cJ,cY+1,1)b9(cm[8],cH,cJ-cY,1,cY)else b9(cm[1],cG,cI,cH-cG,1)b9(
cm[2],cG,cJ,cH-cG+1,1)b9(cm[3],cG,cI,1,cJ-cI)b9(cm[4],cH,cI,1,cJ-cI)end for cY,
cZ in cm do local c_,c0=cZ.Position,cZ.Size cn[cY].BackgroundColor3=cX b9(cn[cY]
,c_.X.Offset-2,c_.Y.Offset-2,c0.X.Offset+4,c0.Y.Offset+4)end cS(bV.Box,true,cG,
cI,cH,cI)cS(bV.Box,true,cG,cJ,cH,cJ)cS(bV.Box,true,cG,cI,cG,cJ)cS(bV.Box,true,cH
,cI,cH,cJ)end cT=cE(bV.Skeleton)for cX,cY in co do cY.Frame.Visible=cT cY.Under.
Visible=cT and cV if cT then local cZ,c_=ci.Points[cY.From],ci.Points[cY.To]
local c0,c1,c2,c3=cZ[1],cZ[2],c_[1],c_[2]cY.Frame.BackgroundColor3=cR(bV.
Skeleton)ca(cY.Frame,c0,c1,c2,c3)ca(cY.Under,c0,c1,c2,c3)cY.Under.Size=cY.Under.
Size+i(0,2)cS(bV.Skeleton,true,c0,c1,c2,c3)end end cT=cE(bV.HeadDot)cq.Visible=
cT if cT then cr.Color=cR(bV.HeadDot,true)local cX=ci.HeadRadius b9(cq,cK-cX,cL-
cX,cX*2,cX*2)cS(bV.HeadDot,true,cK-cX,cL,cK+cX,cL)end cT=cE(bV.Look)cs.Visible=
cT if cT then cs.BackgroundColor3=cR(bV.Look,true)ca(cs,cK,cL,cK+36,cL+8)cS(bV.
Look,true,cK,cL,cK+36,cL+8)end cT=cE(bV.Arrow)ct.Visible=cT if cT then ct.
TextColor3=cR(bV.Arrow,not cP)cS(bV.Arrow,true,8,bW/2,20,bW/2)end local cX=({
Small=11,Medium=12,Large=14})[bV.TextSize and bV.TextSize.Value or'Medium']or 12
local cY=bV.Font and bV.Font.Value or'Plex'local cZ=if cY=='UI'then
'SourceSansPro'elseif cY=='System'then'Arial'else'Inconsolata'local c_=Font.new(
`rbxasset://fonts/families/{cZ}.json`)local c0=function(c0,c1,c2,c3)c0.FontFace=
c_ c0.TextSize=c3 c0.Text=c1 c0.TextColor3=c2 c0.TextStrokeColor3=Color3.new(0,0
,0)c0.TextStrokeTransparency=cV and 0.2 or 1 end local c1=cN['Health Bar']==true
local c2=cM.Health local c3=c2=='Left'or c2=='Right'for c4,c5 in{cu,cv,cx,cz.
Health}do c5.Visible=c1 end local c4={Top=0,Bottom=0,Left=0,Right=0}if c1 then
c0(cx,'65',Color3.new(1,1,1),cX-1)local c5,c6=cJ-cI,cH-cG cx.TextXAlignment=Enum
.TextXAlignment.Center if c3 then c4[c2]=25 local c7=if c2=='Left'then cG-7 else
cH+3 b9(cu,c7,cI-1,4,c5+2)local c8=b8(c5*0.65)b9(cv,c7+1,cJ-c8,2,c8)cw.Rotation=
-90 b9(cx,if c2=='Left'then c7-17 else c7+5,cJ-c8-cX/2,16,cX)b9(cz.Health,if c2
=='Left'then c7-18 else c7-4,cI-1,26,c5+2)else c4[c2]=7 local c7=if c2=='Top'
then cI-7 else cJ+3 b9(cu,cG-1,c7,c6+2,4)b9(cv,cG,c7+1,b8(c6*0.65),2)cw.Rotation
=0 b9(cx,cH+3,c7-cX/2+2,16,cX)b9(cz.Health,cG-1,c7-4,c6+2,12)end end local c5=bT
.Words or{}local c6={Name={cE(bV.Name),c5.Name or'PlayerName',cE(bV.Name)and cR(
bV.Name,true)or nil,cX},Distance={cN.Distance==true,'128 studs',Color3.new(1,1,1
),cX},Item={cN['Held Item']==true or cN.Attachments==true,c5.Item or(cN.
Attachments and'M4A1 [ACOG]'or'M4A1'),Color3.fromRGB(210,210,210),cX},Flags={cE(
bV.Flags)or cP,'',Color3.new(1,1,1),cX-2}}local c7={}if cP then table.insert(c7,
'AIMING')end if cE(bV.Flags)and c5.Flags then table.insert(c7,c5.Flags)elseif
cE(bV.Flags)then table.insert(c7,'RELOAD')table.insert(c7,'AIM')table.insert(c7,
'CROUCH')table.insert(c7,'LIGHT')table.insert(c7,'INVENTORY')end c6.Flags[2]=
table.concat(c7,'\n')if cP and not cE(bV.Flags)then c6.Flags[3]=bV.Warning.Color
.Value end local c8={Top={},Bottom={},Left={},Right={}}for c9,da in cA do local
db=c6[da]local dc=cz[da]dc.Visible=db[1]==true if db[1]then local dd,de=0,0 for
df in string.gmatch(db[2],'[^\n]+')do dd+=1 de=math.max(de,#df)end c0(dc,db[2],
db[3],db[4])table.insert(c8[cM[da] ],{Inst=dc,W=math.ceil(de*db[4]*0.65)+6,H=dd*
db[4]})end end for c9,da in c8 do local db=0 for dc,dd in da do db+=dd.H end
local dc=if c9=='Top'then cI-3-c4.Top-db elseif c9=='Bottom'then cJ+2+c4.Bottom
else cI-2 for dd,de in da do local df,dg=cF-de.W/2,Enum.TextXAlignment.Center if
c9=='Left'then df,dg=cG-4-c4.Left-de.W,Enum.TextXAlignment.Right elseif c9==
'Right'then df,dg=cH+4+c4.Right,Enum.TextXAlignment.Left end de.Inst.
TextXAlignment=dg de.Inst.TextYAlignment=Enum.TextYAlignment.Top b9(de.Inst,df,
dc,de.W,de.H+4)dc+=de.H end end if b2.OnDraw then az(b2.OnDraw)end end function
b2:Set(cG,cH)local cI=table.clone(b0)if type(cG)=='table'then for cJ,cK in cG do
if b0[cJ]and b1[cK]then cI[cJ]=cK end end end b2.Value=cI if cG==nil then b2:
SetView(0,0,1)end cg=true if not cH then aE(b2,cI)end end function b2:SetView(cG
,cH,cI)b2.Yaw,b2.Pitch,b2.Zoom=cG%360,math.clamp(cH,-60,60),math.clamp(cI,0.5,3)
ci=nil cg=true end function b2:SetAs(cG)b2.As=cG cg=true end local cG=function(
cG,cH)local cI,cJ=6 for cK,cL in cD do local cM,cN,cO,cP,cQ=table.unpack(cL)
local cR,cS=cP-cN,cQ-cO local cT=math.clamp(((cG-cN)*cR+(cH-cO)*cS)/math.max(cR*
cR+cS*cS,1),0,1)local cU=math.sqrt((cG-cN-cR*cT)^2+(cH-cO-cS*cT)^2)if cU<cI then
cJ,cI=cM,cU end end return cJ end local cH=function(cH)if cH and cH.Color then
bU:OpenPicker(b3,cH.Color)end end b4.InputBegan:Connect(function(cI)if not aH(cI
)then return end local cJ,cK=aJ(),false local cL,cM=b2.Yaw,b2.Pitch aM(function(
cN)cK=cK or(cN-cJ).Magnitude>4 if cK then b2:SetView(cL+(cN.X-cJ.X)*0.8,cM-(cN.Y
-cJ.Y)*0.5,b2.Zoom)end end,function()if not cK then local cN=cJ-b3.
AbsolutePosition cH(cG(cN.X,cN.Y))end end)end)bU:_onWheel(b_,function(cI,cJ)if
not b_.Visible or self.Collapsed==true or self.Tab~=bU.CurrentTab then return
false end if not aL(b3,cI)or not aL(self.Column.Scroll,cI)then return false end
b2:SetView(b2.Yaw,b2.Pitch,b2.Zoom*(if cJ>0 then 1.15 else 0.8695652173913044))
return true end)for cI,cJ in cz do cJ.InputBegan:Connect(function(cK)if not aH(
cK)then return end local cL,cM=aJ(),false local cN=function(cN)local cO=cN.X-b3.
AbsolutePosition.X-(ci.Left+ci.Right)/2 local cP=cN.Y-b3.AbsolutePosition.Y-(ci.
Top+ci.Bottom)/2 cO,cP=cO/((ci.Right-ci.Left)/2),cP/((ci.Bottom-ci.Top)/2)if
math.abs(cO)>math.abs(cP)then return cO<0 and'Left'or'Right'end return cP<0 and
'Top'or'Bottom'end aM(function(cO)cM=cM or(cO-cL).Magnitude>4 if not cM then
return end local cP=cN(cO)if not cB or cB[cI]~=cP then cB=table.clone(b2.Value)
cB[cI]=cP cg=true end end,function()if cB then local cO=cB cB=nil b2:Set(cO)
elseif not cM and cI=='Name'then cH(bV.Name)end end)end)end local cI,cJ,cK='',0,
math.huge local cL={}for cM,cN in{'Enabled','Box','BoxStyle','BoxFill','Name',
'Info','Skeleton','HeadDot','Look','Snapline','Arrow','Flags','Warning',
'Visible','SquadColor','Font','TextSize','Outline','Glow'}do if bV[cN]then table
.insert(cL,bV[cN])end end local cM=function()local cM={tostring(bq(bU,b_))}for
cN,cO in cL do local cP=cO.Value if type(cP)=='table'then for cQ,cR in cO.
Options do table.insert(cM,cP[cR]and'1'or'0')end else table.insert(cM,tostring(
cP))end if cO.Color then table.insert(cM,tostring(cO.Color.Value))end end return
table.concat(cM,',')end local cN=function(cN)cJ-=cN cK+=cN if not cg and cJ>0
then return end cJ=5E-2 if not bU.Visible or b_.Section.Tab.Page.Parent~=bU.
Pages then cK=math.huge return end if cK>=1 then cK=0 cp()end local cO=cM()if cg
or cO~=cI then cg,cI=false,cO cF()end end C[cN]=true b_.Frame.Destroying:Once(
function()C[cN]=nil end)bh(self,b2,bT,b_)return b2 end function a2:Section(bT)
local bU=self.Window local bV=self.Columns[bT.Side or 1]local bW=bT.Description
and n.HeaderDescH or n.HeaderH local bX=al('Frame',{Name=bT.Name,Size=h(1,0,0,bW
)},bV.Scroll)local bY=al('TextButton',{Size=h(1,0,0,bW-8)},bX)local bZ=false
local b_=function()return bZ and v.Text or v.InactiveText:Lerp(v.Text,0.35)end
local b0=aX(bY,bT.Icon or'cube',16,b_,'Tab')local b1=an(bY,{Text=bT.Name,X=27,
Right=bT.Collapsible and 20 or 0,Fg=b_,Truncate=Enum.TextTruncate.AtEnd})local
b2=bT.Collapsible and aX(bY,'chevron',12,b_,'Tab',{AnchorPoint=g(1,0),Position=
h(1,-3,0,2)})or nil local b3 if bT.Description then b3=al('TextLabel',{Fg=
'InactiveText',Text=bT.Description,TextSize=11,TextWrapped=true,Position=i(0,18)
,Size=h(1,0,0,14)},bY)end local b4 local b5=al('Frame',{Bg='Inline',Active=true,
Position=i(1,bW+1),Size=h(1,-2,0,0),Radius=n.CardRadius},bX)local b6=al(
'UIStroke',{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Thickness=1},b5)ae(b6,
'Color',function()return b4 and b4.Dragging and v.Accent or v.Outline end)local
b7=al('Frame',{Position=i(n.Pad-1,-1),Size=h(1,-(n.Pad-1)*2,1,2)},b5)b4=
setmetatable({Window=bU,Tab=self,Column=bV,Name=bT.Name,Root=bX,Card=b5,Body=b7,
Absent=bU:_unmet(bT.Needs),Items={},HeaderH=bW,TotalH=bW,CardH=0,Y=0,Dragging=
false,Dropping=false,Title=b1,Collapsible=bT.Collapsible==true,Collapsed=false,
Chevron=b2},a3)table.insert(bV.Sections,b4)table.insert(bU.Sections,b4)local b8=
function()b0.Update()af(b1)if b2 then b2.Update()end end aR(bY,function()bZ=true
b8()end,function()bZ=false b8()end)bY.MouseButton1Down:Connect(function()b4:
_beginDrag()end)if b4.Collapsible then b5.ClipsDescendants=true if bT.NoSave~=
true then local b9=self.Name..'/'..tostring(bT.Name)..'/Collapsed'b4.
CollapseFlag={Root=bX,Value=false,Set=function(ca,cb)b4:SetCollapsed(cb==true)
end}bU.Flags[b9]=b4.CollapseFlag end end b4:Layout(false)if bT.Collapsed then b4
:SetCollapsed(true,false)end if b3 then local b9=bk(b3)local ca=function()local
ca=math.max(math.ceil(b9.TextBounds.Y),14)b3.Size=h(1,0,0,ca)local cb=n.
HeaderDescH+ca-14 if cb~=b4.HeaderH then b4.HeaderH=cb bY.Size=h(1,0,0,cb-8)b5.
Position=i(1,cb+1)b4:Layout(false)end end b9:GetPropertyChangedSignal
'TextBounds':Connect(ca)table.insert(bU.ResizeJobs,ca)ca()end return b4 end
local bT=function(bT)local bU=false if typeof(gethui)=='function'then bU=pcall(
function()bT.Parent=gethui()end)end if not bU then bU=pcall(function()bT.Parent=
game:GetService'CoreGui'end)end if not bU or not bT.Parent then bT.Parent=b.
LocalPlayer:WaitForChild'PlayerGui'end end local bU=function(bU,bV)if bV~=0 then
bU.Position=bU.Position+UDim2.fromOffset(0,bV)end end local bV=function(bV)bV.
SidebarStart=bV.SidebarStart or bV.SidebarY bV.RootTabs=bV.RootTabs or{}bV.
CategoryList=bV.CategoryList or{}end function a1:_onWheel(bW,bX)self.
WheelTargets=self.WheelTargets or{}local bY=self.WheelTargets table.insert(bY,bX
)bW.Frame.Destroying:Once(function()local bZ=table.find(bY,bX)if bZ then table.
remove(bY,bZ)end end)end function a1:Relayout()bV(self)local bW=self.
SidebarStart local bX,bY=false,false local bZ=function(bZ)bW+=bY and n.
CategoryToTab or n.TabPitch bY,bX=false,true local b_=bW-n.TabH/2 bU(bZ.Button,
b_-bZ.Y)bZ.Y=b_ end for b_,b0 in self.RootTabs do bZ(b0)end for b_,b0 in self.
CategoryList do local b1=bW+(bX and n.TabToCategory or 0)bU(b0.Label,b1-b0.Y)b0.
Y=b1 bW=b1 bY=true for b2,b3 in b0.Tabs do bZ(b3)end end self.SidebarY,self.
SidebarHasTabs,self.SidebarAfterCategory=bW,bX,bY if self.CurrentTab and self.
Indicator then J(self.Indicator,'Position',i(n.Pad+1,self.CurrentTab.Y+1),false,
'Soft')end if self.Holder and self.Height and self.Height<self:_minHeight()then
if self.Moved[self.Holder]then self:SetSize(self.Width,self:_minHeight())else
self:_applySize(self.Width,self:_minHeight())end end end function a1:Category(bW
)bV(self)for bX,bY in self.CategoryList do if bY.Name==bW then self.LastCategory
=bY return bY end end local bX={Name=bW,Y=0,Tabs={},Label=an(self.Sidebar,{Fg=
'InactiveText',Text=string.upper(bW),TextSize=10,Weight=Enum.FontWeight.Bold,X=
14,RowH=14,Y=-7,W=120})}table.insert(self.CategoryList,bX)self.LastCategory=bX
self:Relayout()return bX end function a1:Tab(bW)bV(self)local bX=bW.Category and
self:Category(bW.Category)or self.LastCategory local bY=setmetatable({Window=
self,Name=bW.Name,Category=bX and bX.Name or nil,Y=0},a2)bY.Wide=bW.Wide==true
local bZ=bY.Wide and self.ColumnW*2+n.Pad or self.ColumnW local b_=al(
'TextButton',{Position=i(n.Pad,bY.Y),Size=i(n.TabW,n.TabH),ZIndex=2},self.
Sidebar)bY.Button=b_ local b0=false local b1=function()return self.CurrentTab==
bY end local b2=function()return(b1()or b0)and v.Text or v.InactiveText end
local b3=function()return b1()and v.Element or v.Background end bY.Icon=aX(b_,bW
.Icon or'cube',14,b2,b3,{Position=i(12,6)})bY.Label=an(b_,{Text=bW.Name,X=36,
TextSize=13,RowH=n.TabH,Fg=b2,Right=6,Truncate=Enum.TextTruncate.AtEnd})bY.
LabelY=bY.Label.Position.Y.Offset bY.Page=al('Frame',{Name=bW.Name,Size=h(1,0,1,
0),Visible=false},self.Park)bY.Columns={}for b4=1,bY.Wide and 1 or 2 do local b5
=al('ScrollingFrame',{Position=i(n.Pad+(b4-1)*(self.ColumnW+n.Pad),0),Size=h(0,
bZ,1,0),ScrollBarThickness=0,CanvasSize=i(0,0),ScrollingEnabled=not c.
MouseEnabled,ClipsDescendants=true},bY.Page)local b6=setmetatable({Scroll=b5,
Sections={},Target=0,ContentH=0,Tab=bY,ShowTop=false,ShowBottom=false},a4)local
b7=function(b7,b8)local b9=al('Frame',{Bg='Tab',BackgroundTransparency=1,
Position=b7,Size=i(bZ,14),ZIndex=4},bY.Page)al('UIGradient',{Rotation=b8,
Transparency=NumberSequence.new(1,0)},b9)return b9 end local b8=n.Pad+(b4-1)*(
self.ColumnW+n.Pad)b6.FadeTop,b6.FadeBottom=b7(i(b8,0),270),b7(h(0,b8,1,-14),90)
table.insert(self.Columns,b6)bY.Columns[b4]=b6 end local b4=function()bY.Icon.
Update()af(bY.Label)H(bY.Label,'Position',i(b0 and not b1()and 38 or 36,bY.
LabelY),'Smooth')end bY.Paint=b4 aR(b_,function()b0=true b4()end,function()b0=
false b4()end)b_.MouseButton1Click:Connect(function()self:SelectTab(bY)end)table
.insert(self.Tabs,bY)table.insert(bX and bX.Tabs or self.RootTabs,bY)self:
Relayout()if not self.CurrentTab then self:SelectTab(bY,true)end return bY end
function a1:SelectTab(bW,bX)if self.CurrentTab==bW then return end local bY=self
.CurrentTab self.CurrentTab=bW self:CloseFloating()ai(self.PageTitle,bW.Name)if
bY then bY.Page.Visible=false bY.Page.Parent=self.Park bY.Paint()end bW.Page.
Parent=self.Pages bW.Page.Visible=true bW.Paint()self.Indicator.Visible=true J(
self.Indicator,'Position',i(n.Pad+1,bW.Y+1),not bX,'Soft')if not bX then self.
Veil.BackgroundTransparency=0 H(self.Veil,'BackgroundTransparency',1,'Soft')bW.
Page.Position=i(0,10)H(bW.Page,'Position',i(0,0),'Soft')end end function a1:
SetHotkeyActive(bW,bX)local bY=self.HotkeyEntries[bW]local bZ=bX and bW.Key~=nil
if bZ and not bY then local b_=al('Frame',{Bg='Background',Size=i(40,24),Radius=
n.FloatRadius,Border='Outline',Visible=false},self.Hotkeys)al('Frame',{Bg=
'Accent',Position=i(1,5),Size=i(2,14),Radius=n.SmallRadius},b_)local b0=an(b_,{
TextSize=12,X=n.Pad,W=1000,RowH=24,Weight=Enum.FontWeight.SemiBold})bY={Frame=b_
,Label=b0,Fader=aT(b_)}self.HotkeyEntries[bW]=bY table.insert(self.HotkeyOrder,
bW)b0:GetPropertyChangedSignal'TextBounds':Connect(function()b_.Size=i(math.
ceil(b0.TextBounds.X)+n.Pad*2,24)end)ai(b0,(bW.Name or'Key')..' - '..a7(bW.Key))
b_.Size=i(math.ceil(b0.TextBounds.X)+n.Pad*2,24)b_.Position=i(-14,33*#self.
HotkeyOrder+1)bY.Fader:Show()elseif bY and bZ then ai(bY.Label,(bW.Name or'Key')
..' - '..a7(bW.Key))return elseif bY then self.HotkeyEntries[bW]=nil table.
remove(self.HotkeyOrder,table.find(self.HotkeyOrder,bW))H(bY.Frame,'Position',i(
-14,bY.Frame.Position.Y.Offset),'Smooth')bY.Fader:Hide(function()bY.Frame:
Destroy()end)else return end for b_,b0 in self.HotkeyOrder do H(self.
HotkeyEntries[b0].Frame,'Position',i(1,33*b_+1),'Settle')end end function a1:
Notify(bW)if type(bW)=='string'then bW={Text=bW}end local bX=not bW.Color and(bW
.Icon or'check')self.NotifySpare=self.NotifySpare or{}local bY=bX and self.
NotifySpare[bX]local bZ=bY and table.remove(bY)if bZ then ai(bZ.Label,bW.Text or
'')local b_=B[bZ.Frame]if b_ and b_.Position then G(b_.Position)end else local
b_=al('Frame',{Bg='Background',Size=i(60,28),Radius=n.FloatRadius,Border=
'Outline',Visible=false},self.Notifications)aX(b_,bW.Icon or'check',14,function(
)return bW.Color or j(112,205,132)end,'Background',{Position=i(8,7)})local b0=
an(b_,{Text=bW.Text,TextSize=12,X=28,RowH=28,W=340,Truncate=Enum.TextTruncate.
AtEnd})bZ={Frame=b_,Label=b0,Fader=aT(b_)}b0:GetPropertyChangedSignal
'TextBounds':Connect(function()if bZ.Fit then bZ.Fit()end end)end local b_,b0=bZ
.Frame,bZ.Label local b1={Frame=b_,Fader=bZ.Fader}table.insert(self.NotifyStack,
1,b1)local b2=function()b_.Size=i(math.min(math.ceil(b0.TextBounds.X),340)+38,28
)if b1.Placed and not b1.Gone then self:_stackNotifications()end end bZ.Fit=b2
b2()function b1.Dismiss()if b1.Gone then return end b1.Gone=true table.remove(
self.NotifyStack,table.find(self.NotifyStack,b1))local b3=b_.Position H(b_,
'Position',i(b3.X.Offset,b3.Y.Offset+12),'Smooth')b1.Fader:Hide(function()local
b4=bX and(self.NotifySpare[bX]or{})if b4 and#b4<12 then self.NotifySpare[bX]=b4
table.insert(b4,bZ)else b_:Destroy()end end)self:_stackNotifications()end self:
_stackNotifications()b1.Fader:Show()if#self.NotifyStack>6 then self.NotifyStack[
#self.NotifyStack].Dismiss()end task.delay(bW.Duration or 3,b1.Dismiss)end
function a1:_notifyBottom()local bW=self.Screen.AbsoluteSize.Y-44-8-28 local bX=
self.NotifyLimit if bX then local bY,bZ=pcall(bX)if bY and type(bZ)=='number'
then bW=math.min(bW,k(bZ)-8-28)end end return bW end function a1:
_stackNotifications()local bW=self.Screen.AbsoluteSize if bW.X<=0 then return
end local bX=self:_notifyBottom()self.NotifyBottom=bX for bY,bZ in self.
NotifyStack do local b_=bZ.Frame local b0=k((bW.X-b_.Size.X.Offset)/2)local b1=
bX-(bY-1)*36 if not bZ.Placed then bZ.Placed=true b_.Position=i(b0,b1+12)end H(
b_,'Position',i(b0,b1),'Settle')end end local bW,bX=220,0.45 function a1:_tip()
if self.Tip then return self.Tip end local bY=al('Frame',{Name='Tooltip',Bg=
'Background',Radius=n.Radius,Border='Outline',Visible=false,Size=i(40,24),ZIndex
=60},self.Screen)local bZ=al('TextLabel',{Fg='Text',TextSize=12,TextWrapped=true
,Position=i(8,6),Size=i(bW,200),ZIndex=61},bY)local b_={Frame=bY,Text=bZ,Fader=
aT(bY)}function b_.Fit()local b0=bZ.TextBounds bY.Size=i(math.ceil(math.min(b0.X
,bW))+16,math.ceil(b0.Y)+12)end bZ:GetPropertyChangedSignal'TextBounds':Connect(
b_.Fit)self.Tip=b_ return b_ end function a1:_showTip(bY,bZ)local b_=self:_tip()
local b0={}b_.Token,b_.Owner=b0,bY task.delay(bX,function()if b_.Token~=b0 or
not self.Visible or not bY.Frame.Visible then return end ai(b_.Text,bZ)b_.Fit()
local b1,b2,b3=bY.Frame.AbsolutePosition,bY.Frame.AbsoluteSize,self.Screen.
AbsoluteSize local b4=b_.Frame.Size local b5=aK(g(b1.X,b1.Y+b2.Y+6))local b6=
math.clamp(b5.X,4,math.max(4,b3.X-b4.X.Offset-4))local b7=b5.Y if b7+b4.Y.Offset
>b3.Y-4 then b7=aK(b1).Y-b4.Y.Offset-6 end b6,b7=l(b6),l(b7)b_.Frame.Position=i(
b6,b7+4)H(b_.Frame,'Position',i(b6,b7),'Smooth')b_.Fader:Show(nil,'Fast')end)end
function a1:_hideTip(bY)local bZ=self.Tip if not bZ or(bY and bZ.Owner~=bY)then
return end bZ.Token,bZ.Owner=nil,nil if bZ.Frame.Visible then bZ.Fader:Hide(nil,
'Fast')end end local bY=function(bY)if bY.Buttons then return bY.Buttons end
local bZ=bY.Callback local b_={}if bY.Cancel~=false then table.insert(b_,{Text=
bY.Cancel or'Cancel',Cancel=true,Callback=function()az(bZ,false)end})end table.
insert(b_,{Text=bY.Confirm or'Confirm',Primary=true,Delay=bY.Delay,Callback=
function()az(bZ,true)end})return b_ end function a1:Dialog(bZ)bZ=bZ or{}local b_
={Options=bZ,Closed=false}function b_.Close()if b_.Closed then return end b_.
Closed=true local b0=table.find(self.DialogQueue,b_)if b0 then table.remove(self
.DialogQueue,b0)end if b_.Shut then b_.Shut()end end if self.ActiveDialog then
table.insert(self.DialogQueue,b_)else self:_openDialog(b_)end return b_ end
function a1:_openDialog(bZ)local b_,b0=bZ.Options,n.Pad local b1=b_.Width or 320
self.ActiveDialog=bZ self:CloseSearch()self:CloseFloating()self:_hideTip()local
b2=al('Frame',{Name='DialogHost',Size=h(1,0,1,0),Visible=false,ZIndex=25},self.
Root)local b3=al('TextButton',{BackgroundTransparency=0.45,BackgroundColor3=
Color3.new(0,0,0),Size=h(1,0,1,0),Radius=n.WindowRadius},b2)local b4=al(
'TextButton',{Bg='Background',Size=i(b1,120),Radius=n.WindowRadius,Border=
'Outline'},b3)an(b4,{Text=b_.Title or'',TextSize=14,Weight=Enum.FontWeight.
SemiBold,X=b0*2,Y=b0+2,RowH=20,W=b1-b0*4,Truncate=Enum.TextTruncate.AtEnd})local
b5=al('TextLabel',{Fg='InactiveText',TextSize=13,TextWrapped=true,Text=b_.Text
or'',Position=i(b0*2,42),Size=i(b1-b0*4,200)},b4)local b6=aV(b2,b3,0)local b7,b8
={},120 local b9=function(b9)return i(k((self.Width-b1)/2),k((self.Height-b8)/2)
+b9)end local ca=function()local ca=(b_.Text and b_.Text~='')and math.ceil(b5.
TextBounds.Y)or 0 local cb=42+ca+(ca>0 and 18 or 4)b8=cb+28+b0*2 b4.Size=i(b1,b8
)local cc=b1-b0*2 for cd=#b7,1,-1 do local ce=b7[cd]ce.Width=math.max(ce.Width
or 0,76,math.ceil(ce.Text.TextBounds.X)+28)cc-=ce.Width ce.Button.Position=i(cc+
1,cb+1)ce.Button.Size=i(ce.Width-2,26)ce.Text.Position=i(k((ce.Width-2-math.
ceil(ce.Text.TextBounds.X))/2),ce.TextY)cc-=6 end if bZ.Shown then J(b4,
'Position',b9(0),not S,'Smooth')end end bZ.Place=function()b4.Position=b9(0)end
local cb=function(cb)if not cb.Enabled or bZ.Closed then return end bZ.Close()
az(cb.Spec.Callback)end bZ.Accept=function()local cc for cd,ce in b7 do if ce.
Spec.Primary then cc=ce end end cb(cc or b7[#b7])end bZ.Dismiss=function()if b_.
Dismissable==false then return end for cc,cd in b7 do if cd.Spec.Cancel then cb(
cd)return end end bZ.Close()end for cc,cd in bY(b_)do local ce={Spec=cd,Enabled=
true,Hover=false}local cf=cd.Primary==true ce.Button=al('TextButton',{Bg=
function()local cg=(cf and ce.Enabled)and v.Element:Lerp(v.Accent,0.25)or v.
Element return(ce.Hover and ce.Enabled)and cg:Lerp(v.HoveredElement,0.5)or cg
end,Border=function()return(cf and ce.Enabled)and v.Accent or v.Outline end,
BackgroundTransparency=0,Radius=n.Radius,Size=i(74,26)},b4)au(ce.Button)ce.
Stroke=ce.Button:FindFirstChildOfClass'UIStroke'ce.Fill=al('Frame',{Bg='Accent',
BackgroundTransparency=0.75,Size=h(0,0,1,0),Radius=n.Radius,Visible=false},ce.
Button)ce.Text=an(ce.Button,{Text=cd.Text or'OK',TextSize=13,RowH=26,Fg=function
()return ce.Enabled and v.Text or v.InactiveText end})ce.TextY=ce.Text.Position.
Y.Offset ce.Text:GetPropertyChangedSignal'TextBounds':Connect(ca)local cg=
function()af(ce.Button,'Fast')af(ce.Stroke,'Fast')af(ce.Text,'Fast')end aR(ce.
Button,function()ce.Hover=true cg()end,function()ce.Hover=false cg()end)ce.
Button.MouseButton1Click:Connect(function()cb(ce)end)local ch=tonumber(cd.Delay)
if ch and ch>0 then ce.Enabled,ce.Remaining=false,ch ce.Fill.Visible=true ai(ce.
Text,('%s (%d)'):format(cd.Text or'OK',math.ceil(ch)))local ci=math.ceil(ch)
local function cj(ck)if bZ.Closed then C[cj]=nil return end ce.Remaining-=ck ce.
Fill.Size=h(math.clamp(1-ce.Remaining/ch,0,1),0,1,0)if ce.Remaining<=0 then C[cj
]=nil ce.Enabled=true ai(ce.Text,cd.Text or'OK')H(ce.Fill,
'BackgroundTransparency',1,'Fast')cg()elseif math.ceil(ce.Remaining)~=ci then ci
=math.ceil(ce.Remaining)ai(ce.Text,('%s (%d)'):format(cd.Text or'OK',ci))end end
C[cj]=true end b7[cc]=ce end bZ.Buttons=b7 b5:GetPropertyChangedSignal
'TextBounds':Connect(ca)ca()b3.MouseButton1Click:Connect(function()bZ.Dismiss()
end)bZ.Shut=function()if self.ActiveDialog==bZ then self.ActiveDialog=nil end J(
b4,'Position',b9(7),not S,'Fast')b6:Hide(function()b2:Destroy()local cc=table.
remove(self.DialogQueue,1)if cc and not self.ActiveDialog then self:_openDialog(
cc)end end)end bZ.Shown=true b4.Position=b9(10)J(b4,'Position',b9(0),not S,
'Smooth')b6:Show()end function a1:ApplyTheme(bZ,b_)local b0=o[bZ]if not b0 then
return end for b1,b2 in b0 do v[b1]=b2 end self.ThemeName=bZ local b1={}for b2,
b3 in self.Tabs do if b3~=self.CurrentTab then for b4,b5 in b3.Page:
GetDescendants()do b1[b5]=true end end end for b2 in W do af(b2,not b1[b2]and
'Soft'or false)end for b2,b3 in self.ThemeRows do b3.Color:Set(v[b3.Key],0,true)
end if not b_ then self:Notify(('Applied "%s" theme.'):format(bZ))end end
function a1:SetThemeColor(bZ,b_)v[bZ]=b_ self.PendingThemeKeys[bZ]=true end
function a1:_flushThemeColors(bZ)self.ThemeClock+=bZ if next(self.
PendingThemeKeys)==nil or self.ThemeClock<3.333333333333333E-2 then return end
self.ThemeClock=0 for b_ in self.PendingThemeKeys do local b0=X[b_]if b0 then
for b1,b2 in b0 do I(b1,b2,v[b_])end end self.PendingThemeKeys[b_]=nil end for
b_ in Y do af(b_,false)end end local bZ=3 local b_=function(b_)local b0,b1=
pcall(function()return game:GetService'ContentProvider'end)if not b0 or not b1
then return end local b2={}for b3,b4 in{Enum.FontWeight.Regular,Enum.FontWeight.
Medium,Enum.FontWeight.SemiBold,Enum.FontWeight.Bold}do local b5=Instance.new
'TextLabel'b5.Text='Blossom'b5.FontFace=Font.new(b_,b4,Enum.FontStyle.Normal)
table.insert(b2,b5)end local b3=false task.spawn(function()pcall(b1.PreloadAsync
,b1,b2)pcall(function()local b4=Instance.new'GetTextBoundsParams'b4.Text,b4.Size
,b4.Width='Blossom',13,1000 b4.Font=Font.new(b_,y,Enum.FontStyle.Normal)game:
GetService'TextService':GetTextBoundsAsync(b4)end)b3=true end)local b4=os.clock(
)while not b3 and os.clock()-b4<bZ do task.wait()end for b5,b6 in b2 do b6:
Destroy()end end local b0={0.1,0.5,1.5,3}function a1:_remeasureSoon()self.
MeasureToken={}local b1=self.MeasureToken task.spawn(function()local b2=os.
clock()for b3,b4 in b0 do local b5=b4-(os.clock()-b2)if b5>0 then task.wait(b5)
end if self.MeasureToken~=b1 or not self.Screen or not self.Screen.Parent then
return end if not self.Resizing then local b6,b7=self.Width,self.Height self:
_applySize(b6+1,b7)task.wait()if self.Width==b6+1 and self.Height==b7 then self:
_applySize(b6,b7)end end end end)end function a1:SetCasing(b1,b2)w=b1 aj()self:
_remeasureSoon()if not b2 then self:Notify(('Set casing to "%s".'):format(b1))
end end function a1:SetFont(b1)x=s[b1]or b1 aj()self:_remeasureSoon()end
function a1:SetTextWeight(b1)y=Enum.FontWeight[b1]aj()self:_remeasureSoon()end
function a1:CloseFloating(b1)if self.OpenDropdown then self.OpenDropdown:Toggle(
false)end self:ClosePopup()if not b1 then self:CloseSettings()end end function
a1:OpenSettings(b1)if self.ShownPanel==b1 then return end self:CloseFloating()
self.ShownPanel=b1 b1.OpenedAt=os.clock()b1.Slide=-6 b1.Follow()b1.Fader:Show()
H(b1,'Slide',0,'Settle',{Step=b1.Follow})b1.Paint()end function a1:CloseSettings
()local b1=self.ShownPanel if not b1 then return end self.ShownPanel=nil local
b2=self.OpenDropdown if b2 and b2.Input:IsDescendantOf(b1.Frame)then b2:Toggle(
false)end local b3=self.ActivePopup if b3 and b3.Anchor and b3.Anchor:
IsDescendantOf(b1.Frame)then self:ClosePopup()end if self.Listening and self.
Listening.Chip and self.Listening.Chip:IsDescendantOf(b1.Frame)then local b4=
self.Listening self.Listening,b4.Listening=nil,false b4.Refresh()end H(b1,
'Slide',-4,'Fast',{Step=b1.Follow})b1.Fader:Hide()b1.Paint()end function a1:
ClosePopup()local b1=self.ActivePopup if not b1 then return end self.ActivePopup
=nil self.LastPopupAnchor,self.LastPopupTime=b1.Anchor,os.clock()if b1.OnClose
then b1.OnClose()end local b2=b1.Frame.Position J(b1.Frame,'Position',i(b2.X.
Offset,b2.Y.Offset-4),not S,'Fast')b1.Fader:Hide()end function a1:_openPopup(b1,
b2,b3)if self.LastPopupAnchor==b2 and os.clock()-self.LastPopupTime<0.2 then
return false end self:ClosePopup()local b4=aK(b3)local b5,b6=self.Screen.
AbsoluteSize,b1.Frame.Size local b7=math.clamp(k(b4.X),8,math.max(8,b5.X-b6.X.
Offset-8))local b8=math.clamp(k(b4.Y),8,math.max(8,b5.Y-b6.Y.Offset-8))b1.Anchor
=b2 b1.Frame.Position=i(b7,b8-6)J(b1.Frame,'Position',i(b7,b8),not S,'Settle')b1
.Fader:Show()self.ActivePopup=b1 return true end function a1:_Listen(b1)local b2
=self.Listening if b2 and b2~=b1 then b2.Listening=false b2.Refresh()end self.
Listening=b1 b1.Listening=true b1.Refresh()end local b1=function(b1)local b2=b1.
Owner and b1.Owner.Section local b3=b2 and b2.Tab local b4=b1.Name or'Keybind'if
b3 and b2.Name and b3.Name then return b4..' ('..b3.Name..' > '..b2.Name..')'end
return b4 end function a1:_Bind(b2,b3)local b4=b2.MirrorOf or b2 if b4.KeepsKey
and not(b3 and b3.EnumType==Enum.KeyCode)then b2.Refresh()return end local b5,b6
,b7={},{},false if b3 and b3~=b2.Key then if b3==self.MenuKey and b2~=self.
MenuBind then b7=true table.insert(b6,'Menu Key (opens this menu)')end for b8,b9
in self.Binds do if b9.Key==b3 and b9~=b2 and b9~=b4 and b9~=self.MenuBind and
not b9.MirrorOf then table.insert(b5,b9)table.insert(b6,b1(b9))end end end if#b6
==0 then b2:Set(b3)return end b2.Refresh()local b8={}for b9,ca in b6 do if b9>4
then table.insert(b8,'and '..(#b6-4)..' more')break end table.insert(b8,ca)end
local b9={{Text='Cancel',Cancel=true},{Text='Use Both',Primary=b7,Callback=
function()b2:Set(b3)end}}if not b7 then table.insert(b9,{Text='Replace',Primary=
true,Callback=function()for ca,cb in b5 do cb:Set(nil)end b2:Set(b3)end})end
self:Dialog{Title=a7(b3)..' is already bound',Text='It is used by:\n'..table.
concat(b8,'\n')..'\n\nBind it to '..(b4.Name or'this')..' as well'..(b7 and'?'or
', or move it here?'),Width=340,Buttons=b9}end function a1:OpenKeybindMenu(b2,b3
)local b4=self.KeybindMenu b4.Target=b3 b4.Paint(false)local b5,b6=b2.
AbsolutePosition,b2.AbsoluteSize self:_openPopup(b4,b2,g(b5.X,b5.Y+b6.Y+n.Gap))
end function a1:OpenPicker(b2,b3)local b4=self.Picker if self.LastPopupAnchor==
b2 and os.clock()-self.LastPopupTime<0.2 then return end local b5,b6=b2.
AbsolutePosition,b2.AbsoluteSize b4.Target=b3 b4.Sync()self:_openPopup(b4,b2,g(
b5.X-8,b5.Y+b6.Y+n.Pad))end function a1:_clamped(b2,b3,b4)local b5,b6,b7=self.
Screen.AbsoluteSize,b2.AbsoluteSize,b2.AnchorPoint local b8=math.min(60,b6.X)
local b9=math.clamp(b3-b7.X*b6.X,b8-b6.X,math.max(b8-b6.X,b5.X-b8))local ca=math
.clamp(b4-b7.Y*b6.Y,0,math.max(0,b5.Y-30))return i(l(b9+b7.X*b6.X),l(ca+b7.Y*b6.
Y))end function a1:_modalPosition(b2)return i(k((self.Width-420)/2),k((self.
Height-340)/2)+b2)end local b2=function(b2,b3,b4)local b5=math.clamp(k(b2),b3,
math.max(b3,b4))return b5-b5%2 end function a1:_minHeight()local b3=math.ceil(
self.SidebarY+n.TabH/2+n.Pad)return b2(math.max(self.MinSize.Y,b3+b3%2),0,math.
huge)end function a1:_applySize(b3,b4)self.Width,self.Height=b3,b4 self.ColumnW=
(b3-n.ContentX-n.Pad*3)/2 self.Holder.Size=i(b3,b4)self.Park.Size=i(b3-n.
ContentX,b4-n.TopH-n.Pad)for b5,b6 in self.Tabs do local b7=b6.Wide and self.
ColumnW*2+n.Pad or self.ColumnW for b8,b9 in b6.Columns do local ca=n.Pad+(b8-1)
*(self.ColumnW+n.Pad)b9.Scroll.Position=i(ca,0)b9.Scroll.Size=h(0,b7,1,0)b9.
FadeTop.Position,b9.FadeTop.Size=i(ca,0),i(b7,14)b9.FadeBottom.Position,b9.
FadeBottom.Size=h(0,ca,1,-14),i(b7,14)b9:ClampScroll()if b9.Scroll.
CanvasPosition.Y>b9.Target then I(b9.Scroll,'CanvasPosition',g(0,b9.Target))end
end end for b5,b6 in self.ResizeJobs do b6()end if self.Search and not self.
Search.Open then self.Search.Modal.Position=self:_modalPosition(0)end end
function a1:SetSize(b3,b4)b3=b2(b3,self.MinSize.X,math.huge)b4=b2(b4,self:
_minHeight(),math.huge)local b5=self.Holder.Position I(self.Holder,'Position',i(
b5.X.Offset+(b3-self.Width)/2,b5.Y.Offset+(b4-self.Height)/2))self.Moved[self.
Holder]=true self:_applySize(b3,b4)if self.Places.Window then self:_notePlace(
self.Holder)self:_savePlaces()end end function a1:_beginResize(b3,b4,b5)if self.
Search.Open then return end self:CloseFloating()local b6,b7,b8=aJ(),self.Width,
self.Height local b9=self:_minHeight()local ca=self.Holder.Position local cb,cc=
ca.X.Offset-b7/2,ca.Y.Offset-b8/2 aM(function(cd)local ce,cf=cd-b6,self.Screen.
AbsoluteSize local cg=b3==1 and b2(b7+ce.X,self.MinSize.X,cf.X-cb-4)or b7 local
ch=b4==1 and b2(b8+ce.Y,b9,cf.Y-cc-4)or b8 if cg==self.Width and ch==self.Height
then return end self.Moved[self.Holder]=true I(self.Holder,'Position',i(cb+cg/2,
cc+ch/2))self:_applySize(cg,ch)self:_notePlace(self.Holder)end,function()self:
_savePlaces()if b5 then b5()end end)end function a1:_buildResize()local b3,b4=0,
false local b5=function()return(b3>0 or b4)and v.InactiveText or v.Outline end
local b6=aX(self.Root,'grip',12,b5,'Tab',{AnchorPoint=g(1,1),Position=h(1,-2,1,-
2),ZIndex=15})local b7=function(b7,b8,b9,ca,cb,cc)local cd=al('TextButton',{Name
=b7,AnchorPoint=ca,Position=b8,Size=b9,ZIndex=16},self.Root)aR(cd,function()b3+=
1 b6.Update()end,function()b3-=1 b6.Update()end)cd.MouseButton1Down:Connect(
function()b4,self.Resizing=true,true b6.Update()self:_beginResize(cb,cc,function
()b4,self.Resizing=false,false b6.Update()end)end)table.insert(self.
ResizeHandles,cd)end b7('ResizeRight',h(1,3,0,12),h(0,6,1,-30),g(1,0),1,0)b7(
'ResizeBottom',h(0,12,1,3),h(1,-30,0,6),g(0,1),0,1)b7('ResizeCorner',h(1,3,1,3),
i(18,18),g(1,1),1,1)end function a1:IsDragging()return R>0 end function a1:
SetShadows(b3)self.ShadowsOff=not b3 for b4,b5 in aw do b4.Parent=b3 and b5 or
nil end end function a1:SetInstant(b3)S=b3==true end function a1:_makeDraggable(
b3,b4,b5)b3.InputBegan:Connect(function(b6)if not aH(b6)then return end local b7
,b8=aJ(),b4.Position if b5 and not b5(b7)then return end aM(function(b9)local ca
=b9-b7 if ca.Magnitude<1 and not self.Moved[b4]then return end self.Moved[b4]=
true local cb=self:_clamped(b4,b8.X.Offset+ca.X,b8.Y.Offset+ca.Y)self:
_notePlace(b4,cb)J(b4,'Position',cb,not S,'Follow')end,function()if self.Moved[
b4]then self:_savePlaces()end end)end)end function a1:_overControl(b3)if self.
Search.Open then return true end if self.OpenDropdown and aL(self.OpenDropdown.
Panel,b3)then return true end if self.ActivePopup and aL(self.ActivePopup.Frame,
b3)then return true end if self.ShownPanel and aL(self.ShownPanel.Frame,b3)then
return true end if aL(self.SearchButton,b3)then return true end for b4,b5 in
self.ResizeHandles do if aL(b5,b3)then return true end end for b4,b5 in self.
Tabs do if aL(b5.Button,b3)then return true end end if self.CurrentTab then for
b4,b5 in self.CurrentTab.Columns do if aL(b5.Scroll,b3)then for b6,b7 in b5.
Sections do if aL(b7.Root,b3)then return true end end end end end return false
end function a1:_popupFrame(b3,b4)local b5=al('Frame',{Size=i(b3,b4),Visible=
false,Active=true},self.Popups)local b6=al('TextButton',{Bg='Background',Size=h(
1,0,1,0),Radius=n.PopupRadius,Border='Outline'},b5)ay(b6,'Large')local b7={}self
:_makeDraggable(b6,b5,function(b8)for b9,ca in b7 do if aL(ca,b8,6)then return
false end end return true end)return b5,b6,b7 end function a1:_buildKeybindMenu(
)local b3,b4,b5=n.Pad,n.Gap,n.InputH local b6=202 local b7=b6-b3*2 local b8=(b7-
b4)/2 local b9,ca,cb=self:_popupFrame(b6,b3*2+b5*2+b4)local cc={Frame=b9,Fader=
aV(b9,ca,16),Target=nil}local cd=al('Frame',{Bg='Accent',Size=i(b8-2,b5-2),
Position=i(b3+b8+b4+1,b3+1),Radius=n.Radius,Border='Outline'},ca)au(cd)local ce=
al('TextButton',{Position=i(b3,b3),Size=i(b8,b5),ZIndex=2},ca)ao(ce,b8,{Text=
'On Toggle',RowH=b5})local cf=al('TextButton',{Position=i(b3+b8+b4,b3),Size=i(b8
,b5),ZIndex=2},ca)ao(cf,b8,{Text='On Hold',RowH=b5})local cg=al('TextButton',{
Position=i(b3+1,b3+b5+b4+1),Size=i(b7-2,b5-2),Radius=n.Radius,Border='Outline',
BackgroundTransparency=0},ca)a0(cg,'Element')au(cg)table.insert(cb,ce)table.
insert(cb,cf)table.insert(cb,cg)local ch=k(b7/2)aX(cg,'reset',14,'Text',
'Element',{Position=i(ch-32,5)})an(cg,{Text='Reset',X=ch-12,RowH=b5-2,W=50})
function cc.Paint(ci)local cj=cc.Target if not cj then return end local ck=cj.
Mode=='Hold'and b3+b8+b4 or b3 J(cd,'Position',i(ck+1,b3+1),ci,'Knob')end ce.
MouseButton1Click:Connect(function()if cc.Target then cc.Target.Mode='Toggle'cc.
Paint(true)aE(cc.Target,cc.Target.Key,cc.Target.Mode)end end)cf.
MouseButton1Click:Connect(function()if cc.Target then cc.Target.Mode='Hold'cc.
Paint(true)aE(cc.Target,cc.Target.Key,cc.Target.Mode)end end)cg.
MouseButton1Click:Connect(function()local ci=cc.Target if ci and not(ci.MirrorOf
or ci).KeepsKey then ci:Set(nil)end self:ClosePopup()end)self.KeybindMenu=cc end
function a1:_buildPicker()local b3,b4=n.Pad,n.Gap local b5=216 local b6,b7,b8=b5
-b3*3-12,168,12 local b9=b3+b7+b3 local ca=b9+b8+b3 local cb=ca+n.Row+b4 local
cc,cd,ce=self:_popupFrame(b5,cb+n.InputH+b3)local cf={Frame=cc,Fader=aV(cc,cd,16
),Target=nil,H=0,S=0,V=1,Alpha=0,Dragging=false}local cg=al('Frame',{
BackgroundTransparency=0,Position=i(b3+1,b3+1),Size=i(b6-2,b7-2),Radius=n.Radius
,Border='Outline'},cd)local ch=al('Frame',{BackgroundTransparency=0,
BackgroundColor3=Color3.new(1,1,1),Size=h(1,0,1,0),Radius=n.Radius},cg)al(
'UIGradient',{Transparency=NumberSequence.new(0,1)},ch)local ci=al('Frame',{
BackgroundTransparency=0,BackgroundColor3=Color3.new(0,0,0),Size=h(1,0,1,0),
Radius=n.Radius},cg)al('UIGradient',{Rotation=90,Transparency=NumberSequence.
new(1,0)},ci)local cj=function(cj)local ck=n.PickerKnob local cl=al('Frame',{
Name='Knob',BackgroundTransparency=0,AnchorPoint=g(0.5,0.5),Size=i(ck,ck),Radius
=m,ZIndex=3},cj)local cm=al('UIStroke',{Thickness=2},cl)ae(cm,'Color','Text')ay(
cl,'PickerKnob')return cl end local ck=cj(cg)cf.SVKnob=ck local cl=(n.PickerKnob
+4)/2-1 local cm=function(cm)return l(cl-cl*2*cm)end local cn=function(cn,co,cp)
return aG((cn-co-cl)/(cp-cl*2))end local co=al('Frame',{BackgroundTransparency=0
,BackgroundColor3=Color3.new(1,1,1),Position=i(b3*2+b6+1,b3+1),Size=i(b8-2,b7-2)
,Radius=n.Radius,Border='Outline'},cd)local cp={}for cq=0,6 do table.insert(cp,
ColorSequenceKeypoint.new(cq/6,Color3.fromHSV((cq/6)%1,1,1)))end al('UIGradient'
,{Rotation=90,Color=ColorSequence.new(cp)},co)local cq=cj(co)local cr=al('Frame'
,{Bg='Background',Position=i(b3+1,b9+1),Size=i(b5-b3*2-2,b8-2),Radius=n.Radius,
Border='Outline'},cd)local cs=al('CanvasGroup',{Name='AlphaClip',
BackgroundTransparency=0,BackgroundColor3=Color3.new(1,1,1),Size=h(1,0,1,0),
Radius=n.Radius},cr)for ct=0,48 do for cu=0,2 do if(ct+cu)%2==1 then al('Frame',
{BackgroundTransparency=0,BackgroundColor3=j(190,190,190),Position=i(ct*4,cu*4),
Size=i(4,4)},cs)end end end local ct=al('Frame',{BackgroundTransparency=0,Size=
h(1,0,1,0)},cs)al('UIGradient',{Transparency=NumberSequence.new(0,1)},ct)local
cu=cj(cr)an(cd,{Text='Animations',X=b3,Y=ca})local cv=al('Frame',{Position=i(b3,
cb),Size=i(b5-b3*2,n.InputH)},cd)for cw,cx in{cg,co,cr,cv}do table.insert(ce,cx)
end local cw=function()local cw=Color3.fromHSV(cf.H,cf.S,cf.V)local cx=Color3.
fromHSV(cf.H,1,1)cg.BackgroundColor3=cx ck.BackgroundColor3=cw ck.Position=h(cf.
S,cm(cf.S),1-cf.V,cm(1-cf.V))cq.Position=h(0.5,0,cf.H,cm(cf.H))cq.
BackgroundColor3=cx ct.BackgroundColor3=cw cu.Position=h(cf.Alpha,cm(cf.Alpha),
0.5,0)cu.BackgroundColor3=cw end local cx=function()cw()if cf.Target then cf.
Target:Set(Color3.fromHSV(cf.H,cf.S,cf.V),cf.Alpha)end end function cf.Sync()
local cy=cf.Target if not cy then return end local cz,cA,cB=cy.Value:ToHSV()if
cA>0 and cB>0 then cf.H=cz end cf.S,cf.V,cf.Alpha=cA,cB,cy.Alpha or 0 cw()if cf.
Animation then cf.Animation:Set(cy.Animation or'None',true)end end local cy=
function(cy,cz,cA)local cB=al('TextButton',{Position=i(-6,-6),Size=h(1,12,1,12),
ZIndex=5},cy)cB.InputBegan:Connect(function(cC)if not aH(cC)then return end cf.
Dragging=true cA(aJ())aM(cA,function()cf.Dragging=false end)end)end cy(cg,ck,
function(cz)cf.S=cn(cz.X,cg.AbsolutePosition.X,cg.AbsoluteSize.X)cf.V=1-cn(cz.Y,
cg.AbsolutePosition.Y,cg.AbsoluteSize.Y)cx()end)cy(co,cq,function(cz)cf.H=math.
min(cn(cz.Y,co.AbsolutePosition.Y,co.AbsoluteSize.Y),0.9999)cx()end)cy(cr,cu,
function(cz)cf.Alpha=cn(cz.X,cr.AbsolutePosition.X,cr.AbsoluteSize.X)cx()end)
self.Picker=cf cf.Animation=bC(self,cv,{Options={'None','Rainbow','Pulse'},
Default='None',MaxRows=3,Callback=function(cz)local cA=cf.Target if not cA then
return end cA.Animation=cz local cB=cA.MirrorOf or cA.Mirror if cB then cB.
Animation=cz end end})cf.OnClose=function()cf.Animation:Toggle(false)end end
local b3=function(b3,b4,b5)local b6=string.lower(b3)local b7,b8=string.find(b6,
b4,1,true)if b5 and not b7 then return nil end if b7 then local b9=b7==1 or
string.find(string.sub(b6,b7-1,b7-1),'[%s%p]')~=nil local ca=(b6==b4 and 1000)or
(b7==1 and 800)or(b9 and 600)or(400-b7)return ca,{{b7,b8}}end local b9,ca,cb,cc=
{},100,1,-2 for cd=1,#b4 do local ce=string.find(b6,string.sub(b4,cd,cd),cb,true
)if not ce then return nil end local cf=ce==1 or string.find(string.sub(b6,ce-1,
ce-1),'[%s%p]')~=nil ca+=(ce==cc+1 and 12 or 0)+(cf and 10 or 0)-math.min(ce-cb,
6)local cg=b9[#b9]if cg and cg[2]==ce-1 then cg[2]=ce else table.insert(b9,{ce,
ce})end cc,cb=ce,ce+1 end return ca,b9 end function a1:_buildSearch()local b4,b5
,b6=420,340,n.Pad local b7=48 local b8=40 local b9=al('Frame',{Name='SearchHost'
,Size=h(1,0,1,0),Visible=false,ZIndex=20},self.Root)local ca=al('TextButton',{
BackgroundTransparency=0.45,BackgroundColor3=Color3.new(0,0,0),Size=h(1,0,1,0),
Radius=n.WindowRadius},b9)local cb=al('TextButton',{Bg='Background',Position=
self:_modalPosition(0),Size=i(b4,b5),Radius=n.WindowRadius,Border='Outline'},ca)
an(cb,{Text='Search',TextSize=14,Weight=Enum.FontWeight.SemiBold,X=b6*2,Y=b6+2,
RowH=20,W=200})local cc=an(cb,{Fg='InactiveText',TextSize=11,X=b4-b6*2-120,Y=b6+
2,RowH=20,W=120})local cd=cc.Position.Y.Offset cc:GetPropertyChangedSignal
'TextBounds':Connect(function()cc.Position=i(b4-b6*2-math.ceil(cc.TextBounds.X),
cd)end)local ce=al('Frame',{Bg='Inline',Position=i(b6*2+1,43),Size=i(b4-b6*4-2,
34),Radius=n.PillRadius,Border='Outline'},cb)aX(ce,'search',14,'InactiveText',
'Inline',{Position=i(10,10)})local cf=at(ce,{Position=i(34,0),Size=h(1,-44,1,0),
RowH=34,TextSize=13,Placeholder='Type to search...'})local cg=cf.Box local ch=b5
-88-b6-24 local ci=al('ScrollingFrame',{Position=i(b6*2,88),Size=i(b4-b6*4+6,ch)
,CanvasSize=i(0,0),ScrollBarThickness=2,ScrollBarImageTransparency=0},cb)ae(ci,
'ScrollBarImageColor3','Accent')an(cb,{Fg='InactiveText',Text=
'\u{2191} \u{2193}  choose      Enter  open      Esc  close',TextSize=11,X=b6*2,
Y=b5-b6-18,RowH=16,W=b4-b6*4})local cj=ao(cb,b4,{Fg='InactiveText',Text=
'Find any tab, section or setting',Y=160})local ck={Overlay=ca,Modal=cb,Fader=
aV(b9,ca,0),Open=false,Rows={},Dirty=false,Box=cg,Input=cf,Order={},Selected=1,
CountLabel=cc}local cl=function(cl)self:CloseSearch()if cl.Page then self:
SelectTab(cl)return end local cm=cl.Section and cl.Section.IsPanel and cl.
Section or nil local cn=cl if cm then cl=cm.OwnerItem end local co=cl.Section or
cl self:SelectTab(co.Tab)if cl.Section and co.Collapsed then co:SetCollapsed(
false)end co.Column:ScrollTo(co.Y+(cl.Section and co.HeaderH+cl.Y or 0)-40)if cm
then self:OpenSettings(cm)end local cp=cn.Frame or cn.Card if cp then local cq=
al('Frame',{Name='SearchFlash',Bg='Accent',BackgroundTransparency=0.7,Position=
i(-6,-3),Size=h(1,12,1,6),Radius=n.Radius,ZIndex=0},cp)task.delay(0.2,function()
H(cq,'BackgroundTransparency',1,'Soft',{Done=function()cq:Destroy()end})end)end
end local cm,cn,co={},0,false local cp local cq=function(cq)if cq==''then return
0 end cq=ag(cq)local cr=cm[cq]if not cr then cr={Label=al('TextLabel',{Text=cq,
TextSize=13,TextTransparency=1,Position=i(0,b5+40),Size=i(10,18)},cb)}cr.Width=
cr.Label.TextBounds.X cm[cq],cn=cr,cn+1 cr.Label:GetPropertyChangedSignal
'TextBounds':Connect(function()local cs=cr.Label.TextBounds.X if cs==cr.Width
then return end cr.Width=cs if not co then co=true task.defer(cp)end end)end
return l(cr.Width)end local cr=function()for cr,cs in cm do cs.Label:Destroy()
end table.clear(cm)cn=0 end local cs=function(cs,ct,cu)cs.MarkName,cs.MarkRanges
=ct,cu local cv=not cs.Revealed for cw,cx in cs.Marks do cx:Destroy()end cs.
Marks={}local cw=b4-b6*4-14-90 for cx,cy in cu do local cz,cA=cq(string.sub(ct,1
,cy[1]-1)),cq(string.sub(ct,1,cy[2]))if cz<cw then table.insert(cs.Marks,al(
'Frame',{Bg='Accent',BackgroundTransparency=cv and 1 or 0.72,Position=i(13+cz,5)
,Size=i(math.min(cA,cw)-cz+2,18),Radius=n.SmallRadius,ZIndex=1},cs.Frame))end
end end function cp()co=false for ct,cu in ck.Rows do if not cu.Retired and cu.
MarkName then cs(cu,cu.MarkName,cu.MarkRanges)end end end local ct=function(ct)
for cu,cv in ck.Rows do local cw=cv.Index==ck.Selected J(cv.Frame,
'BackgroundTransparency',cw and 0.35 or 1,ct,'Fast')end end local cu=function(cu
,cv)local cw=#ck.Order if cw==0 then return end ck.Selected=math.clamp(cu,1,cw)
ct(true)if cv then local cx=(ck.Selected-1)*b7 local cy=ci.CanvasPosition.Y if
cx<cy then H(ci,'CanvasPosition',g(0,cx),'Smooth')elseif cx+b7>cy+ch then H(ci,
'CanvasPosition',g(0,cx+b7-ch),'Smooth')end end end ck.Select=cu local cv=
function(cv)local cw=self.FlagOwners[cv]if not cw then return''end if cv.Kind==
'Toggle'then return cw.Value and'On'or'Off'end if cv.Kind=='Option'then return
cw:IsSelected(cv.Option)and'On'or'Off'end if cw.Display then return cw.Display()
end if cv.Kind=='Colorpicker'then return'#'..cw.Value:ToHex()end if cv.Kind==
'Keybind'then return a7(cw.Key)end if cv.Kind=='Textbox'then return cw.Value end
return''end local cw=function(cw,cx,cy)local cz=al('TextButton',{Bg=
'HoveredElement',BackgroundTransparency=1,Position=i(10,cy),Size=i(b4-b6*4,44),
Radius=n.Radius},ci)_[cz]=true local cA={Frame=cz,Y=cy,Retired=false,Marks={},
Entry=cw}cA.Bar=al('Frame',{Bg='Accent',BackgroundTransparency=1,Position=i(4,8)
,Size=i(3,28),Radius=n.SmallRadius},cz)cA.Name=an(cz,{Text=cx.Name,TextSize=13,X
=14,Y=5,RowH=18,TextTransparency=1,Right=96,Truncate=Enum.TextTruncate.AtEnd,
ZIndex=2})cA.Sub=an(cz,{Fg='InactiveText',Text=cx.Sub,TextSize=11,X=14,Y=22,RowH
=16,TextTransparency=1,Right=10,Truncate=Enum.TextTruncate.AtEnd,ZIndex=2})cA.
Value=an(cz,{Fg='InactiveText',TextSize=11,X=b4-b6*4-90,Y=6,RowH=16,W=80,
TextTransparency=1,Truncate=Enum.TextTruncate.AtEnd,ZIndex=2})aR(cz,function()if
cA.Index then cu(cA.Index)end end,function()end)cz.MouseButton1Click:Connect(
function()cl(cw)end)return cA end local cx=function()if cn>300 then cr()end
local cx=cg.Text local cy={}for cz in string.gmatch(string.lower(cx),'%S+')do
table.insert(cy,cz)end local cz,cA={},0 if#cy>0 then local cB={}local cC=
function()local cC={}for cD,cE in self.Tabs do table.insert(cC,cE.Name)end for
cD,cE in self.Sections do table.insert(cC,cE.Name)end for cD,cE in self.Index do
if cE.Name then table.insert(cC,cE.Name)end end return cC end local cD=cC()for
cE,cF in cy do for cG,cH in cD do if string.find(string.lower(cH),cF,1,true)then
cB[cF]=true break end end end local cE=0 local cF=function(cF,cG,cH,cI,cJ)cE+=1
if not cG then return end local cK,cL,cM=0,{}for cN,cO in cy do local cP,cQ=b3(
cG,cO,cB[cO])if cP then cK+=cP for cR,cS in cQ do table.insert(cL,cS)end else cM
=cM or table.concat(cH,' ')local cR=b3(cM,cO,true)if not cR then return end cK+=
cR*0.3 end end table.insert(cz,{Entry=cF,Name=cG,Parts=cH,Kind=cI,Score=cK+cJ,
Ranges=cL,Position=cE})end local cG=function(...)local cG={}for cH,cI in{...}do
if cI and cI~=''then table.insert(cG,cI)end end return cG end local cH=function(
cH,cI)if#cH==0 then return cI end return table.concat(cH,' / ')..'  \u{b7}  '..
cI end for cI,cJ in self.Tabs do local cK=cG(cJ.Category)cF(cJ,cJ.Name,cK,'Tab',
40)end for cI,cJ in self.Sections do local cK=cG(cJ.Tab.Category,cJ.Tab.Name)cF(
cJ,cJ.Name,cK,'Section',20)end for cI,cJ in self.Index do if cJ.Visible~=false
then local cK=cG(cJ.Section.Tab.Category,cJ.Section.Tab.Name,cJ.Section.Name,cJ.
Group)cF(cJ,cJ.Name,cK,cJ.Kind,0)end end table.sort(cz,function(cI,cJ)if cI.
Score~=cJ.Score then return cI.Score>cJ.Score end return cI.Position<cJ.Position
end)cA=#cz while#cz>b8 do table.remove(cz)end for cI,cJ in cz do cJ.Sub=cH(cJ.
Parts,cJ.Kind)end end local cB={}for cC,cD in cz do cB[cD.Entry]=true end for cC
,cD in ck.Rows do if not cB[cC]then ck.Rows[cC]=nil cD.Retired=true cD.Frame:
Destroy()end end local cC=0 ck.Order={}for cD,cE in cz do local cF,cG=cE.Entry,(
cD-1)*b7 table.insert(ck.Order,{cF,cE.Name,cE.Sub})local cH=ck.Rows[cF]if cH
then cH.Y=cG H(cH.Frame,'Position',i(0,cG),'Smooth')else cH=cw(cF,cE,cG)ck.Rows[
cF]=cH cC+=1 task.delay(math.min(cC,8)*0.025,function()if cH.Retired then return
end H(cH.Frame,'Position',i(0,cH.Y),'Smooth')H(cH.Bar,'BackgroundTransparency',0
,'Smooth')H(cH.Name,'TextTransparency',0,'Smooth')H(cH.Sub,'TextTransparency',0,
'Smooth')H(cH.Value,'TextTransparency',0,'Smooth')cH.Revealed=true for cI,cJ in
cH.Marks do H(cJ,'BackgroundTransparency',0.72,'Smooth')end end)end cH.Index=cD
ai(cH.Value,cv(cF))cs(cH,cE.Name,cE.Ranges)end ci.CanvasSize=i(0,#cz*b7)ck.
Selected=1 if ci.CanvasPosition.Y>0 then H(ci,'CanvasPosition',g(0,0),'Smooth')
end ct(false)if#cy==0 then ai(cc,'')elseif cA>#cz then ai(cc,('%d of %d results'
):format(#cz,cA))else ai(cc,cA==1 and'1 result'or cA..' results')end ai(cj,#cy==
0 and'Find any tab, section or setting'or'No results')cj.Visible=#cz==0 end
function ck.Choose()if ck.Dirty then ck.Dirty=false cx()end local cy=ck.Order[ck
.Selected]if cy then cl(cy[1])end end cg:GetPropertyChangedSignal'Text':Connect(
function()ck.Dirty=true end)cg.FocusLost:Connect(function(cy)if not ck.Open or
aq(cg)then return end if c:IsKeyDown(Enum.KeyCode.Escape)then self:CloseSearch()
elseif cy then ck.Choose()end end)ca.MouseButton1Click:Connect(function()self:
CloseSearch()end)ck.Sync=cx self.Search=ck end function a1:OpenSearch()local b4=
self.Search if b4.Open or self.ActiveDialog then return end b4.Open=true self:
CloseFloating()b4.Modal.Position=self:_modalPosition(10)J(b4.Modal,'Position',
self:_modalPosition(0),not S,'Smooth')b4.Fader:Show()b4.Box:CaptureFocus()local
b5=b4.Box.Text if b5==''then b4.Input.TypePlaceholder()else b4.Box.
CursorPosition=#b5+1 b4.Box.SelectionStart=1 b4.Dirty=true end end function a1:
CloseSearch()local b4=self.Search if not b4.Open then return end b4.Open=false
b4.Box:ReleaseFocus()J(b4.Modal,'Position',self:_modalPosition(7),not S,'Fast')
b4.Fader:Hide()end function a1:SetVisible(b4)if self.Visible==b4 then return end
self.Visible=b4 self:CloseFloating()self:_hideTip()if not b4 then self:
CloseSearch()end self.ModalButton.Visible=b4 if b4 then self.Fader:Show()else
self.Fader:Hide()end end function a1:SetLogo(b4,b5)self.Logo,self.TintLogo=b4,b5
==true for b6,b7 in self.LogoSpots do local b8=b7.Icon b7.Icon=a_(self,b7.Parent
,b7.Size,b7.Position)b8.Root:Destroy()end end function a1:SetUnlockMouse(b4)self
.UnlockMouse=b4==true self.ModalButton.Modal=self.UnlockMouse if self.
UnlockMouseToggle then self.UnlockMouseToggle:Set(self.UnlockMouse,true)end end
function a1:Toggle()self:SetVisible(not self.Visible)end local b4={}local b5,b6=
'Blossom','Blossom'local b7=function(b7)return b6..'/'..b7..'.json'end local b8=
function(b8)return b5..'/'..b8 end local b9=function(b9)if typeof(isfolder)~=
'function'or typeof(makefolder)~='function'then return end local ca for cb in
string.gmatch(b9,'[^/]+')do ca=ca and ca..'/'..cb or cb if not isfolder(ca)then
makefolder(ca)end end end local ca=function(ca)local cb=ca.Value if ca.Swatch
then cb={Color=ca.Value:ToHex(),Alpha=ca.Alpha,Animation=if ca.Animation~='None'
then ca.Animation else nil}elseif ca.Chip~=nil then cb={Key=ca.Key and ca.Key.
Name or false,Mode=ca.Mode}elseif ca.Multi then local cc={}for cd,ce in ca.Value
do if ce then table.insert(cc,cd)end end cb=cc end return cb end local cb=
function(cb,cc)pcall(function()if cb.Swatch then cb.Animation=if cc.Animation==
'Rainbow'or cc.Animation=='Pulse'then cc.Animation else'None'cb:Set(Color3.
fromHex(cc.Color),cc.Alpha)elseif cb.Chip~=nil then if cb.KeepsKey and not(cc.
Key and not string.find(cc.Key,'MouseButton',1,true))then return end cb.Mode=cc.
Mode or cb.Mode local cd if cc.Key then cd=string.find(cc.Key,'MouseButton',1,
true)and Enum.UserInputType[cc.Key]or Enum.KeyCode[cc.Key]end cb:Set(cd)else cb:
Set(cc)end end)end local cc=function(cc,cd,ce)for cf=1,2 do for cg,ch in cd do
local ci=cc[cg]if ci then if(ci.Early==true)==(cf==1)then cb(ci,ch)end elseif cf
==2 then ce[cg]=ch end end end end function a1:_serialize()local cd={}for ce,cf
in self.UnclaimedValues do cd[ce]=cf end for ce,cf in self.Flags do local cg=ca(
cf)if cg~=nil then cd[ce]=cg end end return e:JSONEncode(cd)end function a1:
_deserialize(cd)local ce,cf=pcall(e.JSONDecode,e,cd)if not ce or type(cf)~=
'table'then return false end cc(self.Flags,cf,self.UnclaimedValues)return true
end function a1:GetFlag(cd)return self.Flags[cd]end function a1:OnFlag(cd,ce,cf)
local cg=self.Flags[cd]if cg and cg.OnChanged then return cg:OnChanged(ce,cf)end
self.PendingFlags=self.PendingFlags or{}local ch=self.PendingFlags[cd]if not ch
then ch={}self.PendingFlags[cd]=ch end return aC(ch,ce,cf)end function a1:
ListConfigs()local cd={}if typeof(listfiles)=='function'and typeof(isfolder)==
'function'and isfolder(b6)then local ce=b6==b5 for cf,cg in listfiles(b6)do
local ch=string.match(cg,'([^/\\]+)%.json$')if ch and not(ce and(ch==
'favourites'or ch=='plugins'or ch=='layout'))then table.insert(cd,ch)end end
else for ce in b4 do table.insert(cd,ce)end end table.sort(cd)return cd end
local cd=function(cd,ce)if typeof(writefile)=='function'then b9(b6)writefile(b7(
cd),ce)else b4[cd]=ce end end function a1:SaveConfig(ce)cd(ce,self:_serialize())
end function a1:ReadConfig(ce)if typeof(readfile)=='function'and typeof(isfile)
=='function'and isfile(b7(ce))then return readfile(b7(ce))end return b4[ce]end
function a1:LoadConfig(ce)local cf=self:ReadConfig(ce)if cf then return self:
_deserialize(cf)end return false end function a1:DeleteConfig(ce)if typeof(
delfile)=='function'and typeof(isfile)=='function'and isfile(b7(ce))then
delfile(b7(ce))end b4[ce]=nil end local ce local cf=function()if typeof(readfile
)=='function'and typeof(isfile)=='function'then local cf=b8'autoload.txt'return
isfile(cf)and readfile(cf)or nil end return ce end local cg=function(cg)if
typeof(writefile)~='function'then ce=cg elseif cg then b9(b5)writefile(b8
'autoload.txt',cg)elseif typeof(delfile)=='function'and typeof(isfile)==
'function'and isfile(b8'autoload.txt')then delfile(b8'autoload.txt')end end
local ch={Path='Blossom/layout.json',Memory={}}function ch.read()local ci=ch.
Memory if typeof(readfile)=='function'and typeof(isfile)=='function'and isfile(
ch.Path)then local cj,ck=pcall(function()return e:JSONDecode(readfile(ch.Path))
end)ci=cj and type(ck)=='table'and ck or{}end local cj={}for ck,cl in ci do if
type(cl)=='table'and type(cl[1])=='number'and type(cl[2])=='number'then cj[ck]=
table.clone(cl)end end return cj end function ch.write(ci)if typeof(writefile)~=
'function'then ch.Memory=table.clone(ci)return end pcall(function()b9(b5)
writefile(ch.Path,e:JSONEncode(ci))end)end function a1:_notePlace(ci,cj)local ck
=self.PlaceNames[ci]if not ck then return end cj=cj or ci.Position local cl={cj.
X.Offset,cj.Y.Offset}if ci==self.Holder then cl[3],cl[4]=self.Width,self.Height
end self.Places[ck]=cl end function a1:_savePlaces()ch.write(self.Places)end
local ci={Path='Blossom/favourites.json',Memory={}}function ci.read()if typeof(
readfile)=='function'and typeof(isfile)=='function'then if not isfile(ci.Path)
then return{}end local cj,ck=pcall(function()return e:JSONDecode(readfile(ci.
Path))end)local cl={}if cj and type(ck)=='table'then for cm,cn in ck do if type(
cn)=='string'then table.insert(cl,cn)end end end return cl end return table.
clone(ci.Memory)end function ci.write(cj)if typeof(writefile)~='function'then ci
.Memory=table.clone(cj)return end b9(b5)writefile(ci.Path,e:JSONEncode(cj))end
local cj=function(cj)if type(cj)=='table'then return table.clone(cj)end return
cj end local ck=function(ck)if ck.Swatch then return{Value=ck.Value,Alpha=ck.
Alpha,Animation=ck.Animation}end if ck.Chip~=nil then return{Key=ck.Key,Mode=ck.
Mode}end return{Value=cj(ck.Value)}end local cl=function(cl,cm,cn)if cl.Swatch
then cl.Animation=cm.Animation cl:Set(cm.Value,cm.Alpha,cn)elseif cl.Chip~=nil
then cl.Mode=cm.Mode cl:Set(cm.Key)else cl:Set(cj(cm.Value),cn)end end local cm=
function(cm)local cn=cm.ResetTo if cm.Swatch then return{Color=cn.Value:ToHex(),
Alpha=cn.Alpha}end if cm.Chip~=nil then return{Key=cn.Key and cn.Key.Name or
false,Mode=cn.Mode}end if cm.Multi then local co={}for cp,cq in cn.Value do if
cq then table.insert(co,cp)end end return co end return cn.Value end
local function cn(co,cp)if type(co)~='table'or type(cp)~='table'then return co==
cp end if#co>0 or#cp>0 then co,cp=table.clone(co),table.clone(cp)table.sort(co,
function(cq,cr)return tostring(cq)<tostring(cr)end)table.sort(cp,function(cq,cr)
return tostring(cq)<tostring(cr)end)end for cq,cr in co do if not cn(cr,cp[cq])
then return false end end for cq in cp do if co[cq]==nil then return false end
end return true end local co='CT2:'local cp=
[[ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_]]local cq=
function(cq)local cr=7 for cs=1,#cq do cr=(cr*131+string.byte(cq,cs))%16777213
end local cs=''for ct=1,4 do local cu=cr%64 cs..=string.sub(cp,cu+1,cu+1)cr=math
.floor(cr/64)end return cs end local cr=function(cr)local cs={}for ct in cr do
local cu=cq(ct)if cs[cu]==nil then cs[cu]=ct else cs[cu]=false end end return cs
end local cs=function(cs,ct)if cs.Swatch then if ct.Animation then return`{ct.
Color}:{ct.Alpha or 0}:{ct.Animation}`end return if(ct.Alpha or 0)==0 then ct.
Color else`{ct.Color}:{ct.Alpha}`end if cs.Chip~=nil then return`{ct.Key or''}:{
ct.Mode or''}`end if type(ct)=='number'then return math.round(ct*10000)/10000
end return ct end local ct=function(ct,cu)if ct.Swatch then local cv,cw,cx=
string.match(cu,'^(%x+):?([^:]*):?(.*)$')return{Color=cv,Alpha=tonumber(cw)or 0,
Animation=cx}end if ct.Chip~=nil then local cv,cw=string.match(cu,
'^([^:]*):(.*)$')return{Key=cv~=''and cv or false,Mode=cw~=''and cw or nil}end
return cu end function a1:ExportConfig(cu)local cv=cu and self:ReadConfig(cu)or
self:_serialize()local cw,cx=pcall(e.JSONDecode,e,cv)if not cw or type(cx)~=
'table'then return nil end local cy=cr(self.Flags)local cz,cA,cB={},{},{}for cC,
cD in cx do if string.find(cC,'/Collapsed$')then continue end local cE=self.
Flags[cC]if not cE then continue end if cE.ThemeKey then local cF=self.
ThemeDropdown local cG=o[cF and cx[cF.Flag]or self.ThemeName]local cH=cG and cG[
cE.ThemeKey]if cH and(cD.Alpha or 0)==0 and not cD.Animation and cD.Color==cH:
ToHex()then continue end elseif cE.ResetTo then if cn(cD,cm(cE))then continue
end elseif type(cD)=='table'and next(cD)==nil then continue end local cF=cq(cC)
local cG=if cy[cF]==cC then cF else'='..cC if type(cD)=='boolean'and cG==cF then
table.insert(cD and cz or cA,cG)else cB[cG]=cs(cE,cD)end end table.sort(cz)table
.sort(cA)local cC=next(cB)and e:JSONEncode(cB)or''return`{co}{table.concat(cz)}:{
table.concat(cA)}:{cC}`end local cu=function(cu,cv)local cw,cx,cy=string.match(
cv,'CT2:([%w%-_]*):([%w%-_]*):(.*)')if not cw or#cw%4~=0 or#cx%4~=0 then return
nil end local cz={}local cA=string.find(cy,'^%s*{')if cA then local cB=string.
match(cy,'^%s*(%b{})')if not cB then return nil end local cC,cD=pcall(e.
JSONDecode,e,cB)if not cC or type(cD)~='table'then return nil end cz=cD elseif
cy~=''and not string.find(cy,'^[%s`"\']')then return nil end local cB=cr(cu)
local cC={}local cD=cw~=''or cx~=''or next(cz)~=nil for cE in string.gmatch(cw,
'....')do if cB[cE]then cC[cB[cE] ]=true end end for cE in string.gmatch(cx,
'....')do if cB[cE]then cC[cB[cE] ]=false end end for cE,cF in cz do if string.
sub(cE,1,1)=='='then local cG=string.sub(cE,2)local cH=cu[cG]cC[cG]=if cH and
type(cF)=='string'then ct(cH,cF)else cF elseif cB[cE]then local cG=cu[cB[cE] ]
local cH,cI=pcall(ct,cG,cF)if cH then cC[cB[cE] ]=cI end end end if cD and next(
cC)==nil then return nil end return cC end function a1:ImportConfig(cv,cw)if
type(cw)~='string'then return nil end local cx,cy,cz if string.find(cw,co,1,true
)then cx,cy=true,cu(self.Flags,cw)else local cA,cB=pcall(e.JSONDecode,e,cw)if
not cA or type(cB)~='table'then return nil end cx=cB.Format=='Changes'cz=true cy
=cB if cx then cy=cB.Values end end if type(cy)~='table'then return nil end
local cA=false for cB in cy do if self.Flags[cB]then cA=true break end end if
not cA and not(cx and next(cy)==nil)then return nil end cv=string.gsub(cv or'',
'[\\/:*?"<>|%.%c]','')cv=string.match(cv,'^%s*(.-)%s*$')if cv==''then cv=
'Imported'end local cB={}for cC,cD in self:ListConfigs()do cB[string.lower(cD)]=
true end local cC,cD=cv,1 while cB[string.lower(cC)]do cD+=1 cC=cv..' '..cD end
if cx then local cE=self.ThemeDropdown if cE and not cz then local cF=cy[cE.Flag
]or cE.ResetTo.Value self:ApplyTheme(cF,true)cE:Set(cF,true)for cG,cH in self.
Flags do if cH.ThemeKey then cH.Animation='None'end end end for cF,cG in self.
Flags do if cy[cF]~=nil or not cG.ResetTo or cG.ThemeKey or cG==cE then continue
end if cz and cG.Menu then continue end pcall(cl,cG,cG.ResetTo)end table.clear(
self.UnclaimedValues)end cc(self.Flags,cy,self.UnclaimedValues)self:SaveConfig(
cC)return cC end local cv={Toggle=true,Keybind=true,Colorpicker=true,Slider=true
,RangeSlider=true,Dropdown=true,PlayerDropdown=true,Chips=true,Button=true,
Textbox=true,Listbox=true,Segmented=true,Number=true,PlayerList=true}function a3
:_removeItem(cw)local cx=self.Window local cy=table.find(self.Items,cw)if cy
then table.remove(self.Items,cy)end cy=table.find(cx.Index,cw)if cy then table.
remove(cx.Index,cy)end cx.FlagOwners[cw],cx.MenuOwners[cw]=nil,nil cw.Frame:
Destroy()self:Layout(false)end function a3:_destroy()local cw,cx=self.Window,
self.Column local cy=table.find(cx.Sections,self)if cy then table.remove(cx.
Sections,cy)end cy=table.find(cw.Sections,self)if cy then table.remove(cw.
Sections,cy)end self.Root:Destroy()cx:Layout(true)end function a1:_track(cw,cx,
cy,cz)if not cv[cw]then return end local cA=cz.Item self.MenuOwners[cA]=cz cz.
MenuSpec={Method=cw,Section=cx,Options=cy}if type(cz.Set)~='function'then return
end cz.ResetTo=ck(cz)if cz.Color then cz.Color.ResetTo=ck(cz.Color)end if cz.
Keybind then cz.Keybind.ResetTo=ck(cz.Keybind)end function cz:Reset()cl(cz,cz.
ResetTo)if cz.Color then cl(cz.Color,cz.Color.ResetTo)end if cz.Keybind then cl(
cz.Keybind,cz.Keybind.ResetTo)end end local cB=cz.Flag if cB and self.
FavouritesOn and not self.FavMirrors[cB]and table.find(self.Favourites,cB)then
table.insert(self.FavQueue,cz)if#self.FavQueue==1 then task.defer(function()
local cC=self.FavQueue self.FavQueue={}if self.Screen.Parent==nil then return
end table.sort(cC,function(cD,cE)return table.find(self.Favourites,cD.Flag)<
table.find(self.Favourites,cE.Flag)end)for cD,cE in cC do local cF,cG=pcall(self
._mirror,self,cE)if not cF then warn('Blossom: could not restore favourite '..
tostring(cE.Flag)..': '..tostring(cG))end end end)end end end function a1:
_mirror(cw)local cx,cy=cw.MenuSpec,cw.Flag if not(cx and cy and self.
FavouritesOn)or self.FavMirrors[cy]then return end local cz=cx.Section local cA=
cz.Tab.Name..' / '..cz.Name local cB=self.FavTab if not cB then cB=self:Tab{Name
='Favourites',Icon='layout'}self.FavTab=cB end local cC=self.FavGroups[cA]if not
cC then local cD=#cB.Columns[1].Sections<=#cB.Columns[2].Sections and 1 or 2 cC=
{Section=cB:Section{Name=cA,Side=cD,NoSave=true},Count=0,Title=cA}self.FavGroups
[cA]=cC end local cD=false local cE local cF=function()if cD or not cE then
return end cD=true local cF,cG=pcall(function()cl(cE,ck(cw),true)end)cD=false if
not cF then warn('Blossom: favourite sync failed: '..tostring(cG))end end local
cG=function()if cD or not cE then return end cD=true local cG,cH=pcall(function(
)cl(cw,ck(cE))end)cD=false if not cG then warn(
'Blossom: favourite sync failed: '..tostring(cH))end end local cH=table.clone(cx
.Options)cH.NoSave,cH.Flag,cH.DependsOn,cH.DependsValue=true,nil,nil,nil cH.
Settings,cH.Color,cH.ColorCallback,cH.Keybind,cH.Callback=nil,nil,nil,nil,cG cH.
NoBind=true if type(cH.Options)=='table'then cH.Options=table.clone(cw.Options
or cH.Options)end if cx.Method=='Keybind'then cH.Callback=nil end local cI=cx.
Method=='PlayerDropdown'and'Dropdown'or cx.Method local cJ=#self.ResizeJobs cE=
cC.Section[cI](cC.Section,cH)local cK={}for cL=cJ+1,#self.ResizeJobs do table.
insert(cK,self.ResizeJobs[cL])end for cL=#self.Index,1,-1 do if self.Index[cL].
Section==cC.Section then table.remove(self.Index,cL)end end cC.Count+=1 cE.
MirrorOf=cw function cE:Reset()cw:Reset()end if cE.Chip~=nil then cE.
OnKeyChanged=cG end local cL={Set=rawget(cw,'Set'),Callback=cw.Callback,
OnKeyChanged=cw.OnKeyChanged,SetOptions=rawget(cw,'SetOptions')}cw.Set=function(
cM,...)local cN=cL.Set(cM,...)cF()return cN end cw.Callback=function(...)cF()if
cL.Callback then cL.Callback(...)end end if cw.Chip~=nil then cw.OnKeyChanged=
function()if cL.OnKeyChanged then cL.OnKeyChanged()end cF()end end if cL.
SetOptions and cE.SetOptions then cw.SetOptions=function(cM,cN)cL.SetOptions(cM,
cN)cE:SetOptions(table.clone(cN or{}))cF()end end cw.Mirror=cE self.FavMirrors[
cy]={Object=cw,Mirror=cE,Group=cC,Previous=cL,Jobs=cK}cF()end function a1:
_unmirror(cw)local cx=self.FavMirrors[cw]if not cx then return end self.
FavMirrors[cw]=nil local cy,cz,cA,cB=cx.Object,cx.Mirror,cx.Group,cx.Previous cy
.Set,cy.Callback,cy.OnKeyChanged,cy.SetOptions=cB.Set,cB.Callback,cB.
OnKeyChanged,cB.SetOptions cy.Mirror=nil local cC=cz.Item if self.OpenDropdown==
cz then cz:Toggle(false)end local cD=self.ActivePopup if cD and cD.Anchor and cD
.Anchor:IsDescendantOf(cC.Frame)then self:ClosePopup()end if self.Listening==cz
then self.Listening=nil end for cE,cF in{self.Binds,self.Colors}do local cG=
table.find(cF,cz)if cG then table.remove(cF,cG)end end for cE,cF in cz.Pills or{
}do self.FlagOwners[cF.Entry]=nil end if typeof(cz.Panel)=='Instance'then cz.
Panel:Destroy()end for cE,cF in cx.Jobs do local cG=table.find(self.ResizeJobs,
cF)if cG then table.remove(self.ResizeJobs,cG)end end for cE=#(self.Lockers or{}
),1,-1 do if self.Lockers[cE].Item==cC then table.remove(self.Lockers,cE)end end
cA.Section:_removeItem(cC)cA.Count-=1 if cA.Count<=0 then cA.Section:_destroy()
self.FavGroups[cA.Title]=nil end end function a1:Favourite(cw,cx)if type(cw)==
'string'then cw=self.Flags[cw]end if type(cw)~='table'then return false end cw=
cw.MirrorOf or cw local cy=cw.Flag if not cy or not self.FavouritesOn or not cw.
MenuSpec or cw.MenuSpec.Method=='PlayerList'then return false end local cz=table
.find(self.Favourites,cy)if cx==nil then cx=cz==nil end if cx and not cz then
table.insert(self.Favourites,cy)self:_mirror(cw)ci.write(self.Favourites)elseif
not cx and cz then table.remove(self.Favourites,cz)self:_unmirror(cy)ci.write(
self.Favourites)end return cx==true end function a1:IsFavourite(cw)if type(cw)==
'string'then cw=self.Flags[cw]end cw=type(cw)=='table'and(cw.MirrorOf or cw)or
nil return cw~=nil and cw.Flag~=nil and table.find(self.Favourites,cw.Flag)~=nil
end function a1:_buildElementMenu()local cw,cx,cy=n.Pad,n.Gap,n.InputH local cz=
172 local cA=cz-cw*2 local cB,cC,cD=self:_popupFrame(cz,cw*2+cy)local cE={Frame=
cB,Fader=aV(cB,cC,16),Target=nil,Rows={},Width=cz}local cF=function(cF,cG,cH,cI)
local cJ=al('TextButton',{Size=i(cA-2,cy-2),Radius=n.Radius,Border='Outline',
BackgroundTransparency=0,Visible=false},cC)a0(cJ,'Element')au(cJ)table.insert(cD
,cJ)aX(cJ,cG,14,'Text','Element',{Position=i(8,5)})local cK=an(cJ,{Text=cH,X=28,
RowH=cy-2,Right=6,Truncate=Enum.TextTruncate.AtEnd})cJ.MouseButton1Click:
Connect(function()local cL=cE.Target self:ClosePopup()if cL then cI(cL)end end)
cE.Rows[cF]={Button=cJ,Caption=cK}end local cG=function(cG)return(cG.MirrorOf or
cG).Keybind end cF('Bind','key','Set Keybind',function(cH)local cI=cG(cH)self:
_Listen(cI)if cH.MirrorOf then self:Notify{Title='Keybind',Text=
'Press a key for '..(cI.Name or'it')..'. Escape clears it.'}end end)cF('Mode',
'gear','Mode: Toggle',function(cH)local cI=cG(cH)cI.Mode=cI.Mode=='Hold'and
'Toggle'or'Hold'aE(cI,cI.Key,cI.Mode)end)cF('Unbind','reset','Clear Keybind',
function(cH)cG(cH):Set(nil)end)cF('Reset','reset','Reset',function(cH)cH:Reset()
end)cF('Favourite','check','Favourite',function(cH)self:Favourite(cH)end)cF(
'Copy','file','Copy Flag',function(cH)local cI=cH.MirrorOf or cH if cI.Flag and
typeof(setclipboard)=='function'then setclipboard(cI.Flag)end end)self.
ElementMenu=cE end function a1:OpenElementMenu(cw,cx)local cy=self.ElementMenu
local cz=cw.MirrorOf or cw local cA={}local cB=cz.Keybind if cB then table.
insert(cA,'Bind')ai(cy.Rows.Bind.Caption,cB.Key and('Key: '..a7(cB.Key))or
'Set Keybind')if cB.Key then table.insert(cA,'Mode')table.insert(cA,'Unbind')ai(
cy.Rows.Mode.Caption,'Mode: '..cB.Mode)end end if cw.Reset then table.insert(cA,
'Reset')end if self.FavouritesOn and cz.Flag and cz.MenuSpec and cz.MenuSpec.
Method~='PlayerList'then table.insert(cA,'Favourite')end if cz.Flag and typeof(
setclipboard)=='function'then table.insert(cA,'Copy')end if#cA==0 then return
false end local cC,cD,cE=n.Pad,n.Gap,n.InputH cy.Target=cw for cF,cG in cy.Rows
do cG.Button.Visible=false end for cF,cG in cA do local cH=cy.Rows[cG]cH.Button.
Position=i(cC+1,cC+1+(cF-1)*(cE+cD))cH.Button.Visible=true end ai(cy.Rows.
Favourite.Caption,self:IsFavourite(cz)and'Unfavourite'or'Favourite')cy.Frame.
Size=i(cy.Width,cC*2+#cA*cE+(#cA-1)*cD)return self:_openPopup(cy,cw.Item.Frame,
cx+g(2,2))end function a1:_elementMenuAt(cw)if not self.Visible or self.
ActiveDialog or self.Search.Open or self.Listening or not self.CurrentTab then
return false end if self.ActivePopup and aL(self.ActivePopup.Frame,cw,6)then
return false end local cx=self.OpenDropdown if cx and aL(cx.Panel,cw)then return
false end local cy=self.ShownPanel local cz=cy and aL(cy.Frame,cw)local cA,cB=(
math.huge)for cC,cD in self.MenuOwners do local cE=cC.Frame if cC.Visible and
not cC.Locked and cE.Parent and aL(cE,cw)and aP(cE)then local cF if cz then cF=
cE:IsDescendantOf(cy.Frame)else cF=cE:IsDescendantOf(self.CurrentTab.Page)and
not(cy and cE:IsDescendantOf(cy.Frame))local cG=cE.Parent while cF and cG and cG
~=self.CurrentTab.Page do if cG:IsA'ScrollingFrame'and not aL(cG,cw)then cF=
false end cG=cG.Parent end end if cF then local cG=cD.Chip or(cD.Keybind and cD.
Keybind.Chip)if cG and cG.Visible and aL(cG,cw)then return false end local cH=cE
.AbsoluteSize if cH.X*cH.Y<cA then cB,cA=cD,cH.X*cH.Y end end end end if not cB
then return false end if cx then cx:Toggle(false)end self:_hideTip()return self:
OpenElementMenu(cB,cw)end local cw='Blossom/Plugins'local cx='Plugins'local cy={
Path='Blossom/plugins.json',Memory={}}function cy.read()if typeof(readfile)==
'function'and typeof(isfile)=='function'then if not isfile(cy.Path)then return{}
end local cz,cA=pcall(function()return e:JSONDecode(readfile(cy.Path))end)local
cB={}if cz and type(cA)=='table'and type(cA.Disabled)=='table'then for cC,cD in
cA.Disabled do if type(cD)=='string'then cB[cD]=true end end end return cB end
return table.clone(cy.Memory)end function cy.write(cz)if typeof(writefile)~=
'function'then cy.Memory=table.clone(cz)return end local cA={}for cB in cz do
table.insert(cA,cB)end table.sort(cA)b9(b5)writefile(cy.Path,e:JSONEncode{
Disabled=cA})end local cz={Notify=true,Dialog=true,GetFlag=true,OnFlag=true,
SelectTab=true,SetVisible=true,SaveConfig=true,LoadConfig=true,ListConfigs=true}
local cA=function(cA)return string.match(cA,'([^/\\]+)%.luau?$')end function a1:
_scanPlugins()local cB,cC={},{}local cD=function(cD,cE)if cC[cD]then return end
cC[cD]=true local cF=self.PluginByName[cD]or{Name=cD,Loaded=false,Cleanup={}}cF.
Source,cF.Path=cE.Source,cE.Path self.PluginByName[cD]=cF table.insert(cB,cF)end
for cE,cF in self.PluginSources do if type(cE)=='string'then cD(cE,{Source=cF})
end end if self.PluginFolderOn and typeof(listfiles)=='function'and typeof(
isfolder)=='function'then if not isfolder(cw)and typeof(makefolder)=='function'
then pcall(b9,cw)end local cE,cF=pcall(listfiles,cw)if cE and type(cF)=='table'
then for cG,cH in cF do local cI=cA(cH)if cI then cD(cI,{Path=cH})end end end
end table.sort(cB,function(cE,cF)return string.lower(cE.Name)<string.lower(cF.
Name)end)for cE,cF in self.PluginByName do if not cC[cE]then self:UnloadPlugin(
cE)self.PluginByName[cE]=nil end end self.Plugins=cB end local cB=function(cB)
local cC=cB.Cleanup cB.Cleanup={}for cD=#cC,1,-1 do local cE=cC[cD]local cF,cG=
pcall(function()if type(cE)=='function'then cE()elseif type(cE)=='thread'then
task.cancel(cE)else cE:Disconnect()end end)if not cF then warn((
'Blossom: plugin %s cleanup failed: %s'):format(cB.Name,tostring(cG)))end end
end function a1:_pluginContext(cC)local cD=self local cE={Name=cC.Name,Path=cC.
Path}cE.Window=setmetatable({},{__index=function(cF,cG)if cG=='Flags'then return
cD.Flags end if cz[cG]then return function(cH,...)return cD[cG](cD,...)end end
return nil end,__newindex=function()error('Plugin.Window is read-only',2)end})
function cE:Tab(cF)if cC.Tab then warn((
'Blossom: plugin %s already has a tab; each plugin gets one'):format(cC.Name))
return cC.Tab end cF=table.clone(cF or{})cF.Name=cF.Name or cC.Name cF.Category=
cx local cG=cD.LastCategory local cH=cD:Tab(cF)cD.LastCategory=cG cH.Plugin=cC
cC.Tab=cH return cH end function cE:Connect(cF,cG)local cH=cF:Connect(cG)table.
insert(cC.Cleanup,cH)return cH end function cE:Spawn(cF,...)local cG=task.spawn(
cF,...)table.insert(cC.Cleanup,cG)return cG end function cE:OnUnload(cF)table.
insert(cC.Cleanup,cF)end function cE:IsLoaded()return cC.Loaded and cC.Context==
cE end return cE end function a1:_pluginStatus(cC)local cD=self.PluginRows and
self.PluginRows[cC.Name]if not cD then return end local cE if cC.Error then cE=
'Error: '..cC.Error elseif cC.Loaded then cE=cC.Tab and('Loaded, in the %s tab')
:format(cC.Tab.Name)or'Loaded, no tab'else cE='Off'end cD.Toggle:Set(cC.Loaded
or(cC.Error~=nil and not self.PluginsOff[cC.Name]),true)cD.Toggle:
SetDescription(cE)end function a1:LoadPlugin(cC)local cD=self.PluginByName[cC]if
not cD then return false,'no plugin named '..tostring(cC)end if cD.Loaded then
return true end local cE,cF if type(cD.Source)=='function'then cE=cD.Source else
local cG=cD.Source if cD.Path then local cH,cI=pcall(readfile,cD.Path)if cH then
cG=cI else cF=tostring(cI)end end if cG and not cF then if typeof(loadstring)~=
'function'then cF='this executor has no loadstring'else cE,cF=loadstring(cG,'='
..cC)end end end if cE then local cG=self:_pluginContext(cD)cD.Loaded,cD.Context
,cD.Error=true,cG,nil local cH,cI=#self.ResizeJobs,#self.Connections local cJ,cK
=pcall(cE,cG)if cJ and type(cK)=='function'then cJ,cK=pcall(cK,cG)end cD.
ResizeJobs=table.move(self.ResizeJobs,cH+1,#self.ResizeJobs,1,{})cD.Connections=
table.move(self.Connections,cI+1,#self.Connections,1,{})if cJ then for cL,cM in
self.Flags do local cN=self.UnclaimedValues[cL]if cN~=nil and cD.Tab and self:
_ownedByTab(cM,cD.Tab)then self.UnclaimedValues[cL]=nil cb(cM,cN)end end self:
_pluginStatus(cD)return true end cF=cK self:UnloadPlugin(cC)end cD.Error=
tostring(cF)warn(('Blossom: plugin %s failed: %s'):format(cC,cD.Error))self:
Notify{Text=('Plugin "%s" failed to load.'):format(cC),Icon='cube'}self:
_pluginStatus(cD)return false,cD.Error end function a1:UnloadPlugin(cC)local cD=
self.PluginByName[cC]if not cD or not cD.Loaded then return end cD.Loaded,cD.
Context=false,nil cB(cD)for cE,cF in cD.Connections or{}do pcall(function()cF:
Disconnect()end)local cG=table.find(self.Connections,cF)if cG then table.remove(
self.Connections,cG)end end for cE,cF in cD.ResizeJobs or{}do local cG=table.
find(self.ResizeJobs,cF)if cG then table.remove(self.ResizeJobs,cG)end end cD.
Connections,cD.ResizeJobs=nil,nil if cD.Tab then self:_removeTab(cD.Tab)cD.Tab=
nil end self:_pluginStatus(cD)end function a1:SetPluginEnabled(cC,cD)if not self
.PluginByName[cC]then return false end self.PluginsOff[cC]=(not cD)or nil cy.
write(self.PluginsOff)if cD then return self:LoadPlugin(cC)end self.PluginByName
[cC].Error=nil self:UnloadPlugin(cC)return true end function a1:ReloadPlugins()
for cC,cD in self.Plugins do self:UnloadPlugin(cD.Name)end self:_scanPlugins()
self:_syncPluginRows()for cC,cD in self.Plugins do cD.Error=nil if not self.
PluginsOff[cD.Name]then self:LoadPlugin(cD.Name)end end for cC,cD in self.
Plugins do self:_pluginStatus(cD)end end function a1:_ownedByTab(cC,cD)if type(
cC)~='table'then return false end local cE=cD.Page for cF,cG in{'Frame','Swatch'
,'Chip','Root','Scroll'}do local cH=rawget(cC,cG)if typeof(cH)=='Instance'then
if cH:IsDescendantOf(cE)then return true end for cI,cJ in cD.Panels or{}do if cH
:IsDescendantOf(cJ.Frame)then return true end end end end local cF=rawget(cC,
'Item')or rawget(cC,'Owner')return type(cF)=='table'and cF~=cC and self:
_ownedByTab(cF,cD)end function a1:_removeTab(cC)local cD=function(cD)return self
:_ownedByTab(cD,cC)end local cE=function(cE)if not cE then return end for cF=#cE
,1,-1 do if cD(cE[cF])then table.remove(cE,cF)end end end self:CloseFloating()if
self.Search and self.Search.Open then self:CloseSearch()end if self.Listening
and cD(self.Listening)then self.Listening=nil end for cF,cG in self.FavMirrors
do if cD(cG.Object)then self:_unmirror(cF)end end cE(self.FavQueue)for cF,cG in
self.Flags do if cD(cG)then local cH=ca(cG)if cH~=nil then self.UnclaimedValues[
cF]=cH end if cG.Listeners then for cI,cJ in cG.Listeners do if cJ.Connected
then self.PendingFlags=self.PendingFlags or{}self.PendingFlags[cF]=self.
PendingFlags[cF]or{}cJ.List=self.PendingFlags[cF]table.insert(cJ.List,cJ)end end
end self.Flags[cF]=nil end end for cF,cG in table.clone(self.Binds)do if cD(cG)
and self.HotkeyEntries[cG]then self:SetHotkeyActive(cG,false)end end cE(self.
Binds)cE(self.Colors)cE(self.Index)cE(self.Dependents)cE(self.Lockers)cE(self.
Sections)cE(self.Columns)for cF,cG in{self.FlagOwners,self.MenuOwners}do for cH
in cG do if cD(cH)then cG[cH]=nil end end end local cF=table.find(self.Tabs,cC)
if cF then table.remove(self.Tabs,cF)end for cG,cH in self.CategoryList do local
cI=table.find(cH.Tabs,cC)if cI then table.remove(cH.Tabs,cI)if#cH.Tabs==0 then
cH.Label:Destroy()table.remove(self.CategoryList,table.find(self.CategoryList,cH
))if self.LastCategory==cH then self.LastCategory=self.CategoryList[#self.
CategoryList]end end break end end cF=table.find(self.RootTabs,cC)if cF then
table.remove(self.RootTabs,cF)end if self.CurrentTab==cC then self.CurrentTab=
nil local cG=self.Tabs[1]if cG then self:SelectTab(cG,true)else self.Indicator.
Visible=false end end cC.Button:Destroy()cC.Page:Destroy()for cG,cH in cC.Panels
or{}do ac(cH)ac(cH.Fader.Group)cH.Frame:Destroy()end self:Relayout()end function
a1:_syncPluginRows()local cC=self.PluginSection if not cC then return end self.
PluginRows=self.PluginRows or{}for cD,cE in self.PluginRows do if not self.
PluginByName[cD]then cC:_removeItem(cE.Toggle.Item)self.PluginRows[cD]=nil end
end for cD,cE in self.Plugins do if not self.PluginRows[cE.Name]then local cF=cE
.Name local cG=cC:Toggle{Name=cF,Default=not self.PluginsOff[cF],NoSave=true,
Description='Off',Callback=function(cG)self:SetPluginEnabled(cF,cG)end}self.
PluginRows[cF]={Toggle=cG}self:_pluginStatus(cE)end end local cD=self.
PluginEmpty and self.PluginEmpty.Item if cD and cD.Visible~=(#self.Plugins==0)
then bJ(cD,#self.Plugins==0,true)end end function a1:_buildPluginSection(cC)
local cD=cC:Section{Name='Plugins',Icon='cube',Side=2}self.PluginSection=cD cD:
Button{Name='Reload Plugins',Callback=function()self:ReloadPlugins()end}self.
PluginEmpty=cD:Paragraph{Text='No plugins yet. Put .lua files in '..cw..
' and press Reload.'}self:_syncPluginRows()end function a1:BuildSettings(cC)
local cD local cE=cf()local cF,cG=cE~=nil,cE local cH local cI=cC:Section{Name=
'Profiles',Icon='cube',Side=1}cI:Label{Name='Configs'}local cJ=cI:Listbox{Height
=177,Empty='No configs yet',Options=self:ListConfigs(),Callback=function(cJ)cD=
cJ end}local cK=cI:Textbox{Placeholder='Config name',NoSave=true}local cL=
function()local cL=self:ListConfigs()cJ:SetOptions(cL)cH:SetOptions(cL)end cI:
Button{Name='Create',Callback=function()local cM=cK.Instance.Text if cM==''then
self:Notify{Text='Enter a config name first.'}return end if table.find(self:
ListConfigs(),cM)then self:Notify(('"%s" exists, use Overwrite.'):format(cM))
return end self:SaveConfig(cM)cL()self:Notify(('Created "%s".'):format(cM))end}
cI:Button{Name='Load',Callback=function()if cD and self:LoadConfig(cD)then self:
Notify(('Loaded "%s".'):format(cD))end end}cI:Button{Name='Delete',Callback=
function()if cD then self:DeleteConfig(cD)self:Notify(('Deleted "%s".'):format(
cD))cD=nil cJ:Set(nil,true)cL()end end}cI:Button{Name='Overwrite',Callback=
function()if cD then self:SaveConfig(cD)self:Notify(('Overwrote "%s".'):format(
cD))end end}cI:Divider()local cM=cI:Textbox{Placeholder=
'Copy a config, press Import',NoSave=true}cI:Button{Name='Import',Callback=
function()local cN=cM.Instance.Text if cN==''and typeof(getclipboard)==
'function'then local cO,cP=pcall(getclipboard)if cO and type(cP)=='string'then
cN=cP end end local cO=self:ImportConfig(cK.Instance.Text,cN)if not cO then self
:Notify{Text=cN==''and'Paste a config into the box first.'or
'That text is not a config for this menu.'}return end cM:Set('',true)cL()self:
Notify(('Imported "%s" and loaded it.'):format(cO))end}cI:Button{Name='Export',
Callback=function()local cN=self:ExportConfig(cD)if not cN then return end local
cO=cD and('"%s"'):format(cD)or'your current settings'if typeof(setclipboard)==
'function'and pcall(setclipboard,cN)then self:Notify((
'Copied %s to the clipboard.'):format(cO))else cM:Set(cN,true)self:Notify{Text=
'No clipboard here. Copy it from the box.'}end end}local cN=function()cg(cF and
cG or nil)end local cO=cC:Section{Name='Autoload',Icon='cube',Side=1}cO:Toggle{
Name='Load on start',Default=cF,NoSave=true,Callback=function(cP)cF=cP cN()end}
cH=cO:Dropdown{Name='Config',Options=self:ListConfigs(),Default=cE,Empty=
'No configs yet',NoSave=true,Callback=function(cP)cG=cP cN()end}local cP=cC:
Section{Name='Theming',Icon='cube',Side=2}local cQ=cP:Dropdown{Name='Theme',
Options=p,Default=self.ThemeName,MaxRows=11,Callback=function(cQ)if cQ~=self.
ThemeName then self:ApplyTheme(cQ)end end}cQ.Early,cQ.Menu=true,true self.
ThemeDropdown=cQ cP:Dropdown{Name='Casing',Options=r,Default='Normal',Callback=
function(cR)if cR~=w then self:SetCasing(cR)end end}.Menu=true cP:Divider()for
cR,cS in q do local cT=cS[2]local cU=cP:Colorpicker{Name=cS[1],Default=v[cT],
Callback=function(cU)self:SetThemeColor(cT,cU)end}cU.ThemeKey,cU.Menu=cT,true
table.insert(self.ThemeRows,{Key=cT,Color=cU})end local cR=cC:Section{Name=
'Menu',Icon='cube',Side=2}local cS=cR:Keybind{Name='Menu Key',Default=self.
MenuKey}cS.OnKeyChanged=function()self.MenuKey=cS.Key end cS.KeepsKey,cS.Menu=
true,true self.MenuBind=cS cR:Toggle{Name='Watermark',Default=true,Callback=
function(cT)self.Watermark.Visible=cT end}.Menu=true cR:Toggle{Name=
'Hotkey List',Default=true,Callback=function(cT)self.Hotkeys.Visible=cT end}.
Menu=true self.UnlockMouseToggle=cR:Toggle{Name='Unlock Mouse',Default=self.
UnlockMouse,Tooltip=
[[Frees the cursor while the menu is open, even in first person.]],Callback=
function(cT)self:SetUnlockMouse(cT)end}self.UnlockMouseToggle.Menu=true cR:
Toggle{Name='Instant Menu',Default=S,Tooltip=
[[Opens and closes without a fade and drags without smoothing. Lighter on your frame rate; turn off for the animations.]]
,Callback=function(cT)self:SetInstant(cT)end}if self.Version then cR:Paragraph{
Title='Version',Text=self.Version}end cR:Dropdown{Name='Font',Options=t,Default=
'Inter',Callback=function(cT)if(s[cT]or cT)~=x then self:SetFont(cT)end end}.
Menu=true cR:Dropdown{Name='Text Weight',Options=u,Default=y.Name,Callback=
function(cT)if cT~=y.Name then self:SetTextWeight(cT)end end}.Menu=true if self.
PluginsOn then self:_buildPluginSection(cC)end if cE then task.defer(function()
if self:LoadConfig(cE)then self:Notify(('Autoloaded "%s".'):format(cE))end end)
end end function a1:_buildWatermark(cC)local cD=b.LocalPlayer local cE=al(
'Frame',{Bg='Background',Size=i(298,28),Radius=n.FloatRadius,Border='Outline',
Active=true},self.Screen)table.insert(self.LogoSpots,{Parent=cE,Size=16,Position
=i(8,6),Icon=a_(self,cE,16,i(8,6))})local cF=function(cF,cG,cH)return an(cE,{
Text=cF,TextSize=cG,Weight=cH,RowH=28,W=1000})end local cG=function()return al(
'Frame',{Bg='Outline',Position=i(0,7),Size=i(1,14)},cE)end local cH,cI=cF(cC.
Script or'blossom.lua',12,Enum.FontWeight.Medium),cG()local cJ,cK=cF(cC.Build or
'release',12,Enum.FontWeight.SemiBold),cG()local cL=aX(cE,'user',13,'Text',
'Background')local cM=cF(('%s (@%s)'):format(cD.DisplayName,cD.Name),11,Enum.
FontWeight.SemiBold)local cN=cG()local cO=cF('',11,Enum.FontWeight.SemiBold)cN.
Visible,cO.Visible=false,false local cP=function()local cP=31 for cQ,cR in{{cH,
cI},{cJ,cK}}do local cS=math.ceil(cR[1].TextBounds.X)cR[1].Position=i(cP,cR[1].
Position.Y.Offset)cP+=cS+8 cR[2].Position=i(cP,7)cP+=9 end cL.Root.Position=i(cP
,7)cP+=20 local cQ=math.ceil(cM.TextBounds.X)cM.Position=i(cP,cM.Position.Y.
Offset)cP+=cQ local cR=cO.Text~=''cN.Visible,cO.Visible=cR,cR if cR then cN.
Position=i(cP+8,7)cO.Position=i(cP+17,cO.Position.Y.Offset)cP+=17+math.ceil(cO.
TextBounds.X)end cE.Size=i(cP+n.Pad,28)self:_placeOverlays()end for cQ,cR in{cH,
cJ,cM,cO}do cR:GetPropertyChangedSignal'TextBounds':Connect(cP)end self.
Watermark=cE self.PlaceNames[cE]='Watermark'self.WatermarkLayout=cP self.
WatermarkStats=cO self:_makeDraggable(cE,cE)end function a1:SetWatermarkStats(cC
)local cD=self.WatermarkStats if not cD or cD.Text==(cC or'')then return end cD.
Text=cC or''self.WatermarkLayout()end function a1:_buildHotkeys()local cC=al(
'Frame',{Size=i(200,300)},self.Screen)local cD=al('Frame',{Bg='Background',
Position=i(1,1),Size=i(88,25),Radius=n.FloatRadius,Border='Outline',Active=true}
,cC)aX(cD,'key',14,'Accent','Background',{Position=i(9,5)})local cE=an(cD,{Text=
'Hotkeys',TextSize=12,Weight=Enum.FontWeight.SemiBold,X=31,W=1000,RowH=25})local
cF=function()cD.Size=i(math.ceil(cE.TextBounds.X)+41,25)end cE:
GetPropertyChangedSignal'TextBounds':Connect(cF)cF()self.Hotkeys=cC self.
PlaceNames[cC]='Hotkeys'self:_makeDraggable(cD,cC)end function a1:Feed(cC)local
cD=self local cE,cF,cG=cC.Width or 320,cC.Rows or 8,cC.Lifetime or 12 local cH,
cI=26,22 local cJ=al('Frame',{Name='Feed',Size=i(cE,cH),Visible=false},self.
Screen)local cK=al('Frame',{Bg='Background',Size=h(1,0,1,0),Radius=n.FloatRadius
,Border='Outline',ClipsDescendants=true},cJ)aX(cK,cC.Icon or'target',14,'Accent'
,'Background',{Position=i(9,6)})an(cK,{Text=cC.Title or'Log',TextSize=12,Weight=
Enum.FontWeight.SemiBold,X=31,RowH=cH})al('Frame',{Bg='Outline',Position=i(0,cH)
,Size=h(1,0,0,1)},cK)local cL=an(cK,{Fg='InactiveText',Text=cC.Empty or
'Nothing yet',TextSize=12,X=10,Y=cH+3,RowH=cI})local cM={}for cN=1,cF do local
cO=al('Frame',{Position=i(0,cH+3+(cN-1)*cI),Size=h(1,0,0,cI),Visible=false},cK)
local cP={Frame=cO}cP.Bar=al('Frame',{BackgroundTransparency=0,Position=i(1,4),
Size=i(2,cI-8),Radius=n.SmallRadius},cO)cP.Clock=an(cO,{Fg='InactiveText',
TextSize=11,X=10,W=52,RowH=cI})cP.Tag=al('TextLabel',{TextSize=11,Weight=Enum.
FontWeight.SemiBold,Position=i(64,am(cI,11)),Size=i(48,cI)},cO)cP.Text=an(cO,{
TextSize=12,X=114,Right=62,RowH=cI,Truncate=Enum.TextTruncate.AtEnd})cP.Detail=
an(cO,{Fg='InactiveText',TextSize=11,X=cE-60,W=50,RowH=cI})cP.Detail.
TextXAlignment=Enum.TextXAlignment.Right cM[cN]=cP end local cN,cO={},true local
cP=false local cQ={Holder=cJ}function cQ:Add(cR)table.insert(cN,{At=os.clock(),
Clock=os.date'%H:%M:%S',Tag=cR.Tag or'',Color=cR.Color,Text=cR.Text or'',Detail=
cR.Detail or''})if#cN>cF then table.remove(cN,1)end cO=true end function cQ:
Clear()table.clear(cN)cO=true end C[function()local cR=cC.Shown==nil or cC.
Shown()==true if not cR then if#cN>0 then cQ:Clear()end if cP then cP=false cJ.
Visible=false end return end while cN[1]and os.clock()-cN[1].At>cG do table.
remove(cN,1)cO=true end local cS=cD.Visible or#cN>0 if cS~=cP then cP=cS cJ.
Visible=cS end if not cS then return end if cO then cO=false for cT,cU in cM do
local cV=cN[cT]cU.Frame.Visible=cV~=nil if cV then local cW=cV.Color or v.Accent
cU.Bar.BackgroundColor3=cW cU.Tag.TextColor3=cW ai(cU.Tag,cV.Tag)ai(cU.Clock,cV.
Clock)ai(cU.Text,cV.Text)ai(cU.Detail,cV.Detail)end end cL.Visible=#cN==0 cJ.
Size=i(cE,cH+6+math.max(#cN,1)*cI)end end]=true self.Feeds=self.Feeds or{}table.
insert(self.Feeds,cJ)self.PlaceNames[cJ]='Feed '..(cC.Title or'Log')self:
_makeDraggable(cK,cJ,function()return cD.Visible end)self:_placeOverlays()return
cQ end function a1:Panel(cC)local cD=self local cE=al('Frame',{Name=cC.Name,Size
=i(cC.Size,cC.Size),Visible=false,ZIndex=0},self.Screen)self.Squares=self.
Squares or{}table.insert(self.Squares,{Holder=cE,X=cC.X,Y=cC.Y})self.PlaceNames[
cE]='Panel '..cC.Name self:_makeDraggable(cE,cE,function()return cD.Visible end)
self:_placeOverlays()return cE end function a1:Layer(cC)return al('Frame',{Name=
cC,Size=h(1,0,1,0),ZIndex=0,Visible=false},self.Screen)end function a1:Card(cC)
local cD=self local cE,cF=cC.Width or 232,cC.Rows or 8 local cG,cH=cC.LabelWidth
or 72,cC.ValueWidth local cI,cJ,cK=26,18,44 local cL=al('Frame',{Name='Card',
Size=i(cE,cI),Visible=false},self.Screen)local cM=al('Frame',{Bg='Background',
Size=h(1,0,1,0),Radius=n.FloatRadius,Border='Outline',ClipsDescendants=true},cL)
aX(cM,cC.Icon or'target',14,'Accent','Background',{Position=i(9,6)})an(cM,{Text=
cC.Title or'Info',TextSize=12,Weight=Enum.FontWeight.SemiBold,X=31,RowH=cI})al(
'Frame',{Bg='Outline',Position=i(0,cI),Size=h(1,0,0,1)},cM)local cN=an(cM,{Fg=
'InactiveText',Text=cC.Empty or'Nothing yet',TextSize=12,X=10,Y=cI+4,RowH=cJ})
local cO=al('Frame',{Position=i(0,cI+1),Size=h(1,0,0,cK),Visible=false},cM)local
cP=al('ImageLabel',{Bg='Element',Position=i(10,7),Size=i(30,30),Radius=m},cO)
local cQ=an(cO,{Text='',TextSize=13,Weight=Enum.FontWeight.SemiBold,X=48,Y=6,
Right=10,RowH=16,Truncate=Enum.TextTruncate.AtEnd})local cR=an(cO,{Fg=
'InactiveText',Text='',TextSize=11,X=48,Y=22,Right=72,RowH=14,Truncate=Enum.
TextTruncate.AtEnd})local cS=al('TextLabel',{Text='',TextSize=11,Weight=Enum.
FontWeight.SemiBold,Position=i(cE-78,22+am(14,11)),Size=i(68,14),TextXAlignment=
Enum.TextXAlignment.Right},cO)local cT={}for cU=1,cF do local cV=al('Frame',{
Size=h(1,0,0,cJ),Visible=false},cM)local cW={Frame=cV,Shown=false}cW.Label=an(cV
,{Fg=function()return if cW.Heading then v.Accent elseif cH then v.Text else v.
InactiveText end,Text='',TextSize=12,X=10,RowH=cJ,W=not cH and cG or nil,Right=
cH and cH+14 or nil,Truncate=Enum.TextTruncate.AtEnd})cW.Value=al('TextLabel',{
Fg=function()return cW.Color or v.Text end,Text='',TextSize=12,TextTruncate=Enum
.TextTruncate.AtEnd,Position=cH and i(cE-cH-10,am(cJ,12))or i(14+cG,am(cJ,12)),
Size=cH and i(cH,cJ)or i(cE-cG-24,cJ),TextXAlignment=cH and Enum.TextXAlignment.
Right or Enum.TextXAlignment.Left},cV)cT[cU]=cW end local cU,cV=true local cW,cX
=false ae(cS,'TextColor3',function()return cV and cV.TagColor or v.Accent end)
local cY={Holder=cL}function cY:Set(cZ)cV=cZ cU=true end C[function()local cZ=cC
.Shown==nil or cC.Shown()==true local c_=cZ and(cD.Visible or cV~=nil)if c_~=cW
then cW=c_ cL.Visible=c_ end if not c_ then return end if cU then cU=false local
c0=cI+1 local c1=cV~=nil and cV.Name~=nil cO.Visible=c1 if c1 then ai(cQ,cV.Name
)ai(cR,cV.Sub or'')ai(cS,cV.Tag or'')cP.Visible=cV.UserId~=nil if cV.UserId and
cV.UserId~=cX then cX=cV.UserId cP.Image=(
'rbxthumb://type=AvatarHeadShot&id=%d&w=48&h=48'):format(cV.UserId)end cQ.
Position=i(cV.UserId and 48 or 10,cQ.Position.Y.Offset)cR.Position=i(cV.UserId
and 48 or 10,cR.Position.Y.Offset)c0+=cK end c0+=4 local c2=cV and cV.Rows or{}
for c3,c4 in cT do local c5=c2[c3]if c4.Shown~=(c5~=nil)then c4.Shown=c5~=nil c4
.Frame.Visible=c4.Shown end if c5 then if c5[2]==nil and c3>1 then c0+=7 end if
c4.Y~=c0 then c4.Y=c0 c4.Frame.Position=i(0,c0)end ai(c4.Label,c5[1])ai(c4.Value
,c5[2]or'')c4.Heading,c4.Color=c5[2]==nil,c5[3]af(c4.Label,false)af(c4.Value,
false)c0+=cJ end end cN.Visible=cV==nil if cV==nil then c0+=cJ end cL.Size=i(cE,
c0+5)af(cS,false)end end]=true self.Cards=self.Cards or{}table.insert(self.Cards
,{Holder=cL,Top=cC.Top or 0.3,Width=cE})self.PlaceNames[cL]='Card '..(cC.Title
or'Info')self:_makeDraggable(cM,cL,function()return cD.Visible end)self:
_placeOverlays()return cY end function a1:_placeOverlays()local cC=self.Screen.
AbsoluteSize if cC.X<=0 then return end for cD,cE in self.PlaceNames do local cF
=self.Places[cE]if cF then self.Moved[cD]=true cD.Position=self:_clamped(cD,cF[1
],cF[2])end end if not self.Moved[self.Holder]then self.Holder.Position=i(k(cC.X
/2),k(cC.Y/2))end if self.Watermark and not self.Moved[self.Watermark]then self.
Watermark.Position=i(k((cC.X-self.Watermark.Size.X.Offset)/2),cC.Y-44)end if
self.Hotkeys and not self.Moved[self.Hotkeys]then self.Hotkeys.Position=i(14,k((
cC.Y-300)/2))end for cD,cE in self.Feeds or{}do if not self.Moved[cE]then cE.
Position=i(14,math.max(70,k(cC.Y*0.12)))end end for cD,cE in self.Cards or{}do
if not self.Moved[cE.Holder]then cE.Holder.Position=i(cC.X-cE.Width-14,math.max(
70,k(cC.Y*cE.Top)))end end for cD,cE in self.Squares or{}do if not self.Moved[cE
.Holder]then cE.Holder.Position=i(cE.X,cE.Y)end end if self.NotifyStack and#self
.NotifyStack>0 then self:_stackNotifications()end end local cC function a1:
Destroy()R=0 for cD,cE in self.Plugins or{}do if cE.Loaded then cE.Loaded=false
cB(cE)end end for cD,cE in self.Connections do cE:Disconnect()end table.clear(C)
table.clear(U)table.clear(aO)for cD,cE in A do cE.Dead=true end table.clear(A)
table.clear(B)if M then M:Disconnect()M=nil end if aN==self then aN=nil end if
aI==self.Screen then aI=nil end self.Screen:Destroy()if cC==self then cC=nil end
local cD=typeof(getgenv)=='function'and getgenv()or nil if cD and cD.
__BlossomWindow==self then cD.__BlossomWindow=nil end end local cD={Themes=o,
ThemeOrder=p,Metrics=n,Fonts=s}local cE=function(cE)local cF=0 for cG in cE do
cF+=1 end return cF end function cD.Stats(cF)T=true local cG={Animations=#A,Jobs
=cE(C),Tracked=cE(B),Bound=cE(W),Dynamic=cE(Y),Cased=cE(Z),Hovered=cE(aO),LoopMs
=P>0 and O/P*1000 or 0}O,P=0,0 for cH,cI in Q do if cI[3]>0 then cG[cH..'Fps']=
math.floor(cI[3]/cI[1]+0.5)cG[cH..'BlossomMs']=cI[2]/cI[3]*1000 end cI[1],cI[2],
cI[3]=0,0,0 end if cF then cG.ResizeJobs,cG.Index,cG.Dependents=#cF.ResizeJobs,#
cF.Index,#cF.Dependents cG.Connections=#cF.Connections local cH=cF.Screen and cF
.Screen:GetDescendants()or{}cG.Instances,cG.CanvasGroups=#cH,0 for cI,cJ in cH
do if cJ.ClassName=='CanvasGroup'then cG.CanvasGroups+=1 end end end return cG
end local cF function cD.Profile(cG,cH)if cF then task.cancel(cF)cF=nil end if
not cG then return end cF=task.spawn(function()while true do task.wait(cH or 5)
local cI,cJ=cD.Stats(cG),{}for cK,cL in cI do local cM=(cK=='LoopMs'or string.
find(cK,'BlossomMs',1,true))and('%.3f'):format(cL)or tostring(cL)table.insert(cJ
,('%s=%s'):format(cK,cM))end table.sort(cJ)print('[Blossom] '..table.concat(cJ,
' '))end end)end function cD.IsDragging()return R>0 end function cD.new(cG)cG=cG
or{}b5=cG.Folder or'Blossom'b6=cG.ConfigFolder or b5 ch.Path,ci.Path=b8
'layout.json',b8'favourites.json'cy.Path,cw=b8'plugins.json',b8'Plugins'local cH
=typeof(getgenv)=='function'and getgenv()or nil local cI=cC or(cH and cH.
__BlossomWindow)if cI then pcall(cI.Destroy,cI)end if cG.Theme and o[cG.Theme]
then for cJ,cK in o[cG.Theme]do v[cJ]=cK end end if cG.Font then x=s[cG.Font]or
cG.Font end b_(x)local cJ=cG.MinSize or g(n.MinWindowW,n.MinWindowH)cJ=g(cJ.X-cJ
.X%2,cJ.Y-cJ.Y%2)local cK=cG.Size or g(n.WindowW,n.WindowH)local cL,cM=b2(cK.X,
cJ.X,math.huge),b2(cK.Y,cJ.Y,math.huge)local cN=setmetatable({Width=cL,Height=cM
,MinSize=cJ,ColumnW=(cL-n.ContentX-n.Pad*3)/2,ResizeJobs={},ResizeHandles={},
Version=cG.Version,Supports=cG.Supports,Title=cG.Title or'Blossom',Logo=cG.Logo,
TintLogo=cG.TintLogo==true,Tabs={},Sections={},Columns={},Index={},Binds={},
Colors={},Flags={},ThemeRows={},HotkeyEntries={},HotkeyOrder={},NotifyStack={},
Connections={},Jobs={},Moved={},PendingThemeKeys={},FlagOwners={},ThemeClock=0,
SidebarY=n.FirstCategory,SidebarHasTabs=false,SidebarAfterCategory=false,Visible
=true,ThemeName=cG.Theme or'Blossom',MenuKey=cG.MenuKey or Enum.KeyCode.
RightShift,LastPopupTime=0,DropdownClosedAt=0,Dependents={},DialogQueue={},
Places=ch.read(),PlaceNames={}},a1)cN.FavouritesOn=cG.Favourites~=false cN.
Favourites,cN.FavMirrors,cN.FavGroups,cN.FavQueue,cN.MenuOwners=cN.FavouritesOn
and ci.read()or{},{},{},{},{}cN.PluginsOn=cG.Plugins~=false cN.PluginSources=
type(cG.Plugins)=='table'and cG.Plugins or{}cN.PluginFolderOn=cN.PluginsOn cN.
Plugins,cN.PluginByName,cN.PluginsOff,cN.UnclaimedValues={},{},cy.read(),{}V()cC
,aN=cN,cN if cH then cH.__BlossomWindow=cN end local cO=al('ScreenGui',{Name=
'Blossom',ResetOnSpawn=false,IgnoreGuiInset=true,ZIndexBehavior=Enum.
ZIndexBehavior.Sibling,DisplayOrder=100})bT(cO)cN.Screen=cO aI=cO local cP=cN.
Places.Window if cP and type(cP[3])=='number'and type(cP[4])=='number'then local
cQ=cO.AbsoluteSize cN.Width=b2(math.min(cP[3],cQ.X>0 and cQ.X-8 or cP[3]),cJ.X,
math.huge)cN.Height=b2(math.min(cP[4],cQ.Y>0 and cQ.Y-8 or cP[4]),cJ.Y,math.huge
)cN.ColumnW=(cN.Width-n.ContentX-n.Pad*3)/2 cL,cM=cN.Width,cN.Height end local
cQ=al('Frame',{Name='Window',AnchorPoint=g(0.5,0.5),Size=i(cN.Width,cN.Height),
ZIndex=10},cO)cN.Holder=cQ cN.PlaceNames[cQ]='Window'local cR=al('Frame',{Bg=
'Background',Active=true,Size=h(1,0,1,0),Radius=n.WindowRadius,Border='Outline'}
,cQ)ay(cR,'Large')cN.Root=cR cN.Fader=aV(cQ,cR,24)cN.UnlockMouse=cG.UnlockMouse
~=false S=cG.Instant~=false cN.ModalButton=al('TextButton',{Modal=cN.UnlockMouse
,Size=i(1,1)},cQ)local cS=al('Frame',{Size=h(0,n.SidebarW,1,0)},cR)cN.Sidebar=cS
cN.LogoSpots={}table.insert(cN.LogoSpots,{Parent=cS,Size=28,Position=i(14,14),
Icon=a_(cN,cS,28,i(14,14))})an(cS,{Text=cN.Title,TextSize=19,Weight=Enum.
FontWeight.Bold,X=50,Y=14,RowH=28,W=110})cN.Indicator=al('Frame',{Bg='Element',
Size=i(n.TabW-2,n.TabH-2),Radius=n.PillRadius,Visible=false},cS)al('Frame',{Bg=
'Accent',Position=i(0,6),Size=i(3,n.TabH-14),Radius=n.SmallRadius},cN.Indicator)
al('Frame',{Bg='Outline',Position=i(n.SidebarW,0),Size=h(0,1,1,0)},cR)local cT=
al('Frame',{Bg='Tab',Position=i(n.ContentX,0),Size=h(1,-n.ContentX,1,0),Radius=n
.WindowRadius},cR)al('Frame',{Name='CornerPatch',Bg='Tab',Size=h(0,12,1,0)},cT)
cN.PageTitle=an(cT,{Text='',TextSize=17,Weight=Enum.FontWeight.Bold,X=n.Pad+2,Y=
11,RowH=28,Right=n.SearchW+n.Pad*3,Truncate=Enum.TextTruncate.AtEnd})local cU=
al('TextButton',{Position=h(1,-n.SearchW-n.Pad+1,0,12),Size=i(n.SearchW-2,n.
SearchH-2),Radius=n.PillRadius,Border='Outline',BackgroundTransparency=0},cT)a0(
cU,'Inline')cN.SearchButton=cU aX(cU,'search',14,'InactiveText','Inline',{
Position=i(6,6)})cN.SearchLabel=an(cU,{Fg='InactiveText',Text='Search...',X=30,
RowH=n.SearchH-2,Right=6})cU.MouseButton1Click:Connect(function()cN:OpenSearch()
end)cN.Pages=al('Frame',{Name='Pages',Position=i(0,n.TopH),Size=h(1,0,1,-n.TopH-
n.Pad),ClipsDescendants=true},cT)cN.Veil=al('Frame',{Bg='Tab',
BackgroundTransparency=1,Size=h(1,0,1,0),ZIndex=5},cN.Pages)cN.Park=al('Frame',{
Name='Park',Visible=false,Size=i(cL-n.ContentX,cM-n.TopH-n.Pad)},cO)cN.DragLayer
=al('Frame',{Name='Drag',Size=h(1,0,1,0),ZIndex=30},cO)cN.Panels=al('Frame',{
Name='Panels',Size=h(1,0,1,0),ZIndex=38},cO)cN.Popups=al('Frame',{Name='Popups',
Size=h(1,0,1,0),ZIndex=40},cO)cN.Dropdowns=al('Frame',{Name='Dropdowns',Size=h(1
,0,1,0),ZIndex=45},cO)cN.Notifications=al('Frame',{Name='Notifications',Size=h(1
,0,1,0),ZIndex=50},cO)cN:_buildWatermark(cG)cN:_buildHotkeys()cN:
_buildKeybindMenu()cN:_buildElementMenu()cN:_buildPicker()cN:_buildSearch()table
.insert(cN.ResizeJobs,function()if cN.ActiveDialog and cN.ActiveDialog.Place
then cN.ActiveDialog.Place()end end)if cG.Resizable~=false then cN:_buildResize(
)end cN:_placeOverlays()cN.WatermarkLayout()table.insert(cN.Connections,cO:
GetPropertyChangedSignal'AbsoluteSize':Connect(function()cN:_placeOverlays()end)
)cN:_makeDraggable(cR,cQ,function(cV)return not cN:_overControl(cV)end)table.
insert(cN.Connections,c.InputBegan:Connect(function(cV,cW)if aH(cV)then local cX
=aJ()local cY=cN.OpenDropdown local cZ=cY and aL(cY.Panel,cX)if cY and not cZ
then if aL(cY.Input,cX)then cN.DropdownClosedBy,cN.DropdownClosedAt=cY.Input,os.
clock()end cY:Toggle(false)end local c_=cN.ActivePopup and aL(cN.ActivePopup.
Frame,cX,6)if cN.ActivePopup and not cZ and not c_ then cN:ClosePopup()end local
c0=cN.ShownPanel if c0 and not cZ and not c_ and not aL(c0.Frame,cX,6)and not
aL(c0.Cog,cX,3)then cN:CloseSettings()end cN:_hideTip()end local cX=cN.
ActiveDialog if cX and cN.Visible and cV.UserInputType==Enum.UserInputType.
Keyboard then if cV.KeyCode==Enum.KeyCode.Escape then cX.Dismiss()return elseif(
cV.KeyCode==Enum.KeyCode.Return or cV.KeyCode==Enum.KeyCode.KeypadEnter)and not
cW and not c:GetFocusedTextBox()then cX.Accept()return end end local cY=cN.
Search if cY.Open and cV.UserInputType==Enum.UserInputType.Keyboard then if cV.
KeyCode==Enum.KeyCode.Down or cV.KeyCode==Enum.KeyCode.Up then cY.Select(cY.
Selected+(cV.KeyCode==Enum.KeyCode.Down and 1 or-1),true)return elseif cV.
KeyCode==Enum.KeyCode.Escape then cN:CloseSearch()return elseif cV.KeyCode==Enum
.KeyCode.Return and not cY.Box:IsFocused()then cY.Choose()return end end if cV.
KeyCode==Enum.KeyCode.F and cN.Visible and not cY.Open and(c:IsKeyDown(Enum.
KeyCode.LeftControl)or c:IsKeyDown(Enum.KeyCode.RightControl))then cN:
OpenSearch()return end local cZ=cN.Listening if cZ then local c_=cV.
UserInputType==Enum.UserInputType.Keyboard local c0=cV.UserInputType==Enum.
UserInputType.MouseButton2 or cV.UserInputType==Enum.UserInputType.MouseButton3
if c_ or c0 then cN.Listening=nil cZ.Listening=false local c1 if not(c_ and cV.
KeyCode==Enum.KeyCode.Escape)then c1=c_ and cV.KeyCode or cV.UserInputType end
cN:_Bind(cZ,c1)elseif aH(cV)then cN.Listening=nil cZ.Listening=false cZ.Refresh(
)end return end if cV.KeyCode==Enum.KeyCode.Escape and cN.OpenDropdown then cN.
OpenDropdown:Toggle(false)return end if cV.KeyCode==Enum.KeyCode.Escape and cN.
ShownPanel then cN:CloseSettings()return end if cV.UserInputType==Enum.
UserInputType.MouseButton2 and cN:_elementMenuAt(aJ())then return end if cW then
return end if cV.KeyCode==cN.MenuKey then cN:Toggle()end for c_,c0 in cN.Binds
do if c0.Key and not c0.Owner.Locked and(c0.Key==cV.KeyCode or c0.Key==cV.
UserInputType)then az(c0.OnPress)end end end))table.insert(cN.Connections,c.
InputEnded:Connect(function(cV)for cW,cX in cN.Binds do if cX.Key and(cX.Key==cV
.KeyCode or cX.Key==cV.UserInputType)then az(cX.OnRelease)end end end))table.
insert(cN.Connections,c.InputChanged:Connect(function(cV)if cV.UserInputType~=
Enum.UserInputType.MouseWheel or not cN.Visible or cN.Search.Open or not cN.
CurrentTab then return end local cW=aJ()local cX=cN.OpenDropdown if cX then if
aL(cX.Panel,cW)then return end cX:Toggle(false)end for cY,cZ in cN.WheelTargets
or{}do if cZ(cW,cV.Position.Z)then return end end local cY,cZ=cN.ShownPanel,cN.
ActivePopup if cN.ActiveDialog or(cY and aL(cY.Frame,cW))or(cZ and aL(cZ.Frame,
cW))then return end for c_,c0 in cN.CurrentTab.Columns do if aL(c0.Scroll,cW)
then c0:ScrollTo(c0.Target-cV.Position.Z*60)end end end))local cV,cW=0,0 local
cX=function(cX)cV+=cX cW+=cX cN:_flushThemeColors(cX)if cN.NotifyLimit and#cN.
NotifyStack>0 and cN:_notifyBottom()~=cN.NotifyBottom then cN:
_stackNotifications()end local cY=cN.Visible if cN.OpenDropdown then cN.
OpenDropdown.Follow()end if cY and cN.CurrentTab then for cZ,c_ in cN.CurrentTab
.Columns do local c0=c_.Scroll.CanvasPosition.Y local c1,c2=c0>1,c0<c_.ContentH-
c_.Scroll.AbsoluteSize.Y-1 if c1~=c_.ShowTop then c_.ShowTop=c1 H(c_.FadeTop,
'BackgroundTransparency',c1 and 0 or 1,'Fast')end if c2~=c_.ShowBottom then c_.
ShowBottom=c2 H(c_.FadeBottom,'BackgroundTransparency',c2 and 0 or 1,'Fast')end
end end if cN.Search.Dirty then cN.Search.Dirty=false cN.Search.Sync()end local
cZ=cN.ShownPanel if cZ then if os.clock()-cZ.OpenedAt>0.6 and not cZ.InView()
then cN:CloseSettings()else cZ.Follow()end end local c_ if cY then for c0,c1 in
cN.Dependents do if c1:Evaluate()~=c1.Item.Visible then c1:Update(true)c_=c_ or{
}c_[c1.Item.Section]=true end end end if c_ then for c0 in c_ do c0:Layout(true)
end end if cN.Lockers then for c0,c1 in cN.Lockers do local c2=c1:Evaluate()if
c2~=c1.Item.LockCond then c1.Item.LockCond=c2 bN(cN,c1.Item)end end end if cW>=
3.333333333333333E-2 then cW=0 for c0,c1 in cN.Colors do if c1.MirrorOf then
continue end if c1.Animation=='Rainbow'then local c2,c3,c4=c1.Value:ToHSV()c1:
Set(Color3.fromHSV((cV*0.25)%1,math.max(c3,0.5),math.max(c4,0.6)))elseif c1.
Animation=='Pulse'then local c2,c3=c1.Value:ToHSV()c1:Set(Color3.fromHSV(c2,c3,
0.65+math.sin(cV*4)*0.35))end end end end C[cX]=true table.insert(cN.Jobs,cX)cN:
_remeasureSoon()cQ.Visible,cN.Visible=false,false cN.Watermark.Visible,cN.
Hotkeys.Visible=false,false if cN.PluginsOn then cN:_scanPlugins()end task.
defer(function()if cN.Screen.Parent==nil or not cN.PluginsOn then return end for
cY,cZ in cN.Plugins do if not cN.PluginsOff[cZ.Name]then cN:LoadPlugin(cZ.Name)
end end end)task.defer(function()if cN.Screen.Parent==nil then return end cN:
SetVisible(true)aT(cN.Watermark):Show()aT(cN.Hotkeys):Show()end)return cN end
return cD end function a.d()local aa=a.load'b'if aa.Files and not isfolder'Onyx'
then makefolder'Onyx'end local ab={}if aa.Assets then for ac,ad in {["TracerFlame"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\3\0\0\0004\152\1284\0\0\1 PLTEx\0\0\174\17\0\145\6\0\198\24\0\130\0\0\248\162\17\248s\0\231C\0\248\208B\244d\0\248\131\3\216#\0\248\147\10\2242\0\240V\0\210 \0\248\232\167\160\8\0\248\196\34\235P\0\248\178\24\2248\0\224(\0\248\246\205\248\184 \248\227\139\248\216e\248\224t\248\2085\248p\0\248\240\179\168\16\0\175\18\0\184\24\0\160\8\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0f\31[4\0\0\0`tRNS\0L'k\17\255\238\175\255\217\255\136\255\153\204w\2552\255\187\255\170\145\255\255\255\255\255\255\221\255*\17f\17\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0i\216\249\229\0\0\13\252IDATx\218\173\156\231z\2356\12\134\173mY\203\178F\188\146\156\244\254/\178\152$%[\164rZ\255\236S\189\1\193\5|\0\207\225\0\1914\142\146\170\153\138\161m\2192?\193\175\134_^\22yv<\31\179\188H\250\190\143\248\23\199\233\225\245\7\128\174j\10$\148\159J\200\203\225\13\160\223\0\176\9\1970X\19NK\192\183\23\208G\9\19\138\161\204\133p*[\3\128\15{\5\188\249\30\156\208\211 \16\1&\16\162>\229\251\1\232F$\204M\3& \1\17y\233\0\162\200\11\16BW\129+\219\18\28I\132\223\0\0141\18\18\154\12  \2LP@\151D\222IP70a*`2\217\17\10\168\18!\244\219\0\26D\132\227\160\245\128\4\240\163\0\26!\244q\1885\2\26\0049:\169\148\0S)\128i\238\136\208\199\219\6\160\00911dU# c\192\0&\16\193\251\189!\240\170&\1928\18\160-d\16!@\138\0084a\198\229\128\128\11\1\202\150L\0\128\247{!Dl\2\0022\6\192\154&/\132\1D\232\29\192\229I\0\216\151E\3\128>>\236\0X\11\234\236r\92\0\130\6\28t\0083.Gp\193\243\14\128\17\247%zq\207\8b\217\2160\0118\130\227\227q>^\209\4\2\4\135\176\244!\204\193\253v;\31/h\194P\204\232\196\16\128w\20-E\0\92\143\143\243\249|\127\162\9-;!h@\175\6\128\11`\4\183\175\175\243\3M\1441\196\129\0250S\128;\26\0\143\243\199\199\215\237\254\28i)\132\188\200\171(\225e\216\162\11\192\128\143\143\0154\129\1980\7\1\238F\176\128\175\27\0jt\2LC\234\255\222N\1n\4p\193\7\254nwt\2\1B\155\153\214\192<\209\193\12.\184\159\23\1289\8\232#\185\29\200\0\246!:A\0U\16\128\223\203\34\194\173\252||) \2515\224\132\128\155\5\156\246\0z\5\180\12\16\31~\220x\26\167\29\128\196\2\234l\9\248\220\5p-\200d\25\208,\236\3\188\248\192\206\130\25\130\159 \128INd\216\204_\235i\140\21140\134N\22\18\174\131\227\1317\3\236&\1\244^B\172W<_\10x$\195y\130\187\233\169+\209O\224y\128\11^.\0058\147\239\15 \192v\188\214r\162\240\245\184\197\16\19\212\11h\2\157I7\4\240\137\34\132\13_\170\27yC\227R\192{\225\6\128\139\0\2w\180.\5\157\202:\187\194\205\4\7+\172$\0\208\21\237\189\164e)\216\197\128\203\241|\188\211R,\233\138\238\152\176=\6\140\16\18>\214\240T\163\235\253x'\0\222-\240\19O\166\1583!\146\131\177E\19\16p\228\205PLDH\18/\192\18\248z\5\192\147\0\224\132\162i\154\153L\216\4(!\161\219\5\239\6\0\192T\224\137\130N\128_\24 \132nF/\16\224\162\128\137\8^\128\156\2054\136iP\192S\1\211\212P\172\179\15\208\20\12\184^.\4\128H\169@G&\158P%u\188\128N \192\232\2B\193Rj'\194\5\140\4\24\216\132\189\128N\1350^\17pR\2\7K^\0\143\193\5d\12h\135\1\1\222x\241\13\224z\189f5\2\152\192\128\195o\0008\2\1\180\4\240\132\236\11\192 +q\5H\246\1~\222\2\208\7\254\211\221\157\133!_\2\232\251\169\10Z\208k\226\209\230\188\157!L\171O2\141S\179\0310)\224x\165Y,\249\251@\208\157\242V\192\1498Q\156t\166\243\132F \223\239\6\20\24-\227\153h\0\19\156'\201\30\0\254?\4\200\0040\214\28\177\139\1\222[ZOf\3\184?\254\7@\182\31\144n\0h\18~\5\192\173\192\0\25\1\166n3\3\250\29\128\14\143\196Sv\5\0\159\136\237@\147 \233\163?\226\215X\139r\1503y\224\19W\17\140\128\0\190\252y\25)\213\4\144) \3\2\235\144\182\162\9\184?5\241\148E\164\6x\14D\155\250J\136q5\153+8\144\254~\226K\189p#i\242\205q\214\213\230\206s%\223{F`\142\162\0093\6\140\14F\147\189\235\159\247k\24\177\220i\146\252\195\247*@\216\216\194s\28\9\128s6\10\178\178\218(\24\246\239o\198h\154\242``\128\34\12\132'\6\224~\191\0050\218\1\198\5(\3-\0\26^\209\247\169o\13\144\1(D!\160^\0~\216\1~\0\238\161\150\149,\4\156^-H\183\8\146\181U~@\191mB\170\10N\209\130\162\184\0068\17b\236\1412\187y2z\224\1529B\148\206C\191IHUz\24X\145<\185Nlt%\139\9\241V\164-\17*\11\146\14@\2263\138\175\224\247\214\4\20fA;\153\92\128\174\3\13n$\224\127\191\156U\217\197\131HDU\3\224k\181\0161iC\21\4\23t$\203\150\6\12860\128B\3\140\13\212\132W\2\186@\132@\6\144\9\178\157\225W\34\4\148\24Z\16\239Nv\30\129\11 7\208\129\130\242*\252>YM2\132\151\11\201nd\250\192\2 \1868\145F+I\199\187\131)\149e<\176(\156\179\174k\00051\248l\2135\245\30\192b*\14197\130$\206g]K\1689\217\219\225u\25Y\0\250\204\5dN\148d\174\135\151\141`\206\18\250\222\1\140L\2009\206\155\196\132\13\128\26\208\186\128Q\0e\235\92\145\27\128\210gAi-X\205\163\250`X\2j\215\7\160\233\1\192\92\242k'\246t\156\177\34\253\6@\19)\211\128\223\255\172\151\162\156\135D\248T\192I\0\181\172\4\190$5Jy\183\155'&\240/\151\1963\147udV\210\214^\208\237l\190\2079V\150\165\140\235\211\8\204\253\235\161\196K\209\18r\7\192\155\9}#;\250\221\129B\187\9\0084\19\92\162\176\0\220\138\192,U\30\222<\210*\145/\212\128Z\1\180\178JU\1847NeV/tO\243\193h\1-\254\215\214\163\14K\145\197\8\154T\232\145\237\204\2437\232\161\182u\177H\1289\139\162I\231\178\0(W((\233\219\212vSG\254\224\8\9\191\191\10\0s\5M\157\163\216\167\230%N\136\5\223_\12`\162:\24\173\130-\21\169\183&\136 \8Y\183\21\231q\141p\198\148\250\227|G\194Y\1\26\202X6\229m-\19%/\0R`\154Y\5\144\16\160\219\0`!n\174<\18\191\138H\175>P\17i&\9g;\210U\229\194\8\1380\9\8\184\18\0\3\4\186\223\3\1812-\14\2404\26\192PT*c\249\1\34\238\151.\128\132\180\169\194Zb\231\2076b\149\198\169r[\215k@G\135y\0 +Y\1O\7\0[-\148\180.\0018\132\231\157\1384(\10s\168\216\7\1\179\3\128\173p7\154.\3\226\157\0Y\7O\208T\169BR\226Q\22H\187\23C 1\18R\174;)\170\232\132\166\10\165\156\6`\18\158+I\2117\30\195T%Q\180C\27\239\164\220\201#\184\163\172|cY\185z\127\29x\1GT\215\191x\12\92*\243\215\137\254+\224\192I\231lei\1\220\127\0030i\171\241\129\2\154$T6^\236&\209\181a\22\0040\160\8\23\4p\165\169\18M\153\215\129\150\7\166*l\130\164\174,>\2125/\229\179;\143\129\194\175&\191\164\4\26u_\167\161\225H=\14\148<y\20\1485\176\186\127;\159\31\166J\19\2\152\220m\210c\21\203\3`\2\222\13E\21\212\144\172\8\210p\169\136.W\217O\249\192\27\178\15\214\142q9\204R\241C\0\212Y\30\0236\129\243\182`\245\26\131\29\1749R\128\177\222\210\251\0\147\156\204(\7>\176H\194\149\162]\21|\206\191\248X\226\10\199\237F\197\231r;D[\153@\0\186]\24\240\184=\142\166h\137\167R\154\166\1611\200\193\198\21\14\2P\245z\166\1319\246V\204\0240s\2G\170.\152\240\2\240\31M8\143\211&@\242o\159&\137J\136\11\0U\20\165a*\216\25\11\188\247\3\5\238\234\3\216Q\168)R\152Q\237\0\152\184]g\225\130u\34*Q\12\147Lc\26\251\228\168\200\149\227H\221\167\2399\206\17@\26ok9\145\1826Q\233\150\1394\92\225\24\180\151$}/\229\164\169lf\184\31\233z\146\165|\21i}(l\133\231\149\192\181\17s\170rs\22']\163*\235N\149\235\5\192Zd\239|Ow\131\13\247m\182EKh=\136T$}\231\251\193\166}\156l\205\174\166\188\2\172\191\31\134\161u\219\137$\215r\244\200\21@\227l\190\19\176\187\173\213 E$Qm\137\210\139a9\17\154*H\197\151\254\188\228\157\34\137N\149Qoh\1\176\203-\224\155\211\165\142j\206\220\226W\230\14@K\206\189\234\145o\0\29E\1623\9A\212#\2009\147\2\140\138&\223\175\1\137\0\26\2331|\7\136}\0\215\130w\128yi\193\203\16\184\230\238\0\196\5o\1\166\180\233N\163\164\140\212\220G]\142\234C\211\25\23y\143\1\202Zy\22\29@\189\4D\190cDR>\14\144\12 \27\23\0O\217_r\13)\2523\0\2198\174\153\219\29\216\135\2061\141\176\6c\192\11 \208?\0179\0t\225\197\12\193\168\218\251\186H\228b\30_\0i8DsR.\172\22\215N\139e\31\0\28LG\216\192\210\254u\9\232\227\208\173\204\233;\139\243\28\161\185\128>\14\2\180\9d\146\190@\188\13, \222\1H-\128\2\188%\128v`\26\6$\28\165f\151\191\5t\24\34R\23\204\223\2\160\241\129J\92\127\13\224H}\164!d\191\6\252p\223\3M\194\243o\0\2108!\210\193\2\16o_\233\203\200\164\24\184H\198\173\27\11@\186\7\208H\1945r\235\134\187\18\211\16B\244\249\150\19\247\209\5tR\226\242\19\22\0\242\194h\1\17\159\227\222\248p\5p\183s\149\232\189\18\10\239*\241\1\3\174\206\161\218\255\2\144[/:gb\223s\129'\14\205\194`4\164% r\227\131@\132\154\179\138u\189.\206D7@\240\198\200\210R\134\128\209\0lug\187\226x\176%\1307\128\132\162\24O\173\205\2\134\13@\18\6\244+\192\248\247\0<\16.\227\184\30B\228\7\20040\0Zx\150\0\19\230y\230A\156 +i\180\128\206\0\226\216\151\179a\172C\221`\180\31\169\178!\128\206\246\245\249v$'+\146\185g\14\128J\174;\0R\243\27T\24\183\0\211\147\23\188a{I\188\169\222h\227\196Y{\242v\156\139\145$\222'\23`Z\234\130y3\154`\229}\183h+\25_\186'\247\151 \195\188_\192\218@\195\9\215\142\220?\162\218\235\226\253\130\233d\218\0030\239z\22\25\203 &\244\251\0\1527\202r\146\170/\151\200v\1x=\131\13|Cq\213\183,\7\29\195\14\128\138\130+\0\142a\23\128\239\216j\1\248\228\134\172]O\24\172\184\171m\166\25\213\15\219b\223\19\6+\177\23\154\250J\229\187\13\246\180\173\227E\237S\205l\221{\151\19T\1\192y<)\128\138\141\131\152\144\238{\0051i\163k&\15\172\164\2319\142\131a\1306S\148\242\28I\250)r\18\211\162P\208\154:\237 \242 \138\27\9\248\13C\151D\129\184Y\250\11%\234\22\0\220\181\164\194\216\14\134\237\141mt\16|\24\149K\217\152\194\21.\246t\175\132\165K\180\169\135N\5\1P\200\198/\0\140\14`\183\246Z\204p\0\2424\143\34o\243\150\164KV]\20\127\254,]\146\154\215,\147\1\28\21\0J\1444Q\1603\249\15\255\249\254VB\186\0\192\134T\192\253\14j\26?\168\17\19\240\158\248\142\21`\162\200\212\0x?)\224\241x\220A\222>\0251\5kN\209w\239\0\226\29\128\204\1T!\192b\8O\248\30TUg\8+\0_X\10p\158\1470\0\1585\221\239\226D3\4\215\7\230\194S\0\247l\155i\28q\18\158\188\14t\22\168\133Af\225\159\149(\229T\13\25p\161\159k@\226\22\173V\162\150V)\26#\137j\176B.$\3~\22\128C\250\166AQ\203\158\172\230i\15\135m\210\220\172\154\233\1794S\184\181\29\16x\28\168 \23m\213:\196\0n\34\248\180\197\251\0195/L*\200\201^\218<\141:}\133\161/\235\184\179E\11~\17\189Y\237}\6\136\34\10\193\226h\239F\221\201\189'o\16\3f\238\196\160\6E\189\222%\194\136\162o\223\247\166\163\134\21Q\27d\153 \201\4\138\190\238\186\153\222\203\146\164j\27\28\23\253\133\135\141\239\229JA)\9\0\159x\29\188m\238\11\188\139\195%\128\162\234'\206\221\203+\211\216\223%\219\243\149\132\29\242m\238\0\186$\218\7\144\251\128\21\197-@\26(r\193\141\180\13\136\188\0\190\144&\2\148\11@\178\3\224<m\148n\30\247\181q\18\233\22\244\190\245\213c@\218\153\214\207\149\189\149kyYh\191\255=\160\215\194\136\26p*_\0\201f\233\154\12\1446\28m\167Z\190\249\22\192F\191\182\221E\173\1822\157\176\17\238\23\0\153\193AZ\227\0240\172\158lo\3t\9\25\0FU\175\15\231=\0c\128\136\226\27\128\159m@\226<\1806O\247\223\191\253\247H\15\246\31\0158\253\238\31\15\248\207\255\250\128m\17\253=\224_\21\213r\209\10\191<.\0\0\0\0IEND\174B`\130",["TracerMatrix"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\10\228IDATx\218\237]-\151\229\198\17\189\214\17(1\13\219e\14\12\0923/\203\134y\152O\152\161\161\243\15b#;,f\14\139a\254\129\189\204\11\29\150\192\176\192\236\162\204C\171b2\144\158\212\234\238\234\170\254\208[o\206<\159\153\227\157\237\145Z\173\238\170[\247V\213~0\227\240!\231\11\0\216\249\242\199,\255\207\206\200}\28\5#\221\2358W\235\17~\158\227\9\1287\24\0010^\5\19\92\190\239\163\8\140\151\235T\174\223-\163\196\9\2367#0\200{\254\229\231\225\216\235S\146iTr\5~^\127\253Cppk\128\240\9\8\192+\252\211\249\155\23 \0/\183\139\167G\241\190\6\254\4x{jyU\200{\18\10\158W\27\229\188\130.\184\5C\251\248\235\194\145\159YGE&`\155\132t\27DW\143\229+v\198\27\17N\250\244\234\237(\185\30dZ=\202\153@\252\240\184\27\211?`\20=t\182Q\193\4HY\238\163U$\225\185\181Q\206\232\15\34\166\248\197j\189\158\172\203\207 \188\196\197{\182\143\0146\238U\228\182\169Q&K\200\222\210#j\23cv^\31\149\92\1\201\137p\1343\178\142\10&\224\254\146\252\230\194\157\194\145\157`\26\213G\150\137\132mU\242\9\205\186\242\10\172F\201\176\184\2\182`\139!\178\220^\245\244\30\182XF\5#\250\162\219\167\241\0\11^4z:\250\130\219\167=\189\21[d:#\223\211\211\230\229\216\2499<\171a\216\188]\209\2066yz\219\217\233P\247\137\221\152r&Q;\129\146\15\181\156\0\169\136\128\210\184\160kpS\233h\198\177\133\183U\251\236wn\246\244*\182(2\197d\192\3l\192\22\92\190\2d\192\3\22l\145X\1\237\24Q\244\253\198\157\145\134-\18\128D\246\243\210\155\149-Bb\175\28'@\222>e!@\183\155\27\210&\234N\224j\229\135\195\4\166\205\2263N\13L\150\155\223\129\2405\2381\225\21\158\131p\193=\24\211\138\137\249\188\9\16\8#\6\140\193\136q\221\189\0235J*\250\92_\1\129\240\20?b\4\225\15\1526';\224;\140 \252\30\175qI\5\153m^\193\136;\199\207\19\128a\253\25apB\147\134\159N\176\240\140\9\15\9\183r\194\4\142\167\245\250\18\166\245'\195Y\1\250\187\192\3\34(u\189\220\176=9\214\149\224\179'\192\17WJM\162\163\140\9\92\188x\198=\255\2119+\224\218\129\171!\250\211\193\18~\6\6\227a\245\225\167\217\1\6\214[\248\187\253r\174)\142;#\255@\222\196\25\185\222\255z\10&'\250\225z\8\30\187F'D8\147\1795Ko\1753g\9L8\28\172\0\23?;E\9\11\133-\255\28\207\192\2487~\3\194\5\223\20/}\3\189`L0^u,\130\184\9\9\192\247+2z\6\6c\1362\31\181,\194v\189N\136w\143\22\129\206c\17:#\186?\141E\232\5\216<5\245\255,?H\247.\181\2i\2\1909\174\159\6\201\191\221\169\230c\153\12\157\197\34\244&F\1432\143b\177^\176\220\250\139\213\18>\219v\243\136\175\240:#*\1606z\193E{\127\21,\2\210\20919\142\1684<\165r\241zy\223S`@\184\161UHN \155nU\207\194\176\129\155$\34\162\8\141V\27\15\239\135\152Vl\201rpz}\255\159\29\240\192_\148\141\149~\250\239V\132\253\17F\188\193\253\26\244\178\180\2\228\196D;6\26\214\253P\190\22\195\10\249i\205I\16\226\2\194\151 \16\190=\24\145\207A \252\25\1753\247\3\1\24A\184\195S\140\248;\128\7\220\135,C\239!\160\235\169\1596L8\202j\135\201\22\176\227Y#,C\127X\168\253\253\176\179\9\151\175\146\237\200zX\219E9\189\201\3\15Tu\2229\5pn\203\15\12\225$\186\168\167\26<\31P\23\21\145'\253\139\130\197\228\24\161#eI\133\252\24yhb\135:\20gH.\219\224\193\241\137\180\158\0.\138\13\92\203B\142U\12\188\225\30\27\127z\176\132\127u\252!gC\243\191\225\30\19\254\129\143W\127\192\184\195\11\252k\191V\175R0S\3_8\9\220C\192\15\236\206(\12\207e:\158\147\193\201\221!\165ia[XZ\129=\21mZ=\0G\213\160\152\22\198\2\174\224\195\9\11^f*<\31\4L@\135\239\172$w \202\182(\168x\216v\190\156\23\225~\241zP)\146\198\226\158\251I\207\166# \233\195sQCx-shv\244\225\242\217\190\142\190s|i\234Z\208Pq\202\135\231\160\134\2<\160\249p\218\8M\11j(\192\0036\31\158\131\26\178\240\128\197\135\0319\19\01354\194\3CC\150 \137\0072|\184\0175d\227\129\180\15\167\2\212\144\137\7R>\220\181\2336\212\144\141\7,>|\191\172\142\26\10\240\128\197\135K\1Z\0265\24\241\192n\189\134\128f|\240\14\92,\242\15\211\219\151k\141\142\203N\226\1\255\244\146\160\159S$\1379\30\200\239\215\224\92<0aX\133\1708A\225\166\128\179BW\239\227\166t:\159\251KC\17y\25:\237\225\128\25\146\12\137\236\233\217\1\29z\229\192\190Kb\185\8\193\171\206\227\7\200X9\144\206Ex\136\241\132VO\239*\1\28U\2x}\250t.\194\155\248\10\232\158^\175/ S.\194\134\27:\207\211\239\7\134\15\167\224\152[\147V\2|\170;\150\139\208\140\31`1,1\230\34\252\138\242\7\142\252\0\7te\158\152a\206E\232E~\0\27\228\216==GY\127\10\128\201\20\132n\34\229\157\203\15\232\245\5\215()\157\139\176\237\157<~\192Z_`\201E(\226\7\216X9\192\134\92\4\145\31\144\19\210\237\245\5\1903J\228\34\132\128$\12\188K*\7\210d\7\167\18\24(\184X\0099\227\147\29b.\130\132\136\210\228K\248\10R\186Z2\23\161\183\200*\21\245\5j.\194\237\234\11\198[\215\23\24s\17\206\172/0\229\34\156Y_`\202E8\187\190\128\29<\240\171\200'\164\214\19\208\234\11\212\92\1323\235\11L\185\8g\214\23\164r\17nP_`\204E\184U}\129\152\139 \173@\1743\138\159\250\157O\241s\17X\1757\212\234\6r\234\13\19\5\14=\208@\9\208^\151\127\13>\27\146edU\186\168X\230\7\216+S\161h%!\151\224'+?\192f~ S\228n\205\15\92r\215\1605?\144-\242\159\193\15\20\0238\180\226\7\232=\173/h\199\15\20o\194V\252@E\133E=?\192\229\217\245\237\248\1\174\1751\169\225\7\184\166\190\192\174\4X\157\145\154\222\31KhL\250\239L<\160\214.\246\209F0\28\205\131,E\143\20\184)\206A\197\20]\2144?@\129\164\231\202\184\172\165\247\167{\6P\149^\16\20\204\244j\0B\2\247S\174\23\192\229\201\206\232G\180,\253U/\248\214\209\11\190_\245\2\224\1414\129\250~D\21zA\171~D\133zA\171~D'\233\5\239Q?\162\10\189\160U?\162b\189\160M?\162b\189\160e?\162B\189\160M?\162\10\189 \183\31\145\0929\16\138\215,\233\5\189V\13\151i\21\228\8Q(\157,\239G\148\174\28p\245\2\202-p\2246\149\3\1\225\17\191\246\156\255\31\205\227\252d\254a\158\231\183\243\15\243\127\231\183\243\127\230\223\206Of\154){Tuh\22\203:\204\26U\218\18J\207\0204\230\19v\133Y\243\236\241\224!\179b\27U\208\147\202\156)\136\162|\194\134\149\3\183\173/\176e\29\14m\232zk\214aa>a\179\202\1\219\168\174\34\232\138g\10\230\141\170\182\132?\205o\231y\158\231\183\243\255\230y\254\221<nv\2066\170\248\24\0262\5Q\144Oh\239G\180`\30r\146\224\253L\193\227\168\253j\15G\197\160\164\31\145\181,\210\205\174\247s\0088\157\212\170\196\244^\179\4\22\168\12>\180\151\128.\223\1475\166\23\184\0176\34\11.\239G\228\174\148\218y\208\6o\242\250\17\165;\17\239\4\207\137\253\136N\212\11\244\152\158\3k\222T/ sL\127\146^P\214\143\232\255I/(\235G\212P/\208\251\17\229\247'l\220\143\136\163\25c\141\244\2k?\162\211\244\2[?\34\249)\27\233\5\182\230x\198\206\0026\189\160\1430\34lj\15\168\243\139!\182\160\156\142\205z\19\224\197TO\9A\203\208\2350\23\146\197\148\128\144\253H\233\5\10Ec\201%\180\160\134&z\129\212\163(\133\26x\251\179Q/\200\225\7\150\136\255NE\13(\173/\176f\19\234\168\161J/\200\225\205\165.\134\213zA*\192\182\161\134\247\177\190\192\26\11\218PC\133^\144cn\165.\134\21z\129\174\16\233\168\225\202\151\23\233\5\2501L\163\134\235\133\155\232\5\2415\208P\3o\127.\210\11\180|B\155\18P\161\23h\157\5lJ@\133^p\204\163\137\5\230f%\160\212\14\132\145\30\0119\4\178\18\16{\5\20_\197XF\229\23AM\0gu)\160v\249\3z\127\194x\167\161\226\252\1k\127B\6\225\143\248\10O1\226E\164,>#\127\160\164?\161\166\4\236\168a\216\34\174\229\170\203\207\14\244mi\127B-m\191\10\15\1685\1\9%\128\178PC\195\254\132\3p\203\254\132\154\0180E\19:Lx ^\19\192\209\196\253P\9\224D,EvK\168\245'Lw)\160,\174\161\168?a\186\179\192b%\154\224\1K\127\194P\9\224\154\252\1\27\17\175\233\5\199D\241l<`\237O\200N!_8\205\138\252\1k\127B]/(\200-/\233O\200BvM6\30\176u\26\34U/\160r~\160\182\255\128\2196)\155\31x\236?\240\216\127\224\177\255\192c\255\129\199\254\3m\235\0112\248\1\203?'\196\21\253\7v\190\92\192\3]\173\236v\6O\184C\178x\159\222\188\250\130,~\0\134\158\0017\173/\24o]_\160\241\0037\168/\2161\237\145\241\224[\213\23X\248\129\211\235\11t~\224\198x\128\222\133\29\176\254\251\5\205\235\11,\252\192\169\245\5Z\207\128\147\235\0114~\224\198\245\5\18?pr}\193\177\137\143\204\15X\241\128,q\139\242=\9\245\247\156\141\7t\145_x\5,n\187\188\222\3aS\165\224j\191\0\28\181;\226\183\24~B\0\0\0\0IEND\174B`\130",["lightning_1"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0(\127IDATx\218\237\157\233\179%\197y\230\127\153Ug\187[\2394\208\141\160\217\26$\4\2$\1290\146\176d\131%\203\182F\227\136q\132\198\142\137\2490\243\213\127\205|\152\249\228q\204(f\28\10\135\228\9\143\4B\3Z0\208\13\136\6\154\134n\186\213\244F\239\203]\206VU9\31\234\173\170\204\172\172s\27h\154{\205\169\136\19\231\238\247\156\202|\183\231}\222'\149y\2190\189\166\215:\184\20\160Q\242\12\10E\132B\203\215\181\252\140\178~\199\0\6C\6d\129g\3d\242s\159\201+\158\238\171\233\181\238\140\1912\250\200\251\92\215\28\128!C\1610\242\219\185\209\23\142\194X\207S\0070\189\166\215:0\254\168|\182\31!\7\144\27\191\193\144\2ii\238\133k\200\29\3\159e'0u\0\211k-_E\170\175@\210\253\220\224cy\228\31S:\2\237\153x\145\234'\0244F2\129\234\251\0\233\212\1L\175\233\181v\141_{\17\1910\254\150\227\8\170\159-\12\188\168\2373\207)\20_\2110\205\2\166\14`z\173\23\227\207\141]\211\178\140\191\133\166M\196<1\243e&\0161\135\166U\254\238\144\19\244y\143\148>J\140\223Hfa\166\24\192\244\154^\235\193\248[\165\241k\218\165\19\232r\11\155y\146\136/\0- \2\230\128\182\252\189\8x\1413\252w\150y\11CR\254}\227d\7\211\12`zM\1755n\252m1\2546\138\136\152\0056\242\4\17?\4z\192Y`\12,\201\199\9\176\13x\140m\92\34\225\34\3~o\225\0\159\249k\234\0\166\215\2183\254\10\213oYi\127e\252\154\22\154\30s\220O\139\239H\196\255)K\252\150\140\1)K$,bH\232\178\147\5~\128\226N\218\220\196\128\223\127\150S\254\169\3\152^\235\193\248\237\154\223\142\250-b\230\233q;s|\137\22\223\2\238\5\246p\137\127f\133w0\130\250CJ\198\152!'HY&b\129\1G\165%Xt\8\140\229\12\166]\128\2335\189\214\140\241\187\245~G\162~\1519\238g\129\31\2\15K\205\255\6+\252#}\142\136Q\23=\255\20\200\200X\225\10/cHIY\193\144\150\198o\28\0070\205\0\166\215\244\186\238\198\175,Zo\216\248\219%\232\0231\203<\15\3\143\1\167\129g\185\194\191\176\194\1\178\210\184\19\239\145z\31W\206!\127\224e\2S\0070\189\166\215\0261\254NY\2 \237=\197\14\137\242\207p\134\255M\194\133\210\1923\198\24\198\158\225\167B\6\178\141\127\154\5L\29\192\244Z\163\198o\131}\185\3h\177\153.\187\152\227>\224\1 e\196I\18.Z\134?\0108\0\219\216\167\195@S\0070\189\214L\205?\201\248s\195\239H\218\191\192\6\30\167\195\247\129]\228\237\190\253\0129\142aL\198\152\140!\134Q\249\185\177p\0S\166\250.\240WE\254)\0060\189X\143\0032\147.\179\134_w\213\231o2\254\2\241\7M\155mt\248C`7\240\6\240:\203\188\1932o\1471\34c$\209\127$\209\127l\25~\234\25\186\169}\254\25_\231\169\3X_F\175>\196\198X\139\237-\229L\245\133\137>\29Z\220@\143\219Q\180\232q;p\15p\142\21\254\23W\216C\202\10\25\0031\250\161e\252\137\151\254\219F\207:j\251\233\171X\231k\242>\166\14`\253\24~a<\172\226\8L\0\2202k\238}\20\14\160\226\246\231\245~\204&\182\240\0201\223\1\230\129\25`+\240\34\3\142\146pY\234\247\145S\247g\226\0\220\154\223\172\179^\191\191\214\202\163(+\235\253(y\159\31+\27\152:\128\245\183\25\252\207\169\9` \131\175\238\244\155Y3\209\191\26\223mYd\159\150D\252;\136\249.9\193\231\16p\10x\1551\191a\196i\137\238#\1782\242\143<\227O=\146\143Y\135\163\207*0\221Hm\1621\159g\248X\239s\234\0\214\199f\168\171\225\1326F5\254Z!\221J\220\193\167\27\1\253\232\239;\129\220\17\180\216\204\6\30\1\238\2\14\177\194\127\163\207\17 c\204\5\18.\5\234\253\196#\255\216\247a\1899z\127\22\194\15193\165\200I\145\1(\178\1433\206<u\0k\219\248\181e,\213\166(\230\223]\243/\162^*\143b;\184\243\240\159f\252\167\204\0t-\3\232r\27\155\2496\240g\2423{X\230M\198\92\176\162\254\168\161\229\151x\145?\251W$u\230:\0%\206\221\144Z\162f\25\6}\149\153\158\227(\226\9u\164b:4\241i\161\228\174\2\14\14`\22\210\1913\22\240\165<Y\172\181 z\161,7\160-e\159\252=\245\184\157-\252\16\248c\242\241\221_p\133\231IY\145\223\205,b\2078\192\236[o)\191_\206i/+\138\157\161\168j\221\178\178\197Yi\26]\141\173\250\152\145\182\29\128\158\1282\170U\16\199\169\147\248d\162A\20P\192\177e\176\34\207\200S\233\153\207\1441`\204\165\210\24\148\3\8~\26\235\165<\12\160R\243Uh4m\230\184_\140_\3?\230\18\191`\200I\139\173\151\150Q\207e\245e\13H\255\2501|,@\180Z\239\200\1479\195\21060d\172\1441r\222{\238\228\181\151\253T\193@\133\129\227\226\159M\234/\26GAm\245~\164\153:\133\143m\252\2181z[\5'\20\2535=f\185\135\5\190\194\10\7\185\192\211\130\150W\162\23J\92\193\167\219\207VVD\139\228\161\173\204e\153>\251\25r\170\220\180~\230b\214\229\222\10\1\184\186!\195\179\31\154\136\25:\236\164\195\14\218l'e\145\139<\199\128c\14\169\170\217\232'\130\199\177\240\172\253\27;\169ojV\237I\174/\178\197Z\34|\212\211\227j\0206\22\160l\19mn\34b\166\188\231\29n\161\199\183\128mt\232\163\2328\11\255\201\16Q\204Gvr\202)o`\200q\186\156\4\238\164\203.\150\217/\236\190\172\166\254[\25\140\219\234S%\14\162\215\216\190\155\4\242E\142\184\169\171u\24\0171\203\2\1432\207w\129\219\201\167\31\223b\153\3\0129ai\27f\165\236\185\239l\253\146\209\13\30*F\211\1735\25B\204)\21p\0u\130E\145\142d\1503\200\166\142\224*\217q\213b\181<rL\11\205\12=v\177\137?D\2435`\193\2}\186\192\18\9Os\145\255G\198\242\4\227\157T\6\132\201F\202\195\20&\7\138\144\209k\235\253\213\203\1551\23\128\163\192n\20\247\16\243\27\198\92D\163\203-^\236-m\153y\230\188\230J\221w\237\204\250\251\237<]sd\218\137\248\149\208)(\186\220\202<\223\7\30\2\246\147\177\143\21\222f\204\185@'H\5\246\147[J\216\152\130d\0031\17\179\19\140?\155H,\1696Cf\181(\220\161\139\2348\134\245\214\158\249t\210c\2158r\227o\177\141\13<\202\12\223\5\190$?{\137\92\254*\1\14\178\1943\92\226y\134| \173\177\213\254\151\9\2D\2454Q\5\254\130\9\144\142|G\160\26z\255\197\166l\137ckc\24\3\31\200\239}NR\221\21\9<\154\172l}j2\249}S>W\160 \165\30\128Z\3\212\223\16\194\223\148\234\219\165^n\164\0173\204\243 p?p\138E\254\7Wx\153\148eR\150\3=\22\29\216G\197\223\140\27\228\211UL\196|\160\157\132\213K6\141\172*\219\168+\163w\199.+G\144\149\152\244\180<\8G\127\187\246/\234\254\136Y6\2428=\254#\176\3x\1311\2073\224H\217\10\27s\158!\199I\184b\173Uh3f\13\153\129]7\234\134\186\145\192\186\219N=\20mUP\219\175\18\245\204\169\191\16\145\177\132\198\0[is##\206\136\3\1684\1R\249\221\140\22\25#\148\12\1\249S\128\238\190\243\179\217\236:e\5.\194_\25\160m\148\246s\193\140\236\209\227V\230x\144\22\127B\206\134|\154%\222\18\153\1794\224hu\249\185_N\20CU\21\142\228\180\24cb6\5\0<\2110:\233\26\174\177Z\19\197\240EVk\211$(\11\197\173/Hh1\204:\24l\185\150-?m\201`E\206\166\136\217L\143\199\164\6|\142\203\252\136>\135\200\232[\27\127\92F\192\208\6\201\23=\171\137a\186\198\173\29\148\222\141`*\200D+\16z\21L\187m\231\22{3\254\0294]y\244\228y\190\4\0075=\34\230\196\29\141K\198\159f 3\0]y\30\1461D\201\247\139\251\144\213X\129v\16R\215\129\29\169\3\239\223N\243\139{\17;\25_\196<\243<\204,\223\7\190( \233^i\137^\182Z\162\166!\250kq\34\2468u\199\153\174\172\156\1418\128\22\27\189T\207X\134\157y\153\128\189\208\4\162~\130.\185\217#q\2#G\156\193]\16\179\10\144x5u\230zJ\243MC\0158\148\26\230\209\161\205V\224\22`\153\17/\138\238\221\216\185\143\198\234\147\187\27\219\223\28M\245\162\170Is\185\245\162\14\16\142\220v\156r\246\9\14\159A\151\229L\1674\250\136\25\34f\208\244d\15\222&\191\183B\198\16M\23E\132!#\34\21\18\208P\30\3q\128\3\235\243j*P\5\20\129\148\245z\171~\200'\145\137\214'\30\177\24\1436\168[\136\155\198l\164\195\14\22x\24\1977\129\27\129\195\24^\2302/\10(:\174\173\173\191\166\170,\173\242\251\28\149\206\181x.\166,-\12\160\199\29(\218\1409_\214O\238\12\181+\162h\130YBj\13d\140\27\184\218\174P\131\10\252\189\176\193\155u\216]h\26\214\2095V\156\170\161\193\149\151.\234\255\92\218\2502CNY\227\174\227\146\21W\17dR\171\132\171\218\138n\141\175k}y\31-\174\247\161\149WWg\222\204\189-\179U\245\165m\186o\206\247\239\6\28@\151\14;\129;)z\2211_$f\23p\137\148K$,I\239{(\239{HF\159\180\204\8\6\242\189\1615\34\236fGyVP<R+\154^\235\146@y\6\25\149)\191-q\214\230\6f\184\151\25\238&\226\14r\250\2436\224$\25?\226\10/\210\231()\139\130\145dV\154\175,\254Nd\221\235\216\186\207\246=\158%\162[\226J1\27\232r+\154-1\179\252'`\3\176\151>/\146\209\15,vFx\166\218\141\254\246x\166\155\162\13\157\197\1767Ls\215!\171a\12jM\207t\171\171$_\216\134\168\0035\155\237\0f\153\225.`#\240*#\1\248LYj\141\188\218\215x\140;\21\208\218W5\186q]\142;\246\14\221T\22\194n<f^\226d\31\198\217\164\145\21\233:(:\18\149ze\244\215\244\232\240E\137z\0\155\200IA\0#\34\22\137\184\8\156\3\1421\228\0)\151\201\232Y%\193\192\217o\245\0004B9S\1319xZ\157\24|\173\156@\8\211qg\30\34f\153e7\155x\10x\2\184A\192\220\11\192\11,\243\12\139\188N\202\21\139\0e\151\203\218\226\131\224em\149\147\141\152-\31\249\253\158\165\203Nb\238\5>\15\236\4\2181\249\212\21\192\159\203\236\245\11\1408[F\148\144\193\249\204\178*\202\167\226\0\134\229\162\164\12\172\175\141\172H\149:eF\189\182\204,Q\135\204J\225\178\134\236\193|\234D\158&\20]\213P\245z/\1842\252\150\164\204-f\185\7\205\227\192\34#~m9\128$\224LM\192\177D\13\244R\191\190o\34\165\248\172C\227\208\142\235\226\155i\13{\168\162\127\219IG#fP\180h\177\213\234l\24o\228\181\13l\145\199\157\192W\233p\0\248\13\3\142a\232ye\193\208q\4UVP}-\239\28h\25\147J\172\255x-\156\128\242f\30\92\2403\162\199<\15\177\129\127\15|\21X\6^ a\31}\0143\2288c\206\202\235v\247\181r(\193F\254K\225\188\11\224\184S\222[\205\12\17sD\204\138\164\218\215\229\127n\180^o\22[m<\13\220\7\220N\155\19\226q\207\1\23\197C\0217'\6f%k\216$\139t\130D\250\147\153\147\1\12,/=\180&\185\18G\175\205\173+\235\221\132\234\231\253Zn\1812\226z\26\190\14\244}\235\236+\183'\92\31\138Qr\188U\155\27Y\224Ir\25\172_p\153\23HY\182\162\191mt82[6\134\160-\18QE3\213\13\25Ad\181\171\226\134r\1938\152C\229\208\19\7\3p\223[\219\3\254\10\153\239Y:<\10\220\234\181'\235\192c\254\208\18\189v\208\229%\18\246\145p\25M\23\195\140c\248\149\209\247\229L\192\1\138>\138\190\180\21\1498\1<'`\174\137\212\153\251h\149\162\166\27\248\3\224\235\192Q\198\252\3\139\188\194\152\243d\12<\7jj\210i\21\146\227\2275.\198\146\167\254E\244\159\165\203\19\192\183\3\247R\199\210O\222h9\130\25\169G\238\146\175\13\203\225\131\234\141v\188\5z\128\152G\136y\7\195\235\0128\30\240\206\21PS\159\224r\13\1918\2109\171E\187\144\234Kf\213G\215K\253\165i\152\195>\195\190\217\17\168\26\7<v\198b#fX\224+\178QNp\133g\24q\186\188/8\239\157\1283\169k\235U\173\183\144\3p\209\255\234\185E\155\173(Z\162\194\211/\235p;\1313\181\215\147\191\166\138\228\210\177\228\190\242r\160\203\173\192\163\146\129F\158\225/\145\203~\207\8\225i\214;\245w\3\240$1w\17s\0\195Q\198\156#\165o\129\208\21X\168Y!e\133\212\226\217c\2535\188\6\245\135\231\1704\149Q\177s\186QE\127\142\128\19,\242\26C>p\214\160\202D\138\24\31\5\1784\237u\16\218V\150\213+S\254\28_\217\1|\197\11\244\10\24\0gb\224\199\192\31\144\203.i\207x\148\24;\1296\157\127\147\182\0\143\161\248<=^\34\225\13\18.Y\227\155\195\171p\0~\212\31[\191\239\3\138c\15\249\206\130=\233k[&\212[f\245\133\137\28\246\219j\179\253E\127X[\12\176\22[$2n\4~\198\10\7\157\210\201\222$\246\134\8\165\218U\196m7\204\19\184\153I13\0161K\143\175\201\230i\3+\192e\224\188d\133\231\232s\144\132\203r\143\211\134\250?v\168\204m\182\161y\16xP\12\219\159>}\27\216K\202y\217\216s\192f\224n\9J\218\26q\222\5\236Bq\1376G\129#d\162\22\156\178D*\206P\149-\176\152\180\236nT\235\153Y\16\243\135s\2*\208>\13\181s\243gC\194\144\163tX\2v\208b3#>p\246e1\212\163\29g\92\253M\237\28\139\30;\132\177\28c\177\219\171m\20\187\197\137\250\247x?p!f\2001\34\254\137\152\195r\147\183\10\249 \186J}:?M\219\8<E\204nb\2462\2300)\203\232Z\4Oj8\128_[VF?\244\0E\187\148p\203\9U\3-3o\137?\1703Xm\1323\10\212\221\161\209\221\208\252w\2132\210t\5\248\187\0078\2072\251H\185l!\239\174\145\185\232oG\188\127Oj\192<\26\1682\250\2508\128\242\156}\254\151\219l#\226[\34\193]\92\155\0058*\174\148\30o\147\2403\217\196\147\169\1681\243D\236\6\190,\192\151\31\145\206\0/1f?\25\3\235\181\157\7\222'\226]bvK\214\176\213\250}%{n#\240\0\154\203\1809+JB\167Ix\159!\199-\195\209\222\132\157\157\9\140\165eXT\217\217D\138\179\2358u\224l\131\234\145;\2E\194E:,\3\219\164\195\163\1886\173\189?\226\18\15R\222\201\200\186t\230E\240\232X{\160+\153\228\156\236#\172\180\255\4\240\27aZ\18\11\181p\1331\191B\179\151\152\13Dl\5n\2\182\147\2030\23\155%\150M\183,\209`I\188\248m\178(6\197\2446`'-\14\211\2265\198\28\2458\1\137\215\9\200\188\145O\219\1T\128b\22\4\21\147\134Q\209\204Q\200qg\20>Ly\160\188\246\139\154\200\233v\5<\194\19Yv\25\160\153\161\205\13t\216I\143;\136xD\238\253\243\2449h\1\172v\228\143\203\185\129P\235'O\1g\164\229\180\157\22\15K$\24{\198\191,\143\161\172\231F\201\8o\0108J\187\7\29\1\247\17\211C\241S\198\92\180\12+*{\2209\213|\155PZwy\134\171\129>\240;R^.%\191\92\26y\254^\13C\18\246\208\230}4\143Ay\28\184\159\177n\144\199\1572\238v\129\152\159\177\204+\214\186\132\231\28\138\217\130\1387@\160&'\16\4\194\20nU*\28\231\25P\204\6f\185W\238\241\17\18.\148\178^\149C\183\219\135\237\2189\9.k\176K\204<\138v\137\5U\193`V\192\213\237\222k\127\151\132+\197\25\1381\9\151\1727\176\204\152\243(\142\150\168b\181\209\170MW\9/\170\242\141)n\23\16\241&\235v\198\146U\220J\139\253\192\155d,\162KGR\252\173\138\216\146\210'e\209\194\12\198%\168\168\233\151u\168\251}\155\15\158\214\142\129\202\1C\2514\152&\18\18\19t\15\154\134,\226\224\24g~_6\210f\155\252\199\21\11\232QB\218\156\165\203\231\152\227~4\15\8\225\167\24\242y\131\21\158fX\166\136\197\204\183\242\210A\27\248\153)\129\159\252\185C\155\237D\252\169\213go\186R`$\233~\228Eg&L\3\222A\196\159\17\241[\249\249M\214c\131d\147sV\218\157Y\31\31\2^`\192!\185?\149\218\15^\153S8\186\1+D\156\165\195\155\228R\225\183K\249\25\2\13\149d.\127L\1513\0129Qc6\166^\230b\202GA)6\1z3\129\206I(Z\219\231\27\244X\224\171\192\159\2}R~\206\128c\178\1508L>\1513P\128\167U\0271f3\0177I\144\221!v\182(x^\193\24\188\203\202\216\138{~\1\195\187rF\226\24\1958\22\2\144\14\212,Q\227(\161k\0\17\25+\192\25Z\28@\179\155|z\201N\211:R\243\221\141f\137|z\173]r\152\149\164]\144\161\233\211\226\172\164*'\25s\166DI\11\246WZ\130Q6\241#Tb\212\143\137r\203\132Ic\206\166\145\221U\31\225\140k\228\157\30w\10\144w\159\252\141K\210\235\29Z\209o\179\24\230\141\18\153\143\1/1\226\16+\188C\159\195\146\14\27'\242W\6\209\181\250\234\179e\219'o\177uh\177\2172\254\236*\186\25=\171l\210b\0'\1971\216\209\127\1558\170\226>\221im\182\238\4\204H\151\27\17^f\204\235\34\2495\1465\245AFc\209[\171nB\198\128\132\203D\28\160\1976!\210\236\18G\176 \224\161\178\254\2396\34\30$\226\138\167\127\161j\206=C\139\3\26[\163\182\153\1511\132\135{\170T\191\237\156u\0161\199<\15\209\225\175\128\155\129\159\178\200^\12\169\204B\216\152\144}&b\183\196ub6\209\226nI\233o\242\218yXeUh\15k!@\253\134!',[\26+s\202<\17@\164c/\197\213\129y\230\240\204z~\148\21164_\150\26\178\227\181\30>\204U\16$^e\200^R\150\28\226G\133\15T\192\160\251\241\200\249:\14k\205L\24p\170\167\188a\228\222\159\223\158a\150/\176\129\167\164\214\221.\198sY\162j\199\138\182\197\198[\4\0140\2285V8\192\136\211\242>\135A~}\133\250v\172~\239li\248\5\143\190\2056\224qA\217\179\143\160\13p\25x\150!o\136\250L5H\212\227\11\192_ZkK\141+\16\254\127c\224-\12/\149\0271\239.\1728]\134\252\255\165Nj\28\162\19W\6\210!b\142\152\0054\155\196A\221'\209\177x-\2310\252\3#\206\146\177B\194\21\18.\147\178H\194\146\220\243\21\171}8rJ\203\250l\133\14\24~\203;\222,\207\1427\242\13b\254R\34\246[\172\240w\2449\236H\164\215\177\156\142tan \226>i\127\222<\225>\135p\173\194\222.\2\2073\224UR\174X\247z\28\147p\209\217\216\212\0-\29\232qk\207\243\217\30\171#\233\2509:\28\20\208\230\142\15\185\249\10\143\219\18#\250\14\29z\140\249\23\175\215[0\15}\163\31\213N\141\209N\231 \173\2058\172\14\18N\30\233\140Y`\129G\152\225\7R\239^\0~\197\136\215\24rR\234\181\13\194oO\228\191%\1408\203\128\247I\184 N\202L`\151\197V\228\175\140=\127\204\208f\187Ph\239\144\205\182\193\219$G%\237N-'4#\206\169\200\202\0\22\201x\149e\14`\24Z\209X\149\10>3<l\1L\170\1 N\196\1.\9\167d?c\14\149\142<\199\159\150J\28\202\205\0\18\239\222\183\172\146\167\227d?\154\158`FC4\139hN\17s\9\248sy_\249\148\161\226\1\34^\144J\153\154\2o\234etU\199\170\202\2\92]\131\216\209lp\163\127^B/\240(1\127#\17\250-F\252\132\17\167\5\168\211\22\216\215r\234|M\135\14\187\129oXe\181\241J3e9\214V\131\195\221G\198\11\12x_Z\161\203\226p\251y\9\144\143\144\170\0\152\161\3\253m\31\248\136k^\171\242\206\3R^'\230(m\238\19@b\147\252\173\177\128?\137\215\146\233J\10\215\242\156\129\6\30\167\1972\9\251\197\201$\222yp#/\226\143<j\232h\21*rV\01901^{\166\158\254\231\247\170\19766\243m\34\190/\14k\15}~\2062oH\2492\10\28\236\224\11\166\168Z\230\225f\29\177\149R\186\181~\139\205\2106|P\162\159\10\144>\222\7\158\177\14\212\2441\147\172tJU\134\149x\4\159\252\181\140H\152a\159\212\224\197\26\21\160\240\21\203\129\159\1Nb\28#\31\202\6\180\141\223v\0#\203\1T#\174X\135\136\20\251,\239\241wE\11q\134\136\17\17\0090C\194qb\14\201T]\145\189|\149\152\14\1778\229\184\188\199U\249\155\209\34\165\141*3\204\177\133y\225e\1296*\223&f#\179\220K\139\27\24s\6CJ\155\167\196\248\1433\230\167\244y\207\26\211\141\2\19\130\145d3_\6\190\22\200\160\11\241\147sR\158\157\148,rFJ\202-bGW\1287\233\179\191\196\212\138{\157\223\255\1\134QL\202R@\139\92\175\130b\135P\207vp\2043\163\207\152s\196\252\142\152\5\171\174\26K=^E\213\220+n\150\27\182S\234:m1\16\159 \166\5\28\19V\220\208\27V\162|\147\21\25d\0248<2i<%\214\159\132\172\143]\218\194\141y\203l\11\223\3\254\141\188\198\159q\153\127b\133\247\228\245e\181N\135\173\207\167j\147\130~+\200ezU-\190\185\178\238\239\240u\224[\158\211T^\228\127\154\145l\202\176\172vR+\161\220n\13%9H\17\177\194+\204\240(\24091\252gI9N\196\141\226\136n\20\135\191D\194\169r\152\167\138B\203\146z\231\31\167\130\239\184F\231\182<3\137\148\5\195\180r\4C\162r\141G2\149:\34f\175\128\132\179\22(\2530\176\139\14/\147\240\1347\175\208&\149\251\156\150L\214\145\231\4\181\135\210\183\136\152c\134\187\153\227\155\210A\217L\139s\210]\185M~\239M\134\156\146\182l\228dt\21\168\219\163\197MR>\222\27h\149^\1\222\3\222#\227\148\232\3\248e\138\150\223\26\148\0145\92j\13r\12\224]3_\219tn\205\171j\178\206u\161\135z\25P'\161\196\1\6\147\159u\180,\207\218#\226a\2241\234rV\23\5T[\178\192\171\182,\240E\224\5\250\28v2\129\240\233\177\153w\134\92\230\181#\141\131FW\189\223\252\245\182\217\206F\190K\165e\255c.\242\127\172\169\189\144f\189i\148\203\174gW6\151\190\206\243\214t\233\178\11\248wr\0152\15g\185\2\28 \229E\225\152\143\172\22jHW\223w\4\137s\192f\181is`k+\127\1\252u\201l\203\215\228\22\11 ,\152\164\191e\200\175\24qN6_\238\4\242)\191e\7\0\204\215*\241\1927\21\28\172\169\178N\27\8\157\21\206\193<\17styHh\176\243\129.\196\219d\252\146\17\167\1332\0282\146\145\7J\186t\235\152\141l\226\155h\190g\1819\199^\22\187\140\225\239\233s\168<\244T9\228\158\0301;\164\164\186K\162\185\253Z\13\176\15\216\195\152\179\164\12\130\221\174\162}^\241h\198\30\19w\197\153\2071$q\153\158\22-\166\166\227\168\194\2\18v'\160Pk\25x\34\4m\135\133\230c\11\225#\162;r\211_$.\251\153\198\138l\155\229\17\186n\2v\210\227yF\236+7TU\26$\222\25r&HG\174\151\8\8\161e#m\182\211\229\22\20\15JD\209\192O\184\196\207\203\174\10\165 \183\9\136\170Tc\185\161\225\157\138\180\226gV=\203\1\20=\246G,\244^\203\230{\0318\12\28a\200)\137\178\3gS\215K\34\155P\21\26\240\169z\242\249:\15\185\200/\216\196f\201>v\200\3II\207H'h\3\240u:\92f\196\211\242Z\250e\196w\241\156\250\176\24\214\145\24U\6\230\234Nh\198D\181\211\129\243G\159=\2448/\233\244n\171\197\169\128{\5]\248\185\204\20tH\229^\167\22 \232\150$\21h\23\179\129M<)\217\223\1888\220W\196\25\22\6=\3\236#\225\18\17\243N\230\12\154\152\157\2105\187\213\194`l\158\1962\240k\198\188.\153\173\139o\213q\173\1806.^\159\143(;-\177\144\30l\249\229\130\12\129w \165}\196T\168-\150\191\160\188\142\26zhh\203\235.\232 \168V\241\197\139Tw\0\252\146\152XP]\213 ?\174\202\249\238\252Z\0\190C\155Md\236\179P\2451\186\92HcQX\19O{\222\212\210\246\136Y\230y@@\205\29\226\128\138z\236\151,\242,)K\210\0131\229\251*\188\184)\239\170iH\241cO9\167U\195U*\129\135\142D\225\251eS\27\11t{\142\1487\173\25\250\129\149v\247\157M\157yJB\182\148\155\9\170\11i!\229\140\208t\164M\249w\204\241:\29\30\145\178\2374\9{\25r\146\14;\173s\254\190F\139\2231\228\164\183\9\235\14\153\154\16M\177'Si\225&\24\199\17\228\14>r\156Ve\20+\188K\204i\218|^:#[\173\148\249\30\34F(~-R\234U\167\1650\26\223\1\228 \226<\11<\5|Oj\238S\21059\34\237\236\227\196\188\139\162G\198ea\230\181\0295d\205.\25\9\158\243\34~\145\161\28\19\244\254`9\213\232\150J\163\154\195\171g\2\227\134c\212\19L>\13\1529PW\211\252z\232\227\194+\231N$\23h,\156AU\175\185\154g\149\128\129\246\234\127\31\224\2017}N\12\250G:\188#\232\246\13R[\246\188\1\145\196J\187\138z\239q4\247\1609/\229\194\18p\138\148S\130\130\166(\180\180\143\10\214\2279\134\28\23\250m\142D\231L\186'\196S\23\173\188%\2248\176\159>{\5\144\234Y\252r[IY\149\250\6a\222x\236\128IU\230\212\9dS\29\25\161\253\162dF\218\2188\7Hx\189LaS\150HXt\144_w\243\184\12\202\186\10\148?\223\175e\157[d\140\209\140\0240d\196\7\196\188L\139\205e\186\169\136\24p\1409\22\233\240\159\129\155\232\242y\150\216g\181\249R\239\132\219:\229:,T\171K'\145\146\160-\131\143\28M\192\2529\18G\150\241*].Hw`\171\0210\238G\179\1496\199\129\179\192\25\134\28\147\153\252n\0137\138Y`\150?\2\158\148=w\22x\1501\199\137\232\1493\29\133\92Y.\2429\235\177Jo\151a\175\158\23\241S\224\247\178\150\239\148\227\193Uy\210\183\216\176v\25\151y'#\219\129m\92\150\4\30\0117\166Y\127O\5\2321\1706\251l\202\23\159\150^Y\149\14!\14r\227\253\154\215\143~\21~P \188+\1409G\196^b\22\196\0\182\1381f\146\246\142\165\6{\200K\243\182Z\164\164\188>\139\248\128\136\247e\192\229F\169[7\150Q\180\195)\224 pD\188\251\215\5\236B\186\23{\129we\2m\17\195\136\136\217\192{\204\129+ce\29nK\175.\21\229k\184\229\247`NZ\136\155\229\245\238\14\240\233\151\129=$\92!\163/\134\191\232!\191}\7\15\169\15c\153\128\16\172\189\226E\198\146\136\192F\133\23\164\244\165\189\213.[a\160Y\226M:<\7\252\21p\31-\182\144p\193r,Z\130\136.%\192\148L\7\186T\92\155\184U\141\145+\178R2C[N\203X\250\17Ed\140\201\24p\132.\255\23\248\11\139u\169\164\199~s\137[tx\15x\137\1\135\165#\144\201t\221\205h\190j\149~\231\196\248OZ\204\217\200j\23*\235T\159\182\148\4;\196yw\1886\237\17\224U\18\14\147p\185\140\248\238\250\245k\165IH_c\242X}\225\28'\30\14jV\253\154q0\130\204JwSY\196\177g\232z\130Vz\28,\3rL\161+Y\193\128\132EF\156\14\234\231i\222'\230\188\164ys\13\229BK\12\254\150\134a\166\216\250\254P\22\185\229\177\170\20\25+\1306wk\154\238\138\184T\174\213\214\232\172K$\177\179\30\219\248+\254w\135]\18\233\11\230\221\1565\164e\191\1581\240\28\3\25\188\202\201-\190\3\240G\178C|\8\127&\222\0043>EZ:z#\25_\209\167\207\179\192!\153\220\143\140\1\139\252\154y\30\2ng\142\251\25\242>\25c/\11\202\202\34\195\148\243\10\137\165PMm\168K9\0342\25Ym*\180n\0081\9}\246\211\163-\224\237L`\143t\132x\179\139.\251\132;\209\19\199\187\203\250\157\162\236\186\149\22\219-:u\34\175\1910\248\158\172\223Fy\238\6f+^'\229\185\146\25\153\137\225\215\219\164\131\1989\152\186t_\2140n_\150\192\202\188m>\217\163\143V\19\201\8\19\139:\150\130lW\244\204:\158\129\248\236\171\10d\204\13\231Q\137\150\221\192Hs\182\202tc\2301\169\178@yt\6\248\29\25\7%\11HjRh\21(\149\5\216|\1773\213e\227%\17=b\190$\29\144\217\134\215^\188\182\19\192\175\25\240\22\9W,\227_*\251\236\21\195\205\7\254|5&\159af&\28\92Z?\207\206\30}\181\165\205\34\22\184\129\127\139\226?\0\239\177\200\127a\137}\0308\235\1799\147\224\180\167\11\166\186\251\205\189\151\29k8\170`J\206;\237\211\25\238\147{\188]\12U\7\248'\133\145G\1q\215&\18[\226\168\0025\19\221\138\191\255*\9\207\150\217[\221\240W<Pr\228\136\1940Q\182\2074|/\3\184V\14`\146#\2407\207\234\167\152\132\235\225\182\7*\182&R0\139\1809?\247`\131\148\1\187$\205k\5^\251\5I\1637xm\172\213\14N=\6\188A*\3-\213\20\163_\159\213\29\0r8f5\187]\156\211\240ea\19\170\192f\177[|\175\144\176W\232\195}1\248E\169\253\151\156\254\186\235\144\194'\234\154\198y\8\21\0203\245;9z\130\252\245,_`#\127+\25\205\223s\134\31\9\9\205\4\164\228\199\181\174\141+\132b<\236\192\13$.\136j\143G\207:3\19\133\34o\174Q\176U2\173-\146\253m\9h\21\152@)l&\4\19\19t\162\2135\2\2460\226y\209\206\0248\198_oI\14\27\8mf\226\1>\174\131\207\252\227\193\175\229Uyf\19\16\200l\2\27\141\183\1289\168\24\151-\12?\226\215\15W\240\29@\155\148%\198\156s\162R\204\188\16-\238\144va$\189\235\163d\28'\163/\181\252\173R\243o\145\236A[\227\208\179^t\188\5\216I\196~\34\246\144p^R_\0238\242Y\148\160\232\176]\230%\182[\211\145s\226\132\252(\180\34\28\135\243\192i\12\135Jzg\190q\150\156\168o\183\219\220\136\145xQ\223\92\1974dU\2PBs\153C\13\206\241\142\92\182-w\4\149d\155\34\165\207a\22x\1\205\189\192#\204\241\22\203\236\151\181\206y\31\153\0\138yF\149\15\230\232\1788\176\5;\210\154Q\22\19\158yl\27YrqY\9\14\250\200x$\200z>\150{\164\164\26\183\216$\29\150/Y\237\230\166Y\10\245!t32\1\143\207K\215\224 \3\201 \221Z\127\217\2r\155@\191Itv\26\6\221j\235z\1733\128\1719dRM\16RT\142\178N\211\17J\161\239\185B\9\157r\138J\2138\8\170\4\215\144\14F\129\246+K\146\1698n\187\210\212+\156\207Na\186\221\0280\210s\192k\18\157\187\146i\180\128\203\24\25\242A\192$\205\221\162\182\179y\149\20q$\160\227\1\18.\201fY)'!mf]\177q\252\168a\156(\154}\204\19r\212\132R.\242f\22Z\206\2334\11|\153\13\252\173\204\242\31\18\160u`\233K^d\145\159p\133\23\11\174z\131\180|\18h\01961([^7\197U%\246[\171\2468w5[\209\245\24y\182\230\127\241\220\18\231='\181\127Ay/\186O\203\192Y2\206\146p\137\132E\139\169\23\34!\245\29\208\182\174\165\153N\136\248W}\168\206\245r\0\31\245\4\213\200\19\170\12)\239\196\141\202)\245r!\1824\13TM\22\203\175\237l\213U;\195\200\231\177\31\182\228\178\252\2120\241\178+#\92\249\15$\138o\179\6\164\154R|$R<\199\136\3e?\186\34u\20\27d%`\244}/]\28\7\250\250\230\19(\247\148\199\214\139\29'\220b3\155\248\22=\158\148\247?'\239\191o\137y\236\225\34\255\149%\222,\15\150\169\191\23\159]\1535\240S\180\151%v\0023+\157\160lZ56\172\189\242\213\23P\213\150\211pO\222\169\183\222\0189=\203~_}\11\221\183\9R~\217f\207ed\215J\234n\1738\128\213\143R\174\139.\234\137\167\2344\149\12\225\3/\8\214\186\238\223m{\152D\151\14\247\0\223\244Zr\170\161fT\13\145\1900\252\129\213I\233\3G1\236\17\129U\159\210\233k#\132\181\241\195T\228\236:\28\132\25y\17\184:\0110f\129\0147\211\2296:\220\12\0249\29\24fxR\218\184\207p\142\0311\224\136%+\239\147X\146\134\153\13\2\173\230\216\147\234j{\18Z\157`\153\25n]7\207\205\216\142\194\148\2.\166\198\208\179En\178\137g\27\1726\193\250\177\1417fm]>h\161\28\1632\181E\240K\134j\227e\214\92\129KA\142,\213\219&\13\127\26\14\181\172\218\147\134!}^\163\195\7\162\221\255\128\23\197\213\4\230\34V\26\185\8\188*\228\143\145\240\183\151\25s\177<\255\207\221\28\253\160\14\190\177\162d\214h$\230\19\92\183\204:h\163\238\230\148\28\237]\1481\3~/\153A\161\8\28\145\178\196<[\128'\217J\143+\2523\139\188**U\1491\154\160\2276\129\255\136\211*\204\200D\25\170\2241\180\4cj5\24\127\211Y\10MS\178\254~\202&8\128qM\239\210f\234\185\179\24\245\161\181k\229\185\215X\6\208\156\17\212g\17\212\4G\160\1734\174Y\223@y\234\176!\209\206z\6\208u\168\1859V0O\151/\10\229u\214\138\226CIso\144\244\214w\8o\3/2\228\1325\172dG\186\1453\188\225\30\178\226\242\231]\145\212\186\222\226\2459+A5\140\150\1995\192\182\174\158\171\209\204\176\137o\208\229\0072E\247{V\248\159\156\231\231$\92\242D^\234\173\204\171?\162[7`K\173\218\129\157\205c\241*p\246b\232 \213,\192\206K\2G\233\133\1663\179\218)\221\215\248\138Y\219\151\241\184\224\212\162\181)1\226T\234.\23\144\178\157B\157\155\160\2\253\253\186\234\175v\250\244\133\244r\191\164+\231H\242\175\136xE$\158*y\245|~\127\1\205\13V{i\0\188\195\144\183\201\202\195>l!\147\161\197C\0316h\27\216\200~\19\29\244z\26?\30\34\143\195\2283B\220\209dd\164R\142\165@\92v\17\12)\23y\142\25N\178\129?\1\158`\134o\179\200\239D\184\230\163\188\158\20SN\212\217d\181\172d\172\134OC\210\19J\128\208\136|s\11\208\1572M\2\167*\249F\159\6\15\230\253\4\174\181\238\0\152\208\210p[\141\202\234\13\231\180\210D\22\190^6\184\199x\133)\206vm\1519\184B[\12\223?\230\186M\202\178\1339\196\229\220\195\152\243\24\14\163\216#\237\205q)\249U\1]\163\198s\237\234\233}}\234-L\148\201>\181ur\157@E\133.\210p%\173\222\226a\196\240\12c\174\2402\25}6q\27p+\29n\150S\145?\170\17dV\27\211\212X\171\245S\145tC\192\208\92\253\25\1444\16rR\2390\21{&\34\189\214 \223\191&\0070\217!\212i\201\202\195\14\148\2473\174$tH\214\202g)f\214(\172\174\241\246\219^\183!\170\201\131\215\233\153I\224\224\19;\186\143\26\4:\154\248\223k\229\172D\223\9\24\143\158\155\202=u\157\129)\163\175\161\207Q6\241:p\135\133\200g\1\221\198\143\194Q\209\229\192P\181\31\210\9\1\1639cT\19[\220\190\3\8\209sM`\2\245\186\173\225zv\0\171\149\11!\18\146\186\170A'e9\14_\0084\231\186\143J\0\169NM\142k\169\164\189yB\245\160[\243\143\27j\250\164aT7[\163\167%\219\233\175\178\1928\227\28\205]\221\219LJ\184H\14\208\184\192Y~J\196,}\14z\218|~\255\251\195\151\5\254\30\169\131\205\133\163\160\1\131j\230\181\212{\240WK\207\189\238k\184\214A\192k\13&\174\206\222RAL@O\152\221o9l\195\144\232I\5\16\209p\188\246\216\3\129BB\29Y\3\127\127\173\25\254j\224`\24(\196\1j\171\159u\211\228\180\241T\169k\183?\154(\235\225\189\163V\17\1875\141l\188\208\252\197u_\195\152\207\198\213$\197\21\250\201z\138\23\154IW\162 _\213\180\177U\215\250 \146j8b\219\149o\10\31\251\1576\204\232\175\7\195o\202\6Tm\220H9\197\92\228p\253M\9\160e\171\204.\92\235\236\209\172j\232fb6`\26\156\1\159\210i\214\181\235\255\3\129\221)\27cu^\12\0\0\0\0IEND\174B`\130",["lightning_3"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0#\182IDATx\218\237\157\217\147\29\199\149\222\127Y\203]\186\209\141\149\4wp_$\0137QC\173#\1373#{\20a{d;\28\1587\251\201\203\171\223\253\127\248\217\142\24O\200\150-[tP\20Ek\23=\220\9\130\4\1\18$\1\16\0\137\189\183\187Ue\250\161NUefe\221n\130\0\9\144\149\0177\238E\163\251.u\243|\231\156\239|\231\1642o\26\190@K\1\17\10\229=\142\0\133\34\146\159\213\247\229\227z\25\12\26C\14\228\152\234\150\1\26\131\0014\240\133\186\176\221\1866W\242\5\250\172\165\145\2077x\223\240\149\252\174m\252\197\207\140e\236%\184\168\206\240\187\213\1\192\213\233\249k\227\175\141;\177\30\199\2428\14\24\191B\17\147\176\157\132\29\2048\203\148Sb\236e\132\160-\211\239\128\160[\29\0\92\133a\127i\232\177\24zR\253\187\254y\228\1Aa\2041\11\236\228\9\22\248&k\252\1463<IN^E\0196\200\152\206\248\187\213\1\192\213\22\246\199\18\218\151F\159\202\227\196\1\2\219\240U\21\250C\196\144\5\238\2\190\1936>\226<\191B\179\142\177\140\191[\221\234\0\2243\245\244\161\144\223\245\252\133\177\167D\164\22\8\164\214\255E\242\12=\18\150\208dD\244X\230k\192#@F\206z\245:\133\199\239\140\191[\29\0|\2309\190\235\181\149E\244\213\198_\27~J\204\34C\238&a\1371\199\209\172\163HIXf\145/\177\192\227\192X\158\235[@\12<\197y\158E\179q\137^_\181\220S\17\141\225\251nu\171\3\1289F\175\170`\221\245\252\145\229\221\19\20=\34z(\18\250\220\200\30\254%p?\19~\202:\7X\224^\6<\6<\8\220b\189\20694\127\199i\254\7\19>\144\178\31\146\239\155 \239\224\254\188~\143>H5\255\222x\207m: \232V\7\0[\169\231\215u{e\25\127l\133\250)\17}\20\0091\219\128[\129\135\232\179\141>'\128\7\128=\192{\192S\192\14\224:\224\143\156\225gL8\129!\195\160i\214\251Ue\222\198\242\238.@\217\145I(\1300U\137Q\201\243w@\208\173\14\0\130\198S{x\188{\183\188g\231\254=\20=\20\177\24\241\134\24\213]r;\11\252\146\17\207\178\206\235D\244\137\217\198\132\15\152p\210\18\1i\143\237\175\223Wa\188\198\9\241\221\146b\228\1\152\242\140_\163\208\22\200h\235\245l\237A\183\186\245\133\0\0\0210\158(P\206K\2%\1898\144\2\164@L\202.\224zy\238S\192s\140y\153\17\135\152r\26\205\8\205\12S\2212\10\245\159m\252\170\34\14\203\176_U\225;\141t\164\9Pm*C\237(\12\17\229!\2/\157\218\176[_\0\0P\13\175\239\215\241#+\180w\25\2536\16H\5\0\34\250\220*y~\6\252\31\206\243\0112V\209L\196\8\221\144\220T^\25\203\171\151\188\131q\34\2e\193C\19\176|\205\129\1734\172\165\197%\232\1487\1360d\150\210`\179\148\160\3\136n]\147\0\160\26!\178k\204\169\24~\175\10\235#y\92\3Aid\2023\184\164\170\12\244\185\1X\6\2060\22609\27\149\12\1844x\156P\220\246\234\1651\155\185\229H?b\241\181\0078\0P{}\205\20\195\20\195\12\205\20\205T\128JI$\160\130\0`Z\8\197\142?\232\214U\14\0\170\165~o\203vc\171\140\215\19\195\239\11\169\215\183@ \241d\190\197\243\197lc\129{\137Y\1960C\241u\185\6g\200YC\145V\158\182\169\238+=8b\248\225\252\222%\254|\5bbE)6\8\148\0P\26\255\12\195\20\205\152\156q\245{\5(DVZ\224F$\245;2AR\209\5\130\14\12.\239\2225_T\0P\1590\220\156_\190+C\230\176\225\15\172[O@ \181\12\213\141$\150x\148\136\191\1\150\196\155\14\229\254 \1541\17=4\160\200\196\232\242\202\243G\34\8VU\20\208\222H\228\167.\225JD\1\2.ph\1\128\137\220F(6\228\190\4\129\216J\11\180T\10\154\161\127m\240\218\34\14k\195\239\8\197O&2\219<\2372[x\158\16X\127\170\169[r\25\5,\151\34d\153\199\234\2519~\155\225\219\183\130\220\235q=\3\246\0019\25\23\201X\1970#\226Q`\151E\216\157\4~\207\136\23\228}\164D\149Q\232\138p3\196\194\9\24\11\172j.\34\34\153\211D\20\6\128\146\171\136\217FDJ\206\6\154q\149\247k&\228\172\163\232\145;\169\205D\34\129,\24\1\212\6^\27\190_U(\254m,B\177\139\10>\174\192l\171\198_\92a\213\2\2\155i?\1748\24$[\190\0\225z6\173ul7\0315-\245r5\199\240S\167lW\24\191m\236Cb\134\213\227\242\247\23\184\31\248\11!\247\12\9c\18V(\202}7\201\251\200\129w\129S\228\156 g$\239!\173\160\1614tCR\177\242\190\241\151FY\2\143\205;\184\196e$@\145: 0\224\203\192c\192\0008\13\28Es\140)\167\200\184`}\238\148\92n\1381\17S43I\25LPH\228\242\23\246\220\130\178\154\160\173\8\162\211\26\204wL\4\202\182\202az\252\235g\28%\8\158\253\1689\218\15\2559\174\232w\162d \136\10zz\223\224C\185n\27\2\26/\228lS\203mn\248\165\199\239{\134_\222jQO\159\175\1\127\6,X\175\217\6T3\249\191\243\192~r\2463\230=r\214\172\210_f\137~\176\154\138bGR\236\242\13Q@\130\0289\229\202\136\148\132G\128\239\130\128N\1896$2y\142\13^%gMn\235U\148PT)f-\17\0\213\207\235rb\201+\20eL]\1493mP\208\222\140\3\211\25~\235\204\8\229\13\137\1933~\237\237{\213\226\248B\128m<\226\153-\216\210'\2\1288\128P\180x\177(\0\4\254Ep\167\226\216C3\92C\178\203z\165\225\247\172\92\1906|\215\211\23\143c\6\2\20Ca\243\31\7\30\178\242\222\168a\20\243\163\151\11\192A\224 \27\188\206\140\243\141/\179\238&,\189x$\239yH\1942\9\187\128\221\242\251g\201Y\21&\223X\169@\143\136\135\129\175K%A\183\228\151#\224\1272\2265r6\200YG\179A\206\168\170\14\216eIU\209\127\198\243\252\153\163ep\193\173\188\255\162\3A\184\220\236F{~\2336\10\10\184p\174\191\11\0\174\13\169\6\23c\170*P\173\3q\159K{\17\223'\6\4e\14\154^\192\227\251\232\23\7\0317?\136\14\136Y\180\7\10~y\2046\254\190\23\226\215F_\131@_\26y\150\232q\11\240%\224>!\246l\227\31\1o\3;\129\27\197\216\182\178f\192KLy\134\9\0318\225\159\205\228G,\208\231n\10)\241\245\20\242\225e\203\163O\128\139r\179\27\135\150\129}\22s\172Z<I\4\156 \231\199\2048\139f$\17\192\4\195\1962\92\227\245\23`m\164\2042\252\169T\22\166\206c\211\136vrO\233\248y&\10U\203\176\24\183y\140\198c\187\186T\27\177\191\231\155io\20P\129\218\222?\247\190\135\204\2r;\165kK\179\183\10\6\170\6\128Cf\219\28\181]\29\194\170\138\232j\19\177\216\225K\238\205\204k\150\172\236<\218%\247J\131_\176\238\7UJ\144\178\139\132;\197\240o\151\252\217\246\240J\228\188O3\230 1\3Rn\18\16H(\186\251\198b\160\187\128;\228\150z\6y\18x\150\17\251\209\204\156\13\144\178\131\152\239\0\15\7x\20m\145\140l\194\22\151\175\245\174\188\159\235-\146\178\252\255g\153\241\188x\242Q\21\254\235\170\20h\188\141d\167aYe\228ueaR\129H\253\239\18\16J0\200\189M\247y\4\130P\136\31\238\26u\203\203\169\229\4\149C\186\214\196l\238}\02386\229*@K\145Y\153\158\205\26\160\172\29\5j\30\1368L\128H\244\185\135 \8(\243\182\217\211JZ\185\242\218\180!\185\245\135e\214aL\214@\179:\164\193b\199Ke\222@\194\250!\17\11\196r+\192\160\8\177S\174#\230^\224\203\192\205\214k\219\225\190\1\222\198\240\12#\222\147M=\17\17\141\159\162\128\34!e\7\11\220\7|C@\197N\0192\224\21\224Mr\206\161\217 e\183\144\140wn\209\224M\192\211+\235o_\6\14\200\191\251B\10\222e\253\2059\224Ir\206`\200\171\10\128k\164\134\152ER\246\0\134)\167%\253(\211\4\27\0\198\206-\23P)*\16~T\144;\222\204\4\9)s\13\15\138\177EZ\1377+\162tJ=Kc\210\179\202\183\145E\254\213)\151m\172.q\236\234Y\234\190\17]\2414.`\219\160\156\5l)\20\17\152\214iT-\149\8e\2225\251\2\225I\228)\214\18\167vm\3@\137d\2250\198\191\217\249tli\243]\227\143X\168\154p\6U\152\127\191\228\215~\152\92\134\237G\128\3L9\200\140\179\149\144\166\190\144\153\151\130\184R\225\148\157,\242#!\230\140w\161r\225\8NK\168\191'\240;#\9\247/HT\176]\194\253~\224\235\200\133||\5\205!\9@\19y\206=\192?\20\141B\249\252'\128\223\163\249\200\234\15\200E\146\180\13\197>\185F7\202\223|\8\28\198p\152)\31\146\179am\166R`\180a\165\21#y<\150\200`j\149\26\243\6\0164\189\140\153S\211\190\22\188\190M>\247\173\219\208\225\162j\0H=\192\215\129\208=\0926V\149NEY\21\4\237\168?\1818.SEg3\7\8\236\239\164~\29?\205nKw\28@P\230\168\249\147@\254\147X\185n\210\18\10\197\1R\205\246\254\246\155\158y$S\25\1\164VyoH\204\162\128\193\18\3\238\2\254\4\184\7\216\214\226m\215\128w\196\240\143\144q1\224\229&\1587\195\169<\212\161^\196\144\187\25\240\239\172r!\30\208\248\155[U\134\12'0\172\162\25U\19\133\34\150\4\8\0208Q\200\148\156\179\228\172\0046GD\1967\129\175zi\205E\224yiZJ$\245\185Y\162\133]-_\250\26E[\243\219h\1423\19\197ci\232\133\247\223\176H\198\145\144\140vj\208\1406\154,wH\128\244\169\213\178/\209\248m>\199\1758\217\149\166\1949\169Jq\234\207\139\180S\223Y\229\232l\0\240\203\198\133\254c\17\136e\172\92i\204\211F\170V\236\223Pd\230\2435\161H\141\205J\248\202\1564\127\21426+\1774\247\169\211E\167\170RXq\161\10\196\218\168B|\191\153\197E\175\26\21\235P\171\188\200=\250\220 \249\245\131@/\144\223#a\241\27\192[L8A\206\154\0\206\184\218\2005\0L\173\188\214Gdw<X\204\34;\249K\224\159\137\247f\19U\215Q\224W\2048\229\228~5Jg\129<\218N\9\34\143\12-\0006e7\138\127\228\1Q\217\3\176\34\215\165o\241\15~D\20JK.\10\175\241\30\154#L8J\198\154\24\253zu\211Ud`\167\4m \2084\244p=\252\179\212\23\1689\198o;\160~\131{\170\211\208a\5\18\3n%\226\14+\178+\247\230\0\248\1361/K\5\9\143\239\170mj\200\151\129?\149\239\241\13f\188F\198EI!\166\150\19\155XNl\26\224\7\218\128\128\22\0\136\154\0p\218\252\181S\223v\135d\218\179\243b\25\151\181\157\148\189\34\180\185EX\246u1\134w\152\241\145\132\156>\179\172\3\130\154\164\34\0\139\139{\7\240\231\194\172\251\249\189\150P\248M4\135\153Y\237\186\197E\218\168<Z\169\161\175\149u\185\5\0\202c\244]\178'e7\219x\144\148}\20\131@\254T*\12\198c\238\15\163\249\5\25\231,\222\195\206\217B\200\172\27\134\225\138\132\234\2058\2246\224\7\192m\1\3o#\28\203f\1618\192?\2169\224:\240<\19~M\198\5rF\149\214\160\140\8j\16-\155\1462\143\208u\165\198~9\203f\183\253\255\255\236\24~\191+\212\247\248\11\196,\138\241/J*:\144}\177G\180\27\143y\206\193_o\144\243\11&\28\247\210\233\152\136>)_\5\190g97\128\227\192\139d\188-:\148\137\197\219L\131\252\140\174\246u\136\180\213^\246\175\2CrE\9\152\178\203\10k\148\23\22\151\6\162H\216N\204\195\20\19sv\7\4,w\2_'\229\4)\199\196K\175\162\197\203d\172\136x\165\14\171\237*@\202\253\192\247\229\226\218\27\190T\237\29 \231]2.8\23\1666\248Q\21\194j+\151u\195\127\227\200s\253\252\207\208C3e\1989b\134\196lc\7\167\128\127!\159\215>\4\164\135\34\170\192\174\206\219fs\12F\183\176\195\1975\1757\228\2\27\28\166\199E\18\158\160\24F\170Z\200\172R\195pX@8\1462\227\237\146\26\168\0`,\2\223\163\207\16\197/P\92\172\174C);\206\5\144\148\128hA\164\214@\218\0043\151\1522\228(\11\248k)r|\133\244\5mb\27\229\17p\137\92k\187\220\92\26\252\162\0\1926\1\132>1\203\244x@\28\193\205\222uT\129\170\206\151\136\185\142\5\158a\194a\1\249\152\152%b\190\13<Z\165\14\245s\220\2\220D\194\251$\188\11\156$\231\180\164\180#\139\187q\203\182\218\139\4\220\8\2058\242e\21hp\3\148Y7\255\161\250a\161K\239W\243\238J\244J\184UX\242}\129\205\164\156\208\186YS\159J\217\237\0294/H\215\157\219\226\27s\27\240W\18F\217\225\254\25\224\15\130\140\171N\147Lm\236\163\170<f\231\253\245\197\202<FVyU\8[\210\219k\232\17z\92\199v~\8\252\131\0\242\255\1405\158\150\215\154T\30\211}\237\188E\28eG#\182G*\189\209\0341\3b\1823\168&\18/W\28B\161-\152HX\127\144\153D\34\165\183K\216\142\226\22\217\1807\8h\135R\170\231\153\241\0123\206I\255\193\134x\161\13\235Z\206\188\207c\2\236\179\2466bQ\1902\158\234\240\242\31\159\166\130F\31.g\219\223\241P@\2226\250m\18\5\12H\216A\143\187\196`\239\241f<\170\150r\174\29\181N$M]\147\235~\131e?m\127S\174\169\128\250\9\224U&\188oE\211\182\174#\243RN\27\160\141\211\169\234\170\27U]\6\28\153\255(\181\242\251%\239^\144\205\181&\247\3\17\218,\204\9Ei\1\6\223k\29\1~\131abu\236\245\164\172v\147w!\142\0\191f\202\137\202\184m5\156\205\92\215\30\127\226\133I.*\218\225p\179\212\233\170\17k\15\209'a'\203|\141\132\199\228}\222.\249\247\147\92\228'\150\225\143\156\186\186\159\0104\243f\187Y\200\141\0\202\144\180|\15)\187\133\241WU\179P\233\5j\1316^\239F$\227\205\151\137\217#z\135\135\229\187\180A\224MI\9\142\144\177Z\25\198\132S\1409*\252N\230\17\185\4<\127\222(g\149\21\24\155\188\10\165D\159\252\220\7\213\210\157\153x\181\253~%0\243\141\191x\188\196\128{$\212\191\219\210\135\216\251\254\132\168FW\171)ME\218\250\136\21)Fs\164\242J\156\226\138T}\230q7\235\226\4\247\163\25\201\245WD\164\24r\137\1723\139\128\215\155\12\163\245\34\0c\254N\216\246\2517is\212\30\251~Rnk\194\3\236\19!K\178\201\7?$lv&?\187Od\188\246z\21\205\239\152q^\12\191\204O\215-\230\186f\250\219\242#\1309+\13ys\147\248\172y\137\146\1\142Y a\137\1\251\24\242o\196\152\222b\198OXc\191xP?\2\201\188\174=\159\12+\191\140\18\128\250-Lt\223\170\188\196\1291b\198\19\5E\129iI\197\231\234q\143D3\219=\16(K\169\167\133w\216\5|\4\252\154\21\158c\198\153@y\11+\228\180\203\191S+M+\203Y3\143\197\254$\209\128\10\200\211c\15\212}\13\139_qZ\240\0`Q\188\254w-\130\206\223\247\171\192\203h\246\147q\222\225\184\10\14\235a\224\9\185\182!\2\185\180\175\243\192\11B\204\222(6\176g\14\191c\128\215%\21^\2\246\202\247c\128\131d\188X\157U\17\214\7D\178\175R\159\31P\198\152\153\24m\27\147l\163H\14\188\10\188&\228\215\180\250\128E\200\186W>\208\162\220\150\133HK\189M\255\158l\180\30p\175\212\188\203\205\251\6\25OY\0130k\214m\195\138\0\198\213FsK\142\185gt\186\165\17\137\192\156>7\29p\13r \233\208Nv\243#\224G\226I\1431\227\191p\142g\4\141\167\21\131\238\19\144\166\21\0\252~\8w\206A\9Fu\211\145j4\145\184\207\25Y\13K=\167\166]t!\222\13\252\208\210U\2329Q]\6\188\196\136\1592\225X\139\216D{D\232\180!6r\245\0053\15L\244\199\168\22\2163\30\226\150IK\238\224\21?\181s\9\191m\2\238\203\164\252\5\240\181\1925\185\0\188%\229\230\19\242\25|\2\174\200\245\135\220I\196\159K\148\152z\14\209\8O\243\130U\205)\5`{,%\232\14K\225j\188\158\131\144\147~\27\248=\25g\172\210cOJ\141;\228y\175\151r\186M\196\163\1401\198\251\176\19!j|O\254!\240\7\166\188)\155[\7\154\19\168*\7\245\6\190SPq0\231\3\24\171\214\253c\198\28C\179A\198\138\24\254\170\213\0137r\234\251:\232U\242\1502\20s\136\1628@\12\134\166\14\245\233\177\151]<!\229\194\221\192\127\229\20\255\137\25g,>`j\17g\225k\213d\168\155\17H=\197\216\30s\214\230\253\219\0\192VZ\14\165\202p;\138\239K\152\27\205!\183\202\199/3\226\199\2048\23T\152\25i\179\174g\25\140\26B\163Pi\214\173\208\2329\253\240\237\164^\179\139\212\158\254\156\6\192|\2320\2531CR\190i\137\192JG\184\10\236\23\195\255\208\19\150M\131\250\146\194\2v\211\231Fb\182\11\177}\135\0\233o\209\28\16b0\149\223O\196\171+\137\166\149\252\251^\17w\249\220\131i\9\241O\139sVV\132\176]\156\148\218l\30@$\2\147W%\191\233\11Z,\201\227sd\28bf)\209\92\150\27\7\1375)\17\19\20#\34^#%\145\242^\220R\6*7\224\11\140y_\136\168\0212V\197\248\203h`\20\8\249\2439B\1496!\138\17\25\166{\160g\221\31\175\209\213\227\154\201\142\228\179\143y\159\21^d\153\239\1)S\222\177\164\183S\207\211\229\129\190};\132.g\16\22\172\185\1784\20\138\20\221\152q\24\1814`\185S\136}0\137\24\160Y fL\196\144\13\14\146p\138>\247\200F\187#\16\186\218\4\239#\12Y%\225\143R\14^\146\253\209\3\2063\227\140\148\0207\136\152\0171D\179AD\143\188\26j\146T\0\235G\0025\183\160[e\173\205r^\234\1f\191\146\239\214\160\2216HfX5\156\21\220\206\183\27\141X\240\12S\142{\194\178Q@$\165\29bY\179\193\148\147(R\182\179 \209\128\1.\200\144\151\8\195H@\249\1\225eRy\205c\192\135\24~\135\226\164\164\199\203s&\18\149\239\249:\225\210\8v\232\182\180\240'\192\175\129\11L9@\198\249\198\168\162\166\182\223\239\30\171\235\217\245\151\226^p\195\223\211\163'\23\185m\8\201\171Ly\174\242\250\197\253\170\149\255\219\30d\182\137Bm+\196\146\9\0\129it5R\13i(\194\220\136\92\230\15,\10\186\30e\1577\1899\2\254\251\203\3\10-{\148\132\174R\172\2\0082\153\254;k\180\1626O \14\213\214#\143\245.C\223\177\3\2\15413\206\18\179\159\30{\165\26\243\229\0\235]\174\239\144\242\21\249\14\135V)xF\202ER\217\192\154#\1409F.FY\26aYb,F\156M\2\2346\127XI{\186d\15\131\173\13\218\159\16\213wn\202\17\253\20@\17\243\168\236\203\216\138\132\207\1?g\194\209J\228\230\206c\24[\242\242\220\147\151'\214\22531\25\199I\152H\4\252}R\238\147\148\226\188\132\229\15Y\169\192\14\241\252\167Q\188\130\225\8\138\29\146\150\24\139<<\34\247w{es\31\188\253\217\29\19\235\253\154\2\0.\242\159\173\188!\241\0@[a\218\172\170G\186\242^c\5\179\177\167\167\30\136\231\25\160\249%\3\142\11[\26[o:\19\5\213\27\34U\245\243\2545\139\245\159\4\6u\232O\1686\243\129\192\245\212Z\230\2i\25\199YD\0061SN\178\200I`\137\152mr-\92\213\156\171\163\15\191?c\133\181\198\26GV\2Ax\204\152j\140\143r#\128\200\242FE4Vl\220\1\177<\142\24W\181n\205\132\140\139(\142\144\240\18\3\190Bq\22\226\173\129M\181+p\237R\171G\226A\34VX\2247\140\249{\34V\171(\160t\14\154^%\2142\1\173\187\171\0270^\3Y\236\17z\3K\193\231WO\220i\209\145\213\212S(?\31\176\206|,\141\127\5xJ\140\127Df\13d\169\2311L\172\1+\186\5\0\138\215\217\224\16\203\252?\145v\239\144\155\191\142Y\19\171\150\132G\219\133\226\140\16\236~\185}U\170\16\199d\174\196\222\22\142kC\192\236C!\236\207Y\146t\141\193(s\218\252\147\150\1\31\166\193\238\250\147r\92\182\209\245:\254\20\159\154\201\182\155!\180t\184M\28)\175;\1g#\192\172\231s\152\245\2035\146\188-\207,\194\241\132\157\236\229oHy\1565~\194Y\158\148M\210v\141\244%\140B\143\2\165\174\208\20Z\211r\16I\28\152\183\2086S\177>1I\17\211c/}\30\150\244\224\182\128\244U\205\233z,{\31\254;c\25\184Z~\175M\165\161\175\157\152y\189\240:\208A\218\19\145\206\130W\206+\213{\165\188|\145\132\237$\236\150:\252.\241\182\145x\228\219\229s\217\198\2553y\207#+\5\181e\210\1816\130\198<\6\255z\151\3knf\200\29\244\171\182\244\189\194\29e\192~F\188@\206\136>7\147\242\144\148 w{\21\129\153\245\29\24\224\215h\222 bYR\136\219\5\200V%\157/R\137\140\243\149X\173\169\2104e/\0\129pAo\210\225\151{\13\15\254\128\143\1907\206\203\30\219\29[=\236\153\200ym\129\207\134\163\234+\181\208\237\198\127\229\218E\221\195<\18'\31\31p\7}n`\196\187r`\232\204\170\205\135\187\232>\222\153\8\180\206\160\11\15\131\8\157G\208\214\244\210\252~\234n\183^\245w\9;\24p\155L1z\204#s?\20\163\185\222\227\15J\131z\147\156\167\170\238\195\26\212\215\173\239v\28 \2152\7@\235\21{\181\252\5\167\140W\202x\135\220\133\226n1\250\189\242\222\250\155\148\1837(&0\29\144\189\183\234\1\128/\143\206\26\228ks\244\187\223A[\190\239E\18\201\2353\206\203\188\137HDqC\22\184\159>\223\149\210\2509\224\0\154\139D<.\145D\4\188F\206/\171\200=\18\34Q\11w\166\171\1611\225\241o\18=&\2048\239m\182&\195l\156'\200\130\204\182\189\225\234\1763\1816WZ\157\202\235N\231\201-\169\163\173\244\155x\140\241\172u*\202\229_u\224\223\156\165o$D\141\24q\136\17\135\172k\163\157\28\246\210\162\147\146M\159g\248\243\14\2\169[L\155\188BNT]\203\226zGL\156\158w\151=O\133'8C\194;,rHt\236\229,\132S\24\158C\177]@\224AI\3\202\247|;17\3\31\200\166\141\132\3\232\0195\0`\226\137\168BCO\34\139\208\27z\34\158\5\18\1823\224qa\243\151Z\234\234\190l\184T\237\253\92\134\191\212\158?\11rP\205\238R\127^\164\157\10\232\202!\198\192\136\220\153\8\0205\14\176\201Ye\1989R\222$agUU\130\136\1\167\25pS5\15\163x?\153|\223\231\28\30%,\31n\164\164\137\180\1642'\5\208\129!\147y \172u\2033\197\230J\209L\26ME\205a\10\153\1951\212)\193\180E\130\250i4\148\212 `\207})\211\29\19\24\135fGL\225\178\223\165p\19\225\227>\230\29\1\230\130\135q\14\24\205\201\4\12f\168\202\235\166r&\130{\210\146\182\134bd\24V\248#\139\92$\230_K.\187]^\239\2\138\21y\173\239[\4\226\16\248\0301\31\18\147\145r\138\156C\210\200\213\1834\19\19\175\3\206\221\180\245\231\139\27\237\227\165\241\167\236\162\199\19\34YW\1U]\168\165{&b\167\223\176\193+V\234\185:w\24k3=A\246CT\29 S\220fr\8m\226\13\136\13q:\238T\162B2\127\178\250\188\138\30SN2\224\132\0\192\16MF.}\28\181\20\219\30&2\9\140}s\162\210\164R\16\133s:\2SJC\141 \165\215)?H&\31\188\216d\5 \184\167\245\216\155\2118\3\21f\141)\182\159\190\2417g\236+\135ts9\147f'\156n\209\31|\178\247qi\196\166;2LU\30\34\183\128\192\6\234^\5\8%AX\228\2199\17}\198\188\207\34\239\11\0\236D\177@\2069\217\164'(\198\177]gy\237R\132R\154\240C\196\188L\198[d\156G\209\179\192\1919\162\172\1426k\1469\174x\139\34\228\239q\3\9?\0\190\18\16\241\148\179\25\207H\173|E\12\127\6\1723\229$S>\178\218\162k\209Y3\239\1596*O\238U\183K\186\133\29\216b\165\208\153\17~\179\142}\214\132\146\230\180\136)\17\253j\226U\145\138\221H\159}\172\241\2\154\181j\255\213\234\203i`\220[cZQ\130f\220\10\0\254p\135\230 \8\227mQe\133\157q\5\4nh\20\5G\0347\231\8f\129\144\255\211\158I\231J^\237\168%\12\0\243\196G\159\197r\251\244\149u\200\169B[\27t&\27.\1930u:#\235\2300{\164\219~\145\143o\7nCs\18\208(\166D\28\1444!\10L\11R\194t\223D\194\195$\28\2\1422\227C\233|\27\0199\13/6\0\16\232\153\24\146\178\155\132\127,%1\27\160\199\20\131Z\142\160\185 \205dcO2^{\202\130\147X\23\195w\21\167\181\231\159\181Dw\165\214\222.\233\214@`\2\227\196m;\8\9\210\180\213\149[~\23\154)+\252_\150\185S\244\1\127\1976\150\152r\128\17\239\138\22%\179\148\152\2540\145F\4\224N\5n\247:f\147\137/!\133\157\141h\246}\180\197T\195\92\129\206\177\203\217jJ@3q5\31\174\225\31p1\159\232\180\9\195z\34sQf\27p;\139\252[\169Y\31'\231\191\145\177\34Q\195\0021_\23\128\24n\210\23Rv\190\157\145\158\248\247\152\241\158\200\204so\34\174?F\174',\255_J-\221\159\158\244,3\14{\1314\166\222\144\212\169\1979\141\189\14\211\241\199\228\1606\235Jl;aH\5\143\145wgr\216\202\208!K<\2046\254\149t*\34\215\238i.\242[&\156\176*+c\135Sq\1\192\20\0`\159\11\176\245\243\206\204\199\26\196\208<@\211/e\153\134\172\245\2344\166y'#]+\167\240\170-\156\204\20[\146\218\19070cH\204\18\187\248\167\20s\18\166\192\223\178\193\129J\178\92\200\165o\1444\161$}\151\197K\223Hx\138Q\249\179\227\192+d\28&g\197\10\255U\163,\155\240\184\212\241mP9%\10\190\163V\24\28\154w\232\207\222\155\4&\240\180\25\142\222\18\208\182\157\181\225\14\233TA\231\233\146\137=\171\178\214\147Cn\239c;\143K\218s\159\188\175\223\177\194\147\172s@\142\195\155\6\134\139:\2065\217\228\195\92\202Fn\10k\92V\154\214Z\246\213\239EMKw\215\1814\25\183M\1\169-\142 \177\132OM\130j\192n\17\9\21\147\1475\235d\172VlwNL\1989\207`S\18^&\230n\169\22\220\2108X\163\248\247\173\192\173$|@\194A\224(9\23$\156\142\173R\243\3^\23\169\18\133\221\207\153\240\158\165\224+\181$\161y\13S\143-\159\182\12\225\212\31\163\156k\156\170\131\217\180\146\227\218DM&\230\2\0y%IW\214a/k\188\204\6o\209\227:\22x\128!?\0\190\1972\9S>b\202\233*\210\153#\158K\174\224\230\181\15/\152w\176\232gz:\234\167L\206]\157`V\147\183n\138\167eD\169!\22\18w\130b;K|[\140o\13x\154u\14\160YG{i\133\223\153\167\217@\241\17\9o\146p\15\197@\211\155\132K\2409\131\155\229\182F\204q\224}!\241\22D\156t\143\167\224\155\0\2070\230\136\211B\222>#r\230\9\2202\207P|\14J_B9\151@%G\205=5\216u\150\245\235\234\234\128\215\92x\146\172Rp\22\196\236\7\236\224\223\3\15\178\192\189\242\157L<.%\243\9\252\228S'\163>Gg\171\127\142V\25\18*\235\219P\14![n\160\194\11\223$\198\247[.\240\191\172R2\1\221\190\127,z\143\156\17S>\34\230%\18v\17s\163\168\13\247\137x\199V\28n\163\152Uq\159\213B;\244\216\254B\0257\2305\233\34]m\180\144\187\222?k\17\201l~\18\207\229\183\1\229\28[\2316\168\217\4n\1\0\17Z*8yu>\129f\194:\1753\228)\250<B\206\134\252\157\221\140\22\156\230\148t^\180[\141\20Ly=\9\182\24\172\216\92g\229\247\215*\246\222U\143\154\198i8\205\206\189^5+2\226\4\138\215I\217I\204=B\234\221\18\224\10\182{\134_\182\236\254\145\9\127\144\14\2105\175\131t\221j\224\153\5\134\182\134\15\218\18422\243\173\242k*pl\187\177\34\129\18\0\234\210\226\140\25g\248\0251\191\146\179 \214\2]\187\141N\217\164\219\247\221\10\182\142\218GU\155\170:c$\156>ID\6\236%f d\157\9\213\153\189\218\182{\248\134\219\1577\145.\193\211\164\28$\225A\10\141\251u\1\194\181,\243\189\134\225Ei!_\151.\210\144\247\159x\10\190\182\25\4\250*\225\160l\193\153\171A\169K\184\185\215\30\174\152p\212\27D\155\7\6\211:\159\171\3\128n\133\182\159\169\136A\2290\223\6\195\1481\199X`\5\184\147>\1830\225\148\151C\135;E\181\151\10\184=\252u_B\217\166\156\178\159\132\187$\5\184\149\162\15aDq\24\204\139\140y\167:\232\164 \34\215\188\241q\27^\222\31\238%i\150\182\175\150\168\212\6\227\178[4r:u]A\17\155\28\206\219\248l\29\0tkk\34(\251\12\187\17\239\176\192\27\192\183X\224Q\2149\192\140\243\158\20\213\29\150A\227t\229\1583\172C5:H\251\34\135=N\204\11\244\216K\196\0189\23\153r\146\156u!\194\198\149\92\2155\252QC\193\231\14$\189\172\199l\127*jT*\142\198U\163\154\214\22qw\192J\224\243u\0\208-\230\10\192\220T\192H\12p\146\25\191\151\214\213\135\233\243\172\140\10\211\129\163\201\253C2c'\26\176\129@y\3<J-B\206*SN9\158\186d\193k\1\143}\214\2258x\168\201\181{\210\177\159\18\216\18oZT\169l%\165\233\0\160[\155\17S\182\7\209\178\173&\172\242\10\187x\29x\132%\190\202\6\239\144s1 \239\246GUG\222\248\184\16\16\244\172\206\196\196\235 5\214@\206\169s\30\132;\34~\218\0\161+\223E\250i\165\4MA\145\9\170R7Mk:\0\232\214<&\192T!\167\1553k2.P\168\238\134(\238#aY\0\192\21\190\184G\194\249\186\131\216\155#Y\206@L\189\211\169\18\167\187\209\1410\166^\3\2044x,\221\181\231\245\217\210q\243M]\129\2508\169M\7\0\221\218J\19\148v\188\186\34\161\199^\153\11\160\129\147h\233YW\213M9\207bOj.#\1##\207\0106{\138\177\132C\205a\1686\168\228\206\168:\247<\136\172\245l\198\207o\148\230\158\208\2531V\7\0\221\154_\9p\195\127]IT\23\185\159\162\25\232\4\235\188@\206\1700\213\202\170\2097\163\129\250\249r\139\192\138\229\156\197\204S\17\198\206x\182\230\168:\0298\27/k\156\199\248\197\208\154\92\210g\236\0\160[\155\135\155\1989\240S\139 h\157\1485@W\185z\217\254Z\203\129#kN\4\158F\2228\210\215\162e6\175\180\2408\1953T\176\133\1889\168F_\193Y\145\159\203\213\1@\1836kz2\206\20\168b\136\235\152\21\158g\192\211\192\15\25\242\215\164\236!c\133\9\199\165,8i\155E\2390\213\166:#\177L\19\202iK\185#\139\13\143\1713-5}\221\25~\7\0\221\186<\137@y6B\25n'\0242&\156\224,?e7{\128\239\144\240\0\9S\6\188O\159\255\2059\158f\194\7\150\174]\205\237\1724\22\201W\252~n\213\185\219\26\200LcrUg\248\29\0t\2352W\1j/[\146n\17\154)#\14q\129\191e\7g(\154x\34\224F\6\252sv\146q\154\159\160\25m1G\181\219\148\195\167K\187\7\162p\149\170\247:\0\232\214\231\138T\210\2\3\229x\171\153\180\9\23p\176\202\203\1408R\157\132\179\200\151X\228\27\141\30\130\173\19Vm\236v\232\175:\163\239\0\160[\92I\225IA\206i\25$ZPr0\171f&\231\228h6\170\240}\204qVyI\154rV\2b\162\143k\188\157\145w\0\208\173\207\152\0124\150\4uV\25e\209\154\154XC/\13\154)\27\92pD8f\206\129\159\221\234\0\160[\215\4\23\224\30bj\139\132\202\201\1834t\3y`\148|\231\213;\0\232\2145\169\5P\214\220:\127j\13\222)JM\239\223\133\244W\225\250\255\185\191.#\10\177V\203\0\0\0\0IEND\174B`\130",["TracerStars"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\20eIDATx\218\229\157?h$\217s\199?'\247\15^\195\29t\7\7\234\224\224&\176a60\204\4?\208\4\134\155\131_0\27\24\164L\250\225\224\228\232f\179\213E\167\5\195\201\217*1+G7\27y7\242*0\156\194Y\248\129\165\192\160\2014\129\15\250\224\12-\184\31\244\128\23\250\5:\206A\191~\253\250\127\207\168%\27\220\130\187\213\168\167\171^\189z\245\234U}\171\250\163\223X\235\0185\127\147\13\223\19\2449\161\7D,X\226\179dauD^\182\250\190\207!=\198\140\16\8\2\2\216\218\136\188\147!-[\146\143\175[\2069A\16\176d\181\30\3\9\27\14\19D\237dTII\34\137\144\220\178\226\167\152mk\237\199\244\216e\132d\190\214\184\243S\181 \136\255\177\181\1\3.\14\30\238\134\228c9\92\224\199\204|\244\219\186: \16L8\215\163\145k\170\174\2000\179\1\0031\11\171\214\218\223\176r\1826\152?\169\201\183g\218\169z\218\214F*\148ju[6\14\171\22\174\181\161\22\175s\245\1532\198\225\180Lr\22\15\127-\153!8S\228sC\248\232\183\135%.\244\226\245\203e\248X\12TN\225\214\3\139_6i\208CK \149D\133\250v\205\128Xw\189t\203\128X\127\217v\201\128\200\177\208j\175\176:'/r\18\16\245,l\209\181\4\134\188\196E\232\31\140\127\167\159u.\129t\171\1428`\201\5 \137J\244_\170\187e\247S \16\216\0\156\16\224+\241G%\147 \31j/\176\181xg\28rK\164\152\176\213\167QQ7\172\206u\1926XX\169i\144\1349\242p\185\222|;nZ\1\130\129\254t\198T\237\252R\141y\194\14Oxjj\134\213!y\27aLB\172\11\167H\34<\198\12\148lfz_\236\136\129\252B3\21\206e\138\164g|\0181\203\174\12\1713\242\241\248\157\156!\242r\247\159vi\9Ef\2499\184\5\242\249+\224*\191\12\183:Z\253\14\2\7\7\151\131\154\187O\138\150\192\234D\248\14\2\23\193\148'5\223\184a\165\237c\135\150\208F \24\241\188\241\176\246Z\155\34\217\149\14\196\27\203\148}m~\170\175\235\135\217\13\247\184\225\16\155\2000\179\229\2150c';c\224\29cf\4\216-d\240U\153\223\240\23\255\176)i\139;\0~e\193\5\127\194\2263~W\251\141O\249/~\230\3\191\34\129\187\248\251\245.\153\168q\181\179&\200\193E\224\241U\237:\128=BV\132\172\146\243a\145\1Q\195\136\2049\21Y\22l\28<\28\142k\151\226\179,\3V\133u\171fI*[.\13\191&\249\183 \172\29\127\196\19\246\152U\155\226\188c\153%\237\2AA\14\201o!.! \136\12\133\140x\205\231<a\27\27\176\129)\239L6\173\138]=\190\217d\192\225\7\158\170\175\202R\1757\4lV\134\7\4g\220r\1959\18\2323\224\9=\2220\1703D\130C<f\134$l\160\207K\34\227|/J\228 \144\132\8\150\154\192\15,u8\34\34P\174\234\0/}\146Ub\219.\184\230+\2069\215,\236\178\167Fk\151\0305R}\16\132\138\156\141\207[\164\250==\164D\138\141ZS\252\3O9\224\128kf\216\2363$\194f\169&GV0\145(\167\15\216\132\28)\2422\227\140\230\190k\149n.oyJ\132\205P\145\142\167\193\199V\218/\11\254\190)\131\216\229\250{B$+\162\18\134e\245n(\212\13\129\246eR\151\218\199!B\16\233E'K\205\148\15\28\227\171\173W\150JL\255\158\154b\1X\8>\225c\92~15\21\128?\3\255\201GH~U\159\220isl\154f\248\4\135\127\226\142\255\230\3\31\184C\26w\129L\140p\2172L\181\254\182`BBzxHC\15\1688\134\222\240\204P:Y\127B\182J\2076\34C:\157\201)\151\156k+X\165\138r\157\3z\186\23\8e\207\183qq\180\185\140\183\14\244\1292^\136\207\184\209\235[v\19\160\16\160<;\135\19\188\140/\15!\146\0pq\148A~\198e\133z\137\245\194\154V\206\139\31\179\131\7\0048\134Au\149\161\237\1\1\215\252\212],\213\202\249\237\30#|z\165\14\230-\167z+\141Z\7\235Y/D\227\179D0g\9Hz:\200\28\242\30\159\149\182l\178\11\226y\6$\240\1429}\2\229\235\135\244\24+\187~\173\200\175\148q\233\132|\234\148\154Kg\137$b\197\138\21oHr<\177\240\179\228ew\12\164\145\252x\221\175\8\9Yq\203\12\27\1840\230\190C\242Y;\128\142j\217\25\247\228\29\130/\21s\171f\219v\31\9$\15\222Q#]!Y1S\234\23vO\190\220\31\144\28\178P\246/\2\206Xdv\181\14\201\23\167\0v\153\208\231\150\11.\12\231Q\150\187\19]N\129\212\230\230\22\8\9\8u\130)I8vN>{0I\213\238{\190Q\190\92\2548\194c0\0#.\31\131x\25\3e)\135\7#^<\27\138\1422\133\0273Pv\14\228q\25x\244\203\218 \23$\31\198\14\180\15S\136\199\157\130\242\181!\31S\2\9\249q\247\227_'J&\216\167\223\25344M\129\2081\131]\28$s^\19t\185+\180\149\192%o\128\171\204\14\249(\20309\132-\241\233)\16\130\252\223Z\5\158\2\31u\186\14\218XB\145\137\28tl\140\218\153b\241p[T\219\189@t\138\171\185\199f$\186f\195\234\8)!6e\162\206!\145\181 \5\129\171\253F\185\1854\182*\192j\230\255\171\130\185\207\141;)\1375\173\201\128\153\1\165\244\209\34s\215\152\29\0142\204\154\224\4\177.\3\233\131\29\14q2\172\20SU\30\1758\1\14yE\207\184c\178\2546\181E1\253>fX2\0263C\34y\193\30\146#\190!\208\159{L3:\0346\153\2\27\135>\251\184*\31(\10\250a\243\157\146\208\92\5e\227\191\29\240=\30\2398\204iQ\3#Vf\1406\130\17\146\190\145\164\17zCJ\166\196e\206S\224B}\30\135\162\223\176\228[\142\240u,\185\0203R'\1\155mv\217'\2\158+\231CT\1284~`\27W\161el\197\21853\130\18\204\140\168SKK\147?\224+<\164:\146\14\25#\153s\198\178t\129E\10\162\225\234c\188\0\230*\208[\134\25i\176\132\1467\0923d\135>\18\129\207%W\220\148\196A\211x\178\201\1300,\162\25W\221\225\194Hi\201:S,\241Yq\201.{\248\28W\198\193\204\12\233\140)+\21O6I\219@D\159\9C\22\202\133\171\149\128\25|\190\224\0_\135\171\164\129\128)\155\2013\142T\158$\155\206\220e\132`E\200+\1748Kp\212\205q\194\8I\200\185\145j\200\143>\207\194Kf\6,\199eW\195UB\2`\201e]b\219*Q\147\0115\247&\0\135\154d\228\161\10eO4\233\132\153#\198\156\214\0075\173\146\252\223\235\92$P\20\2yy\169L3\201J\12\196\196\219\204Zh\144@\194BP\178pD\14'U\167\154h\196L\154\180\171<IX\165\153\175*\168\138Xc\171\157\171\176nT\239\31X\148'\230\139`\21[\165\232\219\194\250\223\232\8[m|\205\170\240\239DA\2441N\200A\24'\196\186\241K5\254\134\232\162\213\2\168\147\162\3\28\246\212\25\153Fh\1359\250\181\157Rs\252\182\206%\29\180$\30\143_\26\250/7\241\138Ef\230\167\173\137\1636\165\150.j\253\20\196\163\127\190\22q2{\194\198\168\218X\249\1829a\190\1\249i\206\155\20\2351 \244c\230\27\141=N\255\165vC\172\1274\19\218\205\156\176\219\0\204\169\186\142\240\9X\17\177\170[\136U\12\196L\184\234\191_0\166\223\2+\149\189\14T\162+\172[\142\245\12\164b\140aJ\187\185\253\174\254\186\225\133\1[\170\144A9\148+E\6H\238\248\149;5\134\5\127\226\10\193g\173\24\248\148\15\252\168\190O\0225\208\196@\202B\194F\204\196GH\238\248\137\143[\1780d\206\159\213\232\179p\135\22Q\178\180.l\133T9\179\248\191Q\198S\174\191^6\221P\135\166\187S\92\223\233\217\251\149;\165\3\227\18\235\255\158;\238\16\25L\157M\159\127\227N\13\232n\1470\0299\232NX\138\24\187\230\138\200p\227{\244\241\232\2250\2269'\155\237\134yk\158\194w\242\21S!o\213bK\238\190\229J\185\181\14\195\2056\163*\20\161$\1941`>\0\199\10\158\23\21\16$\18\159e7\12$\15\141\193LK\131\129\153RSY\136#F\25\127P\222\159\1\169`L\210\0\168_k\239/\158\160\149A\186ETuk\163\202\169\8_\17\00995\200K\14\2161Fnz\196\242\254\12H\163Zp\161\183\156\20\160)\129\129\242\24e\166\34Qv\27'\140\16\132D\216\204\212)R\2\219\12\25\2240\198\230\134\247\2504\216q\157Qb\11l\224\1343}\162\132\30;\244\1\193\14\14?\181Mk\172\31\170Mv\202W\156rk,<\161\236\225\130\147\140\6t\30\170M\188\188\23\25!'Fj\2015\235T\163n\1449\21\149>\158\0F\248\134\240\229C1PL`\148\199\153\229\195\228\142E\195\223\214\202\170l.\129\142\10\132\173NJ\27\239\17\174\1836\170\171\169\203\34\201\135\206\152$v`\196\165\242\142\162\251$n\1826\172\169\178\217\199S\0019\215(p\188W\184\190=#6\130'\140pp\216U\229\13\238f,lmX\212\181\131`\7\151\9\30}\4\251\153\24\146x\136\180]:\247\3\6\244\212\140\187\186\174\224\5\129\198\146\175\161\13\235*\161\171`\1751\144\223&Bp\131M\159\207\9\141\144\175h\203\194\186:\16\242\146?\178\199\28\151\21\199\156bsN\132Ti\30\251\2252\167B\163\143\227\185~\199\27\22\12\152\232\172\138d\201\130k\22\235L\130\181\2306\156\1386\192\199\163\15\184\202\18\184\244\17\132\218]\235\128\129\34\130\92\26\129\168\5p\141\2056S\4>\255\172\212\176\147)\16\141^\145k\248G{\236s\196\34\147c\184\199\20\136\6\140xzF\140T\6a\206d3\242u\133Nu\205\27dF+\34B.5\254\146\251lF\217\252`\28\132\255\130\139\2\217\162T\222\230R\28\247P\194\212\220\130\224[l\174re\154e\136\129\203M\225-V\165\181\143\215\251Snp\140\227x\186\16eEo\9\185\30\18o\171D\2\7l\171\224\252+\224\137*\231\181+\155\28U\19\16\205H<\171\228\11\30s\149?s\141F6\171\218\186\146\244\251\178\212{.+\143+\196\136,\245\179\228c\254\154\223\2331\255-\127\131\205\29+>\232\184Q\181\237H\158bN\171\197\239\249\5K\21\3e\190\191UQiu\157\139\253\30\242\170!n,\10\129\222\244\199\229\235\170\168q\213nx\150\251}\198\151z96\21\2\231\127l\246\23316\10\133E\2212\140T\31\9t.0\224\136\192(Y\147\13\29\8\178\201\188]\246q\9y\201\130Y&\149Q\1545K\190>\214)h\155\165\138\2456[:\193\136}^d\166c\206%#\246\217\211O\1695D\177\29\155\0027\156\179R\145\2066U%\177x\151\2361\212\1651\182\250\203\130>\135,\184(\218\13\171d\252\17>#e\138\15x\3\141\133=\194P\224\144\30sN2\225\220\9\19\220\130^UJ\0\206\148)\150\132\140\153\182,\236\137e\224\227\18q\2045o\1\24\176\139\173\140\181(\230\145\173\202PT\10D8jQ_\144(\159\139\207\16\27\24\226q\201Dk\210y\19\130\162,{,s5t\178\214\2\216J\11R\235\177g\232\130\223n7\148Fh\186=\152\217\92\245AE\246D\180\221\142\171\224y\178\193\2\218\186\17F\217u\129\192fU|\178\213\1@1\29\189\131`Zz\207J'\130e\183\253\7\178\227\2478\203U*&\215s\195\219\200\236\28[\0296\3\218\173I\208\184\156\20\240\138\0291\144l/\1758\172E\139\184\188*\211\145n$0\228\223\25V I\210M\206\229_\186/\241\16\170k\165\135G\159\30=z\170\212\191\138\141\167FA|g\12d\129\14\2\215\232\185\146=+\10\2\158\153\12X\1576\128\139\215\184\163\170W\19\215&\208\185\199l!|': \141\20g\92*\25\215e^\168\232Y\128\207\138[B\163Z5\179\177wQ\230#\10\25w\23\193;\34lNX\232\236y\148I\222t8\5\249^\20\182\154k\143\27\5g1\183s\217U7\158:&@p\201\30\255\136\212\24MY\30K\1816/\218\174\169\191\143\3\24#\22\218\157\171\220Q\173\154v\166\242\30,H\222\27\221\23j\182s\179\248]l\146p\168\133\191\203\230g\165\12\1966\189\175\18q\155\179P\150Qi\204\156\166\129\137=\198m\1927\13M\129\201\168]+8_\210}e@\196U\166\187\204}\154\2\175\25)\181\233\2270*\244W\227\225\11\30\5\219\140\217\165\167F\190d\206\251nK\186\154$\224\2093\16\1\30O*\92\171\7\147@l\197\7\156\16p\148)\242\127$\9\160\186\12\132,Y5v\216\162\251b\183$\7~\197u\14~\240(\12\164\231\161\185jf-\31w\21ti\138\239U\254\207c\151=\151\213\158?\34\241\255\19\149\215[\252\127g\192\218\8/ \31K\7DEo\186\14\25\177Z\22\187\138F?\184\189\175$\219I\192\236S\215\163\175\130\172\178\196P\201\251\180\15\183Zt\159\181\0250R\29Fm`\27\143K\131x\179\28DA\2-{\213\10]\0\215Wi\11\9\140\233\25'\222f\22R3\239\228\218\10\214\214\23\152\192\230\30\174J\208\10$}\1885:S\155S9\225\150\203,\211M\203\208a\194\24\135\136\239\184\226\2\176\233!\232\25\5\92\249\172r\213:\18\12\9\204^\197M\208\238\9\135\12\128@\137\205\5|\253*\132[\174y\143\1599\253\148\227\170\226\167\245\24\177\143d\166\170\207\148\211^\142+\142\179;?\243\158\5\1\159\2421 \249\15\150|\198'|\224\14\139\143\177\248\133[F\252\172\228x\167\243EV\225i\127\224\136?\0\130/\249Kn\249\185\190K\1670\252D\129\224%.\199*{\232\240-p\198O@\196\144\175\248cY\224\1614\27;SM\3I\219\8X\173\142\24\190\17\3\142\240qUg2\155osg(\179\230N\22\20\245\154\219\188\191e\213\180=\144\153\170\1694\128\189\160\167\136\244q\9\25\196/\133\201\21\197MX\26\145\243XI/\138\13\20\170\176\229\150\158\209O\152\18\224\243#R\161\204\3n\145X\8\142\249\132[$?*\12z\2\225\23\252\158\191\227\175\248\192/:Gx\199\29\183\1724\206\188\149!\146x<g\4\156\25\174\250\10\137\139`\132\135O\196\1289\159\179P\209A\9x\236\224a\179\163\26\168\215\236\167m\246\130C\163\181i\218\24\214\225XU\155\198\15\156q\165\1951\0\135,\181\209a\211\206\237\241\204\2052\240v['\246z\170'gR\153\1565G\239\218\229\27\170\151!\21u\245q\237\2136\175\176\129PW_\187\4\156\171\26\1875 ~V\163\19\146\175\157\138\19\19\187J\18.\1\30+\34N\212Z\160\6y\211\26\194Q\197@\218\24\248\169q\146v\17\92(\220\189\189\174\215dU\2XD\161\1483\198Q\197uwd\154'\218\10\212c\150<\203\166\247wT\161h\132\22uQ\3\18\9\20\19\249;\188\203D\150L\168\139\168\147\132U[[j\23\180\194\193V\189\167\201\161\14l\133\184X\149\140\187\166\2\223*\169\148\27gjH\150\4\153\12b\175\162\246lb\192}\132>\240\139\138\238\1985\237\1]\254u\163\242\182\1443\163\174\204,\238\168-\244\200\30N\147\13\248\7\188\210Rf\26\234\14$>\11\174\141\240FdD\203KY(2\16\167]\222m\244\214.\147\25\31\159\133F\152UF\157\170\24p\249\254\158,`4\31]r\205\1387eUw[\165o_\147H\158u\214{\201c\204\145\241n\139\218\8\1370\210.\219\217\6\223\247\146\1933\150\229\136\219\173\138\211[\220\16\243\176\19\242s\14\240\171B\127[\165\29\203#\149j\185?\11!\211\250\14\4[9/x\168\165\144d\250\166\247 \127\2053\245>\151\202\200\227V\206\6|m4\240\144\170e\234\241\134\228_\234\14\4\178:\246\154\15\215?\193V\239\34\136\180\1\0096PF\159)\11\3\234\221\170\23\141`\130\224\11\163\217I\178$\151\10\220\22\208\246\181\10'\170\221\172D\22\222eR\218\139\166\207\136\9\219\4L\153\176\228J\145\140\171\11#\21\188\0153m\148\171\212\238Te\139\19\232\211\215|c\248\6\162,o(\2321\160\167f\234\0096\18\159P5xI\220\142X\34v\131\9>\2055L\143wO\187\202'\176\148\198_p\137\203w\0129gVP\154\137\6\162\172\26\12\180\204m>0A\176\203y\155.\28\146s\134\156\2335\144\194-FD\220*\160\159\175\26gS\1\212H\153\1520\166GD\192!\135\220p^\134\166\1782\226[h\139%\0137l\164Z\135\0115\199!>n%N\34\34){Y \2333@\16\176\224\166\188Z\217\202\248\174\129q\8IW\199\231\185#\136[[I\224r\171\164\224\227s\193>S^\1764\242\231\162\2482\29\243\237\1552\211\218&.\234\136\211X.\18\193\19<\220\26U\244\12YDD\92\17h\242\13\134H\150\182\191\241t\253\128\163W\3\192M\133u\235\231\154!\221\168\10\228\138\0\142U\226F\155\167 \216\205x\199\241\2317\188\6\4\211\18#\179]\136\136\158\150$qE1B\34+\142d\163\1564n8\213\19tR\210\151\196+\156\138\130\146>/Z\23\172\202\166\144Y\129&\142\197\177r\171\34%\161\25\151\185\205\202\173\133z\155\1\156V1\162]\13\239\189\225\212h\28\158\128\189]\22\28rR2\238\34\6W\24\241B\193E\204FS|`\160\230\2524\211\181<\210\147\34q\144\28qhLE?\247\34^\153\11W\218\236\168f)\178\170\25N\226\23M\20q\223xY0\153\245\156(\211\153\154\138Hg\222e\169n\197\7\191!As\1686\174\163\158\170(y\241\132\131\1\219\1458\92\177\199+<`Pa\249\147s\167\1996!n\252,\171\182?\233Q\14WZ\246\130\8\243,x\192s\158\226V\194\192m\6\12\24\3\146\9\151,\170t@\150\190\149\144\146\213l\194\151\4\146\23,\152V\196M\199\2363T\205\194@\224\177b\209Tg$j\163=e!\13\232\169\150\7\178\244\229K\3\246\233\177\228*~\233r]\210\170]\199\202\170\204\179\204)\160\25{\248\158\165j\146R\187\12\229\198\149\183\178aJ\151\169\195fu\250n\211v\1771\201U\23\168\218t\254wK\222\2Q\22+K-\201\92'\189:x\189\224\132)\30\231m\27\30\228_Z}\223\220\177\203\16\161jP\219\231R\5\227d\247\176\238}\240>f\202\172U\153\155\169-\3\150q\218k\235\158\170'\161\21y\1451\198\14\14\159\223G\2\162\162\216\171\205\0048\140\25\19\226\209g\129\252\31^\243\172\209\233w\170\0\0\0\0\0IEND\174B`\130",["TracerEqualizer"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\12+IDATx\218\221]+t\29G\18\189\1533\160\134\205\176\8\6\2382/\147\224\194,\20[\179U\152\196\34&\193@\135Ylm\20\195\133\161\9\147Q\142\217\10>\168e\239\177)\246\22\204tO\255?3\221\227s\210\231\196\142\245lM\171\187\171\186\170\238\1895\223\156\225\24\4\128@ t\243\255\171\159u\242\211\233\19\6\192\243\175#X\249\187\203\215\196\231\214h\225\30\226\241\189|\1609\189\229k4\255\202\243\164\212\199\143\0N8\202?'O\0\0:\220\226\22\219\1993\238p\4\207\1474F\227\217\128i\13J<~\196\21.\1415\140L@\140\30\165\198`mc\210\4N\24\11<\188\3pXw\6\128;\188\219<\1\194G\188\24\214\161\140o\206~\27\24\208c@o\156\237\156\193`\156p\4\227\136\147\219\16\219\132o\2\255\17J\248\151\144^\194\185\9M\210\34\210\202\197O\24\177\21\2487.6\159\130\27|vy\128\148\21\248\17\23\5,\225\209\240\153\25\142h\152\205h\219\232S\183\128\172]?\20qC\7\249\221Y>\131\237\9\232\215\203t\5}\194w\184\244\237^\226x\197\253\252\221T\251\144gB\248\1\146?7\205\203>m\1\201\139w\173\31`0\198\217\11\140\202W\231UPW\160Wn\255i\26[\30n\31;F/#\132\147X\129\214{\251\211&\31`F\10\189tES\132 \29\147\186\2en\255\180\8\225\173X\129F\11?\246\25#\174p%V\182\201s\156\197\6\217\142\136\139\220\254\169\17\194\255l?0\22\185\253S#\132\255\234~\128\0y\247\15\138?(;\132W8\130\241*\188A\163\197\239\167\249c\246\5P\133\30\127\148\206H\217\2\158\3g\200\223Qa\13\198\249\241\214e$\1883\131\240}5\131|\198\189\204\163\216\127\29\223V\180\2557\230\2306V*U\215\31\12\254\128D\28\188S5\127\208\185\34\140\182R6\16\202\16\180MP\243\2\2\161\1990g\4Tt3\132\9\158\230\12\129\2531!c\215\209x\178\162\218\23\17\185\207\192\244\229\159pU\233\209\175\184F\167F\132\250u<\133a\151\184\170d\7#.\240c|\11\134\170\215\240\16\159\192\161H2\18\206\17\130~\224\5O\248W\21[ |\198\7\127}`\138\9DU\160\188-\240|\217\159\212\203X\223\2\170\184\248\156\227\7\186\10?\191]W\244\248\1\194\219\170\225\2493\238t#ov\139\6\150\154a\167\174AS\1736\152\24\0174Uj\131\225\136`\244\159\1\6W\205\14\8\31\241\197\23\15\144\146\162\147VRP\243dJ49\245?\177\255\147/\24e\128\238\12H\160\160\4\2305\149V\172X\162\222\209\152\2\207\147`5 i\29\238\130\141\226d\151\153+-\9\200\146o\178\177:\2063\1922-\209k\164\140\1\0\225}F\205\240\6G\137\149\216\254\144\195\181b\178\254\212c\192\3\1741&\187\234\3\174u\159\239s\201m\196o\211\28\191pf\205\176W6\147\243bB\223d\242j\134\135P\129:\175Z>\157\141\17O\0255\195W\252\144:S7^\224\130\240\134\217K\244^\139\16\6x\148(\1\151X\1\17\195\0301\224\20pI\250\227\199\180\13H\223\2\150\190,\228\15x\198H\198\244\18G\155\232Z\150\194\197_\236\184N\25O\248d\22cs3\163\152=<\6\255\214mn\146\215 7\174\235K\0005\185\19\160d\12A\133\231\168\140\25\170`\245\148\182\135\238\132{\188(Wn\1946\164\251\1\17-\2510\4\150\247\253)\6\217\231X\1Y\197\252pL@\138\225\30uld\221\10\144\130\162vJ\200\18\15F\18\139\158m\18\2240\224}v\205\224\21\2550\226\139\149V@\192\138\154\193\136\11<\248A\251\244\9L\209`~\205\160K\17344\201Y}\183\162\22@r\19W\157\129\229\31\31\178k\6\132\207\248\4(\229\239l+ \141G\208eU\14\151\170`\212\18\154\168\9\14V\158\144~\14\18\0\1446\178\252\221*\252\148\20\202\206I:\167\20430y\191\203\224\237\1592\158\240\148\127\6D\1588\224?\248nsJ\2507?\131$n\134%\234\5}(\185k<\149\226r\12\130\209Ht\200\191\5d$\227]\244\246O\25\247x\145@\21+\9\176\167>\176$\227z\181`-\141G\173\8\140\6\245\207A\225P\25\132%\25\4\29\198\25\194gIb0\204p\201\127\250\249\1936op={`q\200\34N\128\139A\177\238\222\199\1708\193\3\217\212\195\10\2048\129\92\19\232*b\5\2228A'0\212\197\10\2128\193\184\11H~T\11+\240\198\9\130?@3\127\160+\142\24F\208\195\214*\212c\151s\160\241\7D\224\177\1497\149\19'\136\2310\2068\211\185?_\158\2558\2399\2548\255\243\220\159\233,\173\224{\236=\254>\173t\243UXD\176=\225i\231\9\144Ib\249\1327\5\130\175\244q\154\189\129\244\3=.p\1B_};\166:\218\171\240\4\141A\177\169\193 \178]\145\2Z4\218\227\2479\144ZP\166\231\5\15\213\163\1\193\34\24]\215\241\155\234\209\128\131E\208\236\194\28\8D\4\205n\204\1\15\139\160U\2\232\151\234\209\128\136\8\158\236\188@\196\3uoD\16178\201l\17\166\31\24+\174\128\19Ml\172\191\130]x\181\30\220\176C\25E\1\130\136\226\151Pv\92FQ\128\160\218 @\231C!EAF\197\1611\2\132\195\14>\128]\156Rq8\158\10(\10b\136\226\168\30w\181>@\10\30\160oD^\174\204\14\246\128\168\149\176N\234\181\11\20\228\149\247u\154\1980E\212`N\129\149I8\174\227\133\216kK\155\186\144N\198\203\31>i\22\207\22\187\194\201\31`\7\143@\20\26\175\147)>\19\127x\244\130\247Y\252\129\165r\242\156\236\231:\220\226wY%\14\146\186\218(\239\139\230o\250-\214\178\133x+^\192\153|\227\133-T\12=\207c\0249\216B(\0\92\246\22pG^\242\142\197\22\218\138\158CJs&N\137Y\251U\185\3\172\193\150(\201\31\0\142s\1\215E_`\205\207!5\197\201\229\15\8\179tU\144o\164p\131\203\195\247\172y\201[g\212\240\168x\190\228\216\170\1Vr\2\1872\216B\147\28L\199Q\0045\175H\142\171\219\172\178\179\184\166]:\196IW\168J\26\169\12\127@\215\34\1869\4\186\174p\12\196\4+V\192$0\1849\4dYL\34\149\167\205\228Q\233\184\10\28\29\8\132d\10\146\248\195[\207\192\244\243\254\154\153/\220\224s\202\0264\137\144\203Cv\190\240\152\130\157\199&\176|\131\252|\161_o\134\228\176\255C\17\181q\2\163\146\172\223\215)\144U\1811)\177\160\229\27t?`\199\255k\20\200>\181\177\139m\236X\1R:\141`\165\2\217T\27C\235R\162q\139Z\15g\160W\210\147\92\5\178Km\172c\200\28\210\23\148\224\12 \157K\208\1963\248\130\227\214^G\23|\223\239W\29\176'\192\224\1385\130\209\198%\220z\195Zu\162{;T3\9\12u\240C\21/4\242\133\198I\2387\148\177\5\202\243\172}\223\136\21\140\133u\232\228\195\10\92g@\92\28\215\197\229>\207\184\207\185\142o+i\142\19h<\152\147/\212\215\28\187\196n\181z\17\8\205\177\21#\181\142\232\183\134\246\152\240\17\7\208\172\236\14\244!Y\238\194\190`\23\0026\136\255\158>$K\216Q\135G\208\205\146JG\31\18A\222U\185S%\241CR\2282\163tG\1800(\196\3\127\173\140\21,9\195o\226\20\168,\154\135\234X\129#\226h\162Y\127\229\168\160\9i\130\177\27n8\153Jm\172\192\169B\210qC\170\16496\27\129(\184ak\169\1\143\210gS\181\199\143\174\188@\237CB\213X\4\163Y\198w\245!y\168\216\127\224\173){\180\227\1297U\251\15\220~\253\254\3\28k\132\242\213\250\15\240|]|\169\218\127\224)\214\135D\23\244`\227\189h6\16e;/h=h\17\225\164\212\4\177\129\216\172\226\7\14\28\193\13\219\177\162\188\166\34\145\144N\147b\191\246\156\148\252h\10Q\182r\203od\15&\184p\132\198\139\11\132\144\129\188\187\159\181*QB\129\130\149\201l\143\17\34\10\228\166\168\218x\133\2\185-\1686^\165@\246\225\5v\149\156\178tF\170\2460\1684j\147\213\198\233F\185@\189'\133\153\148-t2\133\204\235\156\208T\21\10\148:\218(Z(:u\189\207\198\11^\129\18\234\251\181\254\224Q\0186\130Sh\146\200\151\92\15/h\214\222\227\165:\16\180\21\186\15\168|!l\197\13I\147\253\13\193\204y\133\2306O\248<hD'\242>\254h\193\248E\26 \0Gt\18\1 \175\205\232\13\16\185,\129\161\3\227\219h\255\1.\223\127\128\21&dz\255\129\194\252\1N\180\239\10\253\7\244.\190\135,ua\0173\132\210\165'\165\255\128i\1\27\204\208\212 \134b\3[]\152\196!h\147\144\243N\235T\20\239?`\150\228h\221ul\226\136\225LIG\11\217\135\19\230\246\31\216\134#F4\199)\218\243\173\218\227\160\2308\213\19nA\15\250\152O\12\241\7\22\214\208P@s\236Q\160\155[PV{\172{\5\167_\8\241\7\182h\143\221\154\227HvL\197\181\199\139\230\152R\248\3pVH\214i\143m\205\177\231\141&m\181\183\151 \248F\147 |\127[\181;\161\177\162\141u\0\251\202\221\9\13\230\186\221$\147\255\220\253\138\15&\189M\197\13{%\250\239\171\148\235\245\138\129\0037\236\148\184\191\150\236\215\160\248\181\154\132\161\166\210\138\2281<b\176\223_@\160\138\252!;Nxg\246\174'\244\248mG\217\235_g\18\180f\134=\2405\223_\176'n8\186/\163\31\240\203N\216\241\253\226\236\246\212\27:\223_\208Z\180\141\161\146\2487\249\253\5u\219\231\143f\213\1765\16#\172\168\8\230\170\13G\191\226\178\12B\16g\14x\129\2032\8\193&>amo\144\16\15|\168\200\34x\197]\138\212\235g\208\204\34*\31\15DA\171\250\23910\156\92\227%vS\197\135S\136Y\253\174j\15\2\241\6\3OT\220U\238H\164\246\30 \247\25\24\246\237FdN`\220\161\7\193A?\228&x]\183\7\193\194 p\246-W\223jH\149\222c\194\230\251\11Z'b,\184DT8\22XJ\22\1G4Vk\1342\186\202\1836\131\130\138\189\2150\26\11\248\169\221ub\130G\151\139o2\244\132\229b\1\142M\224\176G\231\1?\183\188N\23\2\15\146\232\170\19\234(!6\189\2230\138$\182\1\136\142e\145~-\143H\133.<P^\235\133\232\0\200F\233[\173?\208D\186\13\160\132S%c\219\219\141^\2416\220@\186\137H2\182\177\11\23\6\225j\26\207P\144A\200\249\28\146\18\241\193a=v\188\157]\232d\16\166cFj\237\28\26\187\206\174\161\219X\192h\180\4\240L\34\165a\178\217\6\196l\130\224{s\137\179\239H\30\149K\133\23\200\219\147\132\20\206\228ISX\34\142\157\182\9\188\1U)\234\239I\226\234=\194[\129Kv6\189\238\28<\129IG\244\187\227\231\221,|\230d\142\192\144\255\248\184\240\217\1651w\233\144T\29\17\229\188)\175M`\14\184\26\1\220\225'\165\170\196 |PtD\161\14\22Y|B\243'\234\0125\146n\134\139\197\143\145w\27)\227\255\149\25{\251\162\0009\158\0\0\0\0IEND\174B`\130",["lightning_2"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\1\0\0\0\0@\8\6\0\0\0\245]\169\190\0\0#PIDATx\218\237\157\219\179$\213\149\222\127{g\214\229\92\251J\3\221H\8\196E\128\144\16\214\140\4cI#\4\1785\30{<a9b\20v\132/\225\255\195\255\134\31\28~\152\151\177\28\142\24\28\154\152\152\177\4\154A\18\23!\25\169\161i\26\154\230\214M\211\247>\247\170\202\204\189\253\144+3\247\222\185\179\206\1\154\190@eDu\159S\167N\157\172\204\189\190\245\173\181\190\181\182\178G-\179\227\134;\212\212\175U\231\207\221\195\202\191\214\249\222\214\207_\187\207\165\229\252\19\20\26E\138\34q\190\215\206y[,\5\150\28K\1\20\242\189\1\2045\254,7\196\145\206.\193\13a\228\225s\202yFE~\166:~\214\24\127e@\1706\164\234u\215\210p\148\156\179\22cO\0-\198\159\136\241W\0a\177\228\242;\0260X\249\236\10%_\207\0`\6\0007\148\177\199\0136n\200\161\161+\199\24\220\159+\143\17\184\134okco<\166\189fl@{\159\161\241\250)\154\158\243\189\162\199\1\134\220\198\152S\140x\15\195X~\223D\174\145\253\0128\6\159\213\205\0\224\134\186\153\161\145\170\214\34\238\242\242\2023\26U\27\145\10\254o\27\131\193\202\163\252\186\164\207\229\163\242\174\230*\1\129\10\206\1854tH\196\240\171G*\175\154g\15\223f\158\0310\230\23\156\225\127\145qN~\199xL\224\211c\252]k\163\11\4v|\207f\0p\237\14\237\24\174\27\251V\134\236{\246\198\219\135\158R;\191\175\163\255\183\23H\5\0\185\19C\231B\169+ pC\133+\29\22(\231\26\16\208\254T\30\165\225k\2505\0h\6,\2415\230\249\215\192\237\192\175\228\247S9O\181\3/yc:\8\127=\196\195\186v(\183-+\152\1\192\181Mt\133\134\1558F\235zE\21\241\250:\136\139\181\147(K\130\247\13C\1282Yf\200\196\240'X2\249>\19 \208Xr\9\21\174TX\208\197x\170\207\146\212\198_\25\190f\128\162G\202\18\203|\147\5~\8\220\7\252\146U^\1960\150\223\203\197\243kg\241\127Z\152a\215\247\161\241\27'\167\163wr\191f\0p\237\140\191Y\244\212\11?q\158\211\1\149\247\191V-cw\223+\137\128\137r2\231\149\199\2070L\176L(\24\161\152`\24\215`P\158o\209J\28\198=\139\221&y\217\14s\220\207\130x\255\146\246\247\5\0\250\2\0)\243\220\203\2\255\14x\16\248%+<\201\152S(\18\172s\189\236\13\237\253c\134\174=\134D\11\0\92\227\2155\187S\24\135\13\216\25\0\92?7V\215\139\189zh\135\242v\3A\200\20\18\231}\146\14\0p\127\159z\161\148\180\127\130\17\1317\140P\2441l\161H1\140\132\1\232\154\13\208*\173\217\128Ut\231\245\219\11\187\137\247+\230\162\29\234_\26}\31\205\176\6\128\1\183\1w\1\155\140\2489\155\28\147w\235\161\200\5\8\180\243\254F\188\224\141R\14\156\198\12u\132\209\169\160\154c\234{[\253D\201O\166\132\0023\0\184Z\198\31\26o\19\227\246jO\215\196\187>\16\196\140?f\236\21\133\198{M\219S \241\127\9\0#\01061lQ\208C\177U\191O\197\6\154:{;1h\235%f\167\148\245\194k\224\135+\2023\254\202\235\15\228\235>\144\200\223\207\128y\185N\169\188\166\192\146\213\159\215\214\201@-F\161>j\134\252\26\229\131b\225\92\172\12\170\188\28\141ur7\13S33\6p}\220X\215x\221\133\222G1 a\136f(\11z\224,\240\212\3\128\184\135O\130p\192O\168i\6$,\144\176\27\216\11d\228\188K\198Y1\25294C\0106\208\244)\232Q\212\140$\149\16!\19\214P8\229\194r\129\169\150\182 \230\253\227\0\166\34\217~]\131\225\144\148]\244\185\133!\159#\229^`\0\204\209\231\22\18\230\234pF\145\9\11(P\22296f\194\212\240\229z2\254\240\190\166\1423\208u)\180\252\20F\140\222\162H$l3\242\158V\192YM\3\193\25\0\92\13\227\15\23\186\22z[\26\255<\1549\0181\196\242\249\134\25\1487_\7 P\153W\234\1\139fH\194\2\154]\192n`\31p\147\24\254\18\208\147\187~\137\148\227\192\171\1408A\206e1\254\138\129\2441lb\232K\1360\9\212v&`\20\211\1@yb\158pa\167\129\241\247\209\204\177\192\3\204\241\24p7p30t\140\248f\18\150\156Rf\225\133(\198\187\7>s\241\193\192^\135\14\34\1886\238C;\149\19M\202.z\236'e7\0\27\188\194\22\2398\159\215\204\202\128\215\234\198\250F\235f\182\7b\168C4\243\226\157\231\229\23594\243\164\236B\209\195J\34N\211\147:w\185`\251\220\132\226\14`\217)\27\206\137\209/\3\11\181\177\251GE\9\247\0\127\0<\196\144\19X~\206\22o\10\224\244\5\0\250\20l\161k\0\200\156\146\161\169\147M\1741\217\150Q\237dq\247<`T\244\152\231K\204\241\31\128{\156\243v\19\140\251IY\150\235S\233\26\172\23K\151\249\139Br\24\198K\142]\31@\160\167\132\134\169\195\138\92\6\208\151Dg\193\128C\236\227O\208|M\238\247y,\255\1311\167(\200#\249\167Y\14\224\26(\218B\202?\20\227\175\12~Q\0`\145\132y\18\230\153\231\171\192?\149{\243\30\2406\134\11Xr4\243(\238\2\30\18\239>\2370\17\241\136\14~\214\3\238E\177\135!\255\1551\239\213^\2160D\179\133a$\9\195\204\209\10\152\0\4\0260h\179\128\6\4}e_/X\236}\18\230Y\224>R\254T\140\127\0118\12\156\4\22)\203\127\11\192IaOK\206g\210^N\193\144z\249\11+\225A\147(\179\14p\92\237D\161\154\18\26\1665\11\171\128_\211\163\207\173,\2410)\139d\92b\158\251\129\239\3k\192\0172\142\147s\177%\19\1833\6pm\18~\205Mmhm\229\225+\163OY\20\227_D3d\200\23\128?\19/\14\2409\224\235h\222\7.\10\21>\20(\190\232P\137i\231u\155\178P&\18\14,\4\239q\0\205#\164\172I%\160\2\1289I\4\250\0\224\134\2U^\160i\192qcn7\182Mk\15W\1\0hY\240}z\236e\129?\6\254\24\216%\239\245<9\191\173K\92\9o\163H\2018G\194|\11`\10\199x\148\156\183u\206\219\144\3y\237E\20334;\172\153\219O\176\20\28gB\138\148\148]\204\243%v\241}\224Q`\142\30#\185\135g\216\226/Y\225\151d\92\164`M\238G<$\155\1\192Umfq=\255\156x\248\133\218\224S\150HXrX\192\2\138G\197\248\221\236m\31\248\130<\92\163\213\180k\238\153x\205U\224\18pY\128c\5\203\150\156\225.J\21\221]\146\31\168\222\243\1z\188E\198q4\3\10\134X\135\254\251\12\160\168\189\170\155\28\180^O\129\197U.\182\233\127B\143}\164\236\1972a\200\31\0\127*\159k\29x\9\195Q\185\134\137\240\150\145\252}HX\172=\189\155C(\24`\24\9p\185\231?A\137\208\169L\150\249b'?\140\128\237\165\182;\1\5\245\161=\127\163\127\2323\224 {x\140\148'\128\3\192\9\224\131\218A\140y\142K<\205\132\179\2t\153\19\150\133\226\173Y\8p\149\168\191\155\148\235\215\148\1914\242%R\150\229\255\198\248\21}R\238\4\238\173=\167\31\187\217\200\223\185\12\188\6\92\16\163\203\129u\12\171\20l\136\177\20\142\151\172\12e\29\197\7$\28\3\190',\195\8\208<B\143M\10\206\163\232\139\177\148F\164%\195l%\235\220\6\0\183\21\1831\168vi\171d\1\11\220G\194\19\192Aa({\228\179]\2\158\198p\6\205PB\157\161\2288\134R\9\216\192\242\6\25\231\28V1\160`\19\205P\0`$\231>\22\181`\197d\198RV\172\18\155J\206{\7\1329(\127\198\153\216v-\218aE\164W\179 \215\248\231\248\34\251\248s\224\159I\34\243o\185\196\207\152p\22M\31\139%\227\0029+^\142#\212kl\3j\202\30\181z\135\180g\214Z\185=\173\211\158\152\165\140\245\23\132\234/\145\178K\0`Y\190.\31\229\226\255\6p\155\3\0\6\24\203\194w\143\17\2402\240{2\206\137\167+\188Z\189me\128CP\26\0\9=\238\0\254\149\24\127\2459.\202\251\191\137a\132&\21\195[\4\230\129s\140y\27\203DVE\238x\213Jh4\233\244\128%\165}\20xL*\19\225\177\6\188%?\171\254fO\30\238\251\157\5~\143\225\24\25\23\196\211\143)j\227\223\238\225V7\242\160\1621\29\0|/kv\220\196\163\156\220P\152\15\169\140\191\204\3\221\195\30~\8<\1\156%\231I\199\211\231^(\230+:\243 L3\219\205FP\2465\155N\29\26a[ `g\128\208\153\245\175J}\3'\163\191T\27|\143\221\164\236f\129\135\128\175K\172;\239\149\232\26\0008\6\188\34q\255\173\226\249\206\1\175\136\1V\134\159I|\155\181\6c4\247\200\7\166&\0259G\143\199\229\92\220\208\2\224\140\128\205\162\196\155Cy~\2\28\198\242[r.IB\173G\143\155%LI\129\183\25s\130\156\139\242sM\194\18Cn\23\160{0\168J\176\195\1&6\146\2398\13\28\166\2245r.\201u\152x\198^\176\133a\211\17<m9aB\230U6\2269\149\176\210a:J\161\219) \187\250\30z\181\242q\145\7\217\205\191\7\30\1\222c\204\143\185\204/\200Y\13\26\1832\239\127\2275t\25G\179Ap~\214\7\128cvn*\226\197D\20\159|\9e\218\34\184\158\218<\195:wH\251\23IX\174\13?a\153%\190\2\252(\226\253\92\3\220\4\254\6\195\153Z\220a)\132\218o9\6?\137\160\127\17\168\246|\0\168DGU\217\177\207\205$|\31x 0J5\229\252*\15|X^w\151Py\23\196N\11\136\157\4\246Kxs\155\1956l``*r\159\217\1;\173^w\10x\137\156c\20\172\213\18\231F\2338\18\227\223p\190\31\213\215\174\2097\132\10F<\0255\142\228\182\187\138\16o\222\137\151D{\181\240\171\207\173\28\224?\1\255\0188\202&\255\147U^\172\147{m\176\207\130{^t\148h\167$\1\149\220\16\21\92\240\246\196\24C\216q\2283\4\251\17\194\0065u\218\205\206\22\192N\191\191\154\165\156\190cdn\226oY\188\237R\196\208\148\211|\243\0029\239\2131\171\31\207Nj\29\127\147\157\207\166\0\128r\26m\250\24\6\146\148l\178\251=\254\154>\175\3\127\24T\25b\189\232\213\243\7\128\199\167\148\30\15\202\195\4-\2011\195WN\149b\151s\0292y\140$\28\218p\254\246\254\224<\15\1\7I\2492)g\228\189\198\2428\195\6/3\225\140\156\139o\132\13s\178\129~\193o\166\177\142\228\182\201w\20\173\18\168\138\206k\208\145\92H\21\2\148\178\230%\30\2\190\13\1722\226IVx\190\206\229\248\221\154\153\23\246\249`\228\159\191\203\224#6\158\214\229\148\182\241\217(\234\169V\92a\162\0000\29\24\166w\137u3\1\187m\142\194n\11@\246c\148y\186(]\234\197\215\154\185 \243_\138}\250\220$I7w\225\27Y\252#\249\255(\25\175\214\222\190\157\208\154Hv\187Y\12%Kp\23\132\137\228\0R'<i\222+\17 \201\185L\159\227\164|\21\248\170T\8\180\24\208\166d\230\231\28\195s+\21\254\28\131\182\240\200F@\174R4\22\192\9,O\147s\145\0307I\24\145\9E7\142\152\167\202#,\1w\10k\1855\248[n\197\132\250o,\240\20\134\255\19-\2136!\128\1414,\169\160\141\218\180b\240\198\248lt\180\153?\155A\5\138\200\158H\189\2461\199#\192-\192\223\177\206\203\146K1^\172\31\26?\30k\209\173u<m>\164*\1`\169\245b\27L\142i\16/o\149}\26@\192c\5*\146%m\163\145\138N\183i\202G\31%'a\167\176\16\27a91\175\212=\174+\212\183\251\158\2235\254\5\207\251\151\207\29\160T\235)g\209>\11\188\133e\147\1305rV\1578uS@`\92\211\213F\1497\241b\191p fuO\26o\148b\232\161\197\243\235:\254\157\200\247e\205_s\150\30\191\163\199!\161\244[X6\5,\230\128/S\10\145\230\131\235\243\1pT\140\247^Il\246<#,\195\134\231$\209\248Ey\23716y]\242\9\6\197\137\128Q\249\255CB\193:\138\179\164\28Es\23\240\149)\250\8\4l\190\205\2o\176\198K(4E\13\220\253\0`\8\6\144\186\186\251\208\24s\167\18bZ\12\34l\199n\196P~\0114XR\246\212\206\193\240\166d\247q\1867cI\189\246\200\183X\2101\254\26a\0\165\2364\250C\231\3\23Sb\142\194\11\15\252\176\193zua\21\149\137\134}\225\177QVL\201A\224\1\144\138j\190\137\182\176\170\29\179\20Z\237\172.\149\171<\171_\242[\240j\252\1549\169\191\247\156\155\183\2\162\224*c\213\13\10\214\197\251o\8\8l9\177\234$\146\237\205\3\144\14cRW\149\216\171i\127R\179\135\137\24~\211\143P\176\206\152\247\156\210a\201pr4p\134\1\199$\1489 e\187\163\228\188I\198\5\241\208\207\210c\175,\232e1\248\211\140x\143\17\239\200\223{\6\176\20l9\221{\186s@J[J\220\163`\179\6\130\148\7\5\152n\234`\142C4\143\146r\130\156\21Yi)\186^\211.}O\234\249\9\2059\208\154\158d\234\225)!\0hO\255\144\176\132f\128aSXt\226%\4\193\200\250\152s\134\157\198\195\225\242\188t\199p0\2211\30Nw\135\0\229\141\0342<\178D\26\19\201:\182E!\161\28\180-\19U\129\208\34lpi\183=v\213\194\219I\200vF6\158\168t=\190\234h\14\217\9K\169\208\187\233ao\168\191\235\245\221:\127\159\219\196S\185\140\227\12\5\151$C\189N\206\26\5k\2\2\155u\178*\20\2280E\132\211\6>\151\242\230\34)\174\254\175\128`\140\150$Y\211\139\31\211\162\151\159;\231\18\154\215\1335lIb\178\02562\225\1723H\132\26d\154r[A\238x]_9\168;\250)\18gn\128\2239h\24\145q\158>\175\144p\167\168\29\149\228Z\238\23\166a\129\251Y\224\187\192e\12+l\240*\5\171\222\181\171\0 e\153\30\2511\140\201\185\236\148=\141\147\144\203\34a\151\159w\153\231\139,\240\184\128\229\17\214y\137\156Ui\250J\229^Z\137\255\15\214au\172k\210/\17O\235\184tAS\0053!Z\0\176/2j\200\214^\165\1\0007\227\156E\164\161&\160I]rQ\213\146p\186\143\6\4T$y\228\27l\200<b \212NT\134\229\28\255\247T$\155\219^\136\161\180uP\215\253\27\0X\170%\190e\236\255=\241\134\238M<F\206\10\5\155\228\172\138\241\175\145\179\30\208\255\137\92\2550\206/\2\150e\166\1321Z\128\184\1887\218auZ\0\192\23\1634:\244\202\240|\128\246\25\146\207B\10\1439\186\235 \222O\16\139\159c\211pB\0\0248\13V\165\135U\156\18)p\217<3\160\0\30\150\247\31\0\127\34\240\178\197\18?e\157\167)\216$a\129\1\7\157\207\255\8p\135(+\143\3\199\24\241\0309\1511^l\1589\177\184\34aY@?e\200\231\208<!!\17\192\215Y\228[\18\10-\11\27\156\200g\173\216\210\17F\156D\211\147\251dk\190jH\164\153\169\171\217*\28\161\158\4\172\154 \252\164\1\128x\34/\140y\170\172t\22A@\215\27\21\17\177B,a\17\246\130\247<\16h'a\218\13\28\241\166\20w\234m(\243\180S\154YL\132\1\232(\13\141\181\247\186\12 e\17\205\128\30{P|WbT\215+\31f\194\17\0106\196\248W\201Y%g\205\161\255a#NX\234\233b/1\0p\199\127\27\12\1330\130L\148~c\239\30\132\160\172\157\214c\130\2488~\31\252,\185\15\6\190c\216\158y\169\0x\195\225!\253`\166B\165\165\31ay\1\197=\162gp+\18\11\192?g\145E\224\188\1482\239\22\163L\4,\144\92\198A\224Q\134| \2\169#\140yW\194\151\198\1-p?\154\239\136z1\17\131\30\138JsE\222\235.y\196\142\215\200\248\9\25\231%$P2q!\17\160n\156h|~\128\238\24\12\211\132\3\214\0230);\178\255\21\139\165\207\205hn\19DZqb\209-\167\246\156;qh\28\0\154\239\187j\149n\146$unV\223k\130\240C\1\34\198\28\2@\1889\165\253{6\202V\252R\138\141^\228\238v\214\129\19\0024\173\189C\190\128\226q\185\225n\29\253\0049\127\205\132\211\228\172\9\11X\149\16`=\160\254Y\132e\217\136\199\223I\181Ew\136Q\210\128\234\167S\199\13951\236\244\170Q\252:\155\0223\156>L\132`\183\160$h*\26xCD\170{\225>\191\192c\226\249\19\231Zm7b\219L)Oo\2o\138(\235\13\0106\152\231.\224\207\157*IulI\226\243\188$P\239\1445\176!a\210\186\128\195Er~W\3\139\137\138\149l\224\152\146\200\206Ia\200\150\212\215\210O\12\215e\192\5R>/5\221}\181\218+aD\194\186h\206\143\147q\148\156\149HB0LDU@\145E\234\212n\169\165\185\137\205\13\0278,@\183t\212m\3\182\193l\251p\161\153\206\240\192Ob\22\1-\181\145\249}]\131\26\220A\22C\241F\139\204\241\144\208\254\189\129\241\159\166\224'\140y_\226\254\149\218\2517\198\191\229IU\219C8>\172\16\203\214I\172\242\243\248\163\164\170\153z\237y\131\254\208\209\248\92\186\184h\204\15\193\186\216\129\233H\214ve\180\221a\168eU\163\10W\1705\148\200=h\192\160\207\6O\177\192\136\178\205\250\214\136\194OE*AzJ\169x^\212\140\0150\224U\9\17\190!\198\159\3\239\10H\20\34P\154\7\190\227(>\149\211\145\153\0G\2009J\193\168nr*\234\220\210\196\0093\8\132]I\196\216\1950\173\17\168\165,\163\232\147s\137\130u@)k\237\147\192w\157\248\180K\140\243\22\240\0272N\8#(\34\165\145\208\227\231N\252\218\5\0\13\141\11\133\17Moz\238t\130\185\201\192\34\160\251\0049\8\19\169F\132\30)V\206q{\217\221zm\0180\148\1805\176\161\199^\250|\19\248\150\168\222\92\193\207\7X\158d\147\215%\227_\209\254*\254\223\8\140?\235\28\190q\229'\207\234\232$\226\174\239\195\242R<\28\233\202\215\152V\133h\250g\154&\165m\143X\243\217\192\176\238\200\28p+C\238\19\157\195\157N)3&R:#\6|\176C\169h\131\150\235\10D\14cy\190N\228\149^\255\155\29\128R\29\27\192\223\144sRl\166\209}\248\206\211\175R\208\154\169\152\214\247\170\2369\185\201\153\10\181_B\144\190\1683\127\197\132S\202Z\187&\241Q\151\252\210]\192\185\160\221\27\192\25rV\1960\141\24K9\191\221bj\15\215$\16]\189\181\246\0\1604\156=\2449(u\242\189r\178\203R\26\153\200\0139\133\229\12\5kr1\154\13#\170L\176\169\27QLGu\194:\226\146\34\146\175\136\1@\234\0@\234Q`\133F3\164\199^R\238\150\197u\135S\251\174\4/\175P\240SF\188+\198\191V\199\252\141\241o:7>N\251\175\254\236\249\152\162\173k\203\177\184>\195vTl\182\0315\174\34@\224Wb\194\169\202n8\16\130A\227\9w3\228v\210Z4\2449Ys\169\220\179#\228\252T4\29?\146\181\216%Y&`\16\207\137\4\26\209:\252\1453UYO\1453\159\4\254\175T%\242\160Q)L\160+\9\217\191 \239q\9#r\225\132]N\158a\255\148\142\223u\224ee\173\181\206\201\25\224}\135\162\204;\218\237\240\3\172J6\243\172\156De\180\187\228\231o`\248G\198\156\174\167\2086rK\237y\213\1\135P<\1|\190c\148U\216-\182*_\207\201\249U\217\212c\192\239\2008\239I;+\163m\199\161\185#\181,\130D%-m\130\139\182\154yI\240\29\148\5\244\249H\252W\157\2393\140\24859\23)\216\18\170\191\230\196\252\149\241\143\34C8\237'\188\209\133\218fC\209\174\13)\148S\151\182;\232$\181\157;\17o\175\222T\29y\129p\15Aw\154\206 x\12=\166Y\221\203\132yR\2462\2286\20{\129\02169N\193:\154!\11|\141rH\201A\7\204\17\137r/\2\12U\194/s\12\208\173\252\92\150\255\135\142\227\173>\227k\210_\177\129\173\133_#\199\9k\145\19\221-\225L\181\222\198b\19#\177\193\197H.C\7\207\2332\9X\2@\245!~I\193K\34n\25\10\8|^j\169\187\183i\22\137\29g\129\167\152p\162\165\149\174\16\188\20I\252\11\17\201\132\222CGb\181\237\254\238*\240\170(\211\22\132\2\237u\178\177\174Qe\192Ir~\239\212\131m\160\178J\232s@\22\199P\0nQh\213M\0294\178\186)\175b\2495[\28\175\19;\165\193W5\255\141@\242;\246\202JmI\239\213\222v\92u$\229\20\31\167W#\222Ko?2kiO\24N[\155\139ho\226\178\155l\214\173m\215\220\177\220e%g?C\190(\189\18\247\201\235O\201\26{P\156PW\248\92\25\219DT\159'\229\249\161\132\6\183\5\0002\146\144\160\26\238rF\30\23\229\185\7\228<z\219\252\205\208Vry\2239\231|\173\178\214n\200\11\159e\204\1792!%\241\228\139e\169\240+\242a\231#\232B\135\193V\211]\158\199\242\166\228\14\140\183\255\187\230\27\148\3*\187N\186pJ2\236`\14\158\238`,\211\142W1\252\3\150\177\183@\203\165\245\160$x\22\167\132Ha\179\140\2~\198\22O\2131})\236\217\8\212~\155N\198w\226l\203u-\140\255\147h\216\226c4\138}\152\189\5c#\199{\173\9;n\197\169b\12]\226\179j\141\186\27\150\12\185\157\1\255Y\24\223{\24\158Ds\1714\240\28\152\146O\200\129g0\28\241\214\137\230&\224\7\206\20(:\214\172\17\197e&\189\2]\235;|\238\130te\158\145\161\161\151Q,\2\255D\180\9*%\231\191\161HD\1629\9f\204\151\23\167\212^\191/\25\207/\9+\184\201\9\15pz\197+\193EEy\22\129\199Q|\133\132\211\148=\237\235\242\179\253\0183\187\6t\9x[\168\210e\241\164\203\148}\241\183\8\19I\4\24&\130\152Z<}\26xpC\247\174\170\238\235\238GsQ\180\236\238|\184\251)\251\178u\132\138\199\26`\170\247\187@\206a\10\214\133\198m\6\0\224\26\255\200k\242\184\190\140\127\154\209~\152m\170\175t\11\183ur,J\174\186m)O\149\132y\186\174H\249z\19\227\141U\215\209\225.\166.\243\150\10\199\1\23\4\0&\20l\145q\132>\231Q|Y\180\30\213 \147\2026.\2\207\145\241Jp\254\9\5\239\208\227\31)\135{\14\1668\23\29\12\129u\19\144\23\197\30\22d\253O\132\157\188\134\225\4\5\171\226\92\138:\20W\188\206\144/\0017\167\172\240l\176MSXsm\134\22\148\18\198\215E&y@\232\203>A\184\203\18\251\24\209d\223\23\236\217~\192A\201\204\153w\231\26\206\6\240\20\5\167\34\237\173\150\132\185\186L\226\150\239\202\144\229\160\147\221\213\145>\130q\16F\244\131\133\249U\185\152U~\225\14'{\27\11?\140\188\182\26\216\249e\1\170\12\248\7\198\188+\9\189\173Z\214\219\148\248Fu\157\191QU\22\142\178\239F\24\182b?\161\215~\148\243p\183\4\199\19<\217Z\249\152\3\0194=Q\212\165A\201\172-\247\174\214~\9\206}\25dz\169\254\27U\147\214\152\147\192\251\158\22D\177\0(r\206\146q.\232\21\160\254\219\134\255\199\128M\161\246\213\4\164y\1\132^\135\195\170\18\242\191\150pW\201\239\14\129\203d\156\150\4|\17i\230+m\170<g\149\146s\185\163\1331\236Yn\0309k\140\249\0-C\27\195D\140\230\28\9\23\157X%\252\0\177\231\0^$\231m\217\185v\18\180?\22r\174&8\199*+\127\142\132\227\244\184\155r\164\244\188$\224.\0088m\201\223\169& \29\146\243\171\12|I\168\220E\1\135[\2\253\245H\1342^\18\160[\195pAT[}z\220*\249\129\12\203\249z.\159;\162\202\214\25\254R\31a\156,\239\181\27Q\253i8\154uT\138f\181d\156\170}\0\10\138z\255\192,\186\229Z\1879\173Qz6NH\9\224#\6j\132\29\151\181\253\178\182n;\132e&\0248\162\157&\171\23\208\252\222\27\25\175Y\18\205\194!\249\127W\224\245\127I\198k\206\144\16W/PD\27\151\34\29\163)y\141htl\227\212\0116\175\236u\204uO\29q\198\0229O3\224\148\176\129[\197\192TGR\167,\147\229\252\134\156\181\218P\252\15\2296k\196\21z\5\235d\156E\241\27\209R\187e\19948\215\179h\246HHS\221\152\221N\1783L\224<E\206kA}\182\144\197\133P\185}\192.\20\143\144\240\186\8\167&^\223\190\219D\197'R\222\251\172\3\1\142\92\214:\27d\21\210E\23\1473\183;\232J\150\217\147\189\9\141\212\245\1493\148$\171\2439\229kc\250\148\162\197b}\0H\1301\224a\243\213Q4\3\153&u\179\132\2219\1347\24\243\190\183\211\179/\184\171\214\155\2235\218\6\0\155\146qy\234\182\205n\211\139?\195,\141\0\128?\215\188\2247$\188J\143\253h\14I\238\224\214`.}\6\188I\1983\245\144K\127\92\147/\132@\16\190\189\185\164\171\127V\209\157s\221\152N1F\243\188\131\174\1779\251Z\206\239\231d\28v\250\241\199\193\5/X\2299\150\153\7\254\13p/Cng\139\19\206\141(\166x\247X\162m\6\10\31\159\13T\251\227*\167\142\222\236x\220\181sq\227\157\27\199S\194\200\192\153\141x\158\140\139\228\172\214=\253\190\194\212t\12\13\241C\128\248~\0\254\230\176\19\206\1ox[\188\251\205H1\0\136\205\138\8\187G\197k\182'\242t\129@\218\249\240\203/\141\182\191\244\202\23Q\156\144\142\185E)1\170:\142*\165\137[\129\241\199\202ba\207\246\180\230\135\246\207\253\141:\134\20l1\228g\34\131\222\21,\164\92\244\219\191b\204\203\173\201<\190\130\176\156\22\179\206\179,\2420p7\9\127\196\30\10\214y\153-\222\142\212\220\181PR\151\165L\29\2248;>\22\16\168\0\8\154M3\149\243\189\146m\197\148L\191\162\222d\220J\254f\5\205\0048\192\28w\176\193\150\204 \204\2\131\239\26\217e#\186\146\144Y\167\193\230\176\225\128R_}\219\30\11\23o\196k\183-\163\236\235v\169c\234\141\191\135\187\27\231\251F\149t\236\245\230\2079or\5\190 \1619\201\137\19/\251\155:4\141\16\177\137+IG+d\216\34\153\6[q7\211q\7\28\146i=x\227\1833\2060\225\92d6\159[\178\179N\17t\158\253\252PX\192Pr\16?\225\28\127%\226\164\1377\221\199m\175voR[17;\174\172\232\137)\194'\237\209s\191\217k\200\2\15\176\151\31\137\16g\0298\202\152\231Y\225\133z\10r\152\192\142\179\191\184\1649l\230ilFy\10\215\134it\27}\247\166-\181\4;\149\210\159OAmG/\188\127\210\211v|\237\5@\224\211\154\176\135\220x\173\198n\162l\18\217\155\158m\6 \232\2320\9\213\234#o\212a9\151\130\6$\31e\195\193\156\237\222\6\164\92\186\197e\254\158]\172\162xX\146\140_c\1923R\1421\226Y\250\245U\174\186\244\145\27\168d\163\10\21\209\215\207\142+\197\10\2209\6\190\190AE:\19\173\211\133\191\193\17\10\254;\251x\23\205w\129\135%\139\255<9k\142\2345\143\24\160\141n!G\203\134\252\22\2238\3\8\231n\228S\134\196\152\200~\17\2\0\200\30i]\241hC\139\186\0\161]5\240\195\130\158\167\165ob/w\208b\238\128\192d\202f\148v\202x\174X\195J|\154L3\245f\224|\157z\163\160|`\1548\1604n\245\13\184\195M6y\131\17\239\178\196q\0228\4\220\1952\127\193\128_\176\198\139R=q\23V)\135\178r\173\171qP\229u\223n\208\199\236\184\178\250\134j\220\150\241\162\245\170\211\165\218||\147\215\2018\199\28/0\207]L8\207\132\15d\228\151\137t\200\154\206\28S\232\188\226\221\1511\0\176\209\233\196!\224\196{/hB\128\163V\237p\8\166j5d\196J'\221\189\2431:c;f\14fS\226'\166L\142Q\173\228N;\151\17v\143\245\156\0092\1373\17\169:\175\1373;\207W\235\181\233\92\149\200I\24p\27\251\249\11J\29\249^\224\0289?\230\2\127+\155<\228^\169\179a;\217\20\239afv{\213\246zH\130\158\149\180V\5\186=\246J$\185U\183j;\238\142O=r\165\199q\199\170\34\137J:6(1\219tYvM\236\174\149st\170\189l\16;U\20\21/q\162\234\18\139m]\188x\2055Fg\170\17d\1963\150\157\244M9\137\158\246T\225\2160\137\170\26\16\134&\218\155b[\158W\184\25Cl\19\137&k\92\138N\250\1409\205y~\204<\191e\158\239\3O\144\242\24\3^\198\240f-\144\178\146tj\190\174\166\192\132\141\166\230:\219\20\229\211\204\12T\29\152YG\201\216\132p\137\2203dj\178m\181\161G\18n\173\169Gm;\210^\194\146\150\241\2119\218n\187\249\150\241\1\185*\253\144\26n\213\138\153\92\212\156\22&\236\12\205\226\23/>\234J\5{\160\171\0\28\1487E5\140\1854)\214\217\179\222\167Z\182\197N\252R\138\241z\23\148\1475\214\152\154@\142x\135\9\1671\140Y\228.\224>v\243g,\241.9+\172\242\34\19N\215\231g\228\253\180\231\235\155J\182\157\149\8\175\210a\188\236L\147\2365\245\92\197P\21\218\30vb\167\14<\217\222\177\18\2173#6|eZ\183\229vk\197\166W\160\169#L\0266\165\150nT\11\223\213tL\146\217.\9\166<L\13/\148j1\24]\239UW\200>\241\241\25wD\135\135\196{\243u\189X\180p\6?\193\7\27\188\198\34\207\0\255\22\248\129@\208E\150Q\92\228\239(0\18>X\1\143J\193f\234\157\152\236u\183-\218g%GP\0252\158\236\184=\11\193N\141\189\183\219\222\204v\132\223v\138>\228\163wUr%\183\7\183\1u\10\193\160\141j\219\237\185\190\243\236\183\157\218\128b[\229\31\227$z*e\152\10\194\146\208\19\216)7U9jA\235\145z\227\140\31\207\184\192%\254\158]l\162\185\153\178\171\242\30\6|\139e.2\226$\19\209oW*\243*\156P\245\187\169O\168\177fv\236\92Uhj&k#\219\232}\220\145mq\199\186\221\14Y\31k-({\212~\210m\164]u\215\237'\201|R\131/\148\215N\218\181\19\209v\27\163\18\217\242Y\7Z\8\191\226P\142\11\159c/O\144\242_(\21\145\239\3oc8B\198Yr\214\24\241\22\235\28&\227\178\151\24\188\254:\5?K\218\129\216P\146\216\182t7T\2176\229\234P\168\24\170q\1497\243\180\17\150b\157\146d\17\29\247\2125\197\198-\147\198\232\153q\152@C\237\11\12\27\172\240\28\251\216M\217n|;\240\0294\127\200\128\203\12Xa\142\167\216\226\173Z\166m\163r\225\25\11\184\218\138B\188\233Gj\202Z\191a\238Mz\29\183\144^\157\250\175\157\218\223\190\147\141F\173\1470\242\249L3h\173\217\137Ha\25\241\14g\248+\18\150\217\203\247\208\252G\202\14\196\163\24\142\178\193QL0\156df\240\215\155\136\200^\135k\251\186\7\128\235\185\159\221~\204\172\177\155[h\22\140\145\194\158v\202HU\1873\156c\149Evs\31`\184\204_\178\206a\153 \180\254\17v8\158\29\159\29Gve\226\155O0\7\240Y\141\23ut\227\6\229\181T\167u\2331a\1299\238\196\146\179\201\27\20\172\5\13\30]\251\207\205\142\2171c\0\215\161g0\129\156\212\214\225A\201\17\154\137\196\10\141aB\198o\157\223\205[\251\20\216Y/\192\236\152\1\192\141\6\2\170\22\21+g\187\245\182\154L9\253\7\166\181\197\26;\222Agv\204\142\25\0\92\1515\228PS\16v-\218`K\246\176\193c\214\0178;f\0p\195f\141u=\10\221:\3+m-(Q^V9l\238\136\235\17f\199\236\152\1\0007\142\174<\28Oe;\246A\232\222Sof\252\179c\6\0\159\138\241T\26(\130\230\30\213\1705\207\134\129\204\142\25\0|J\19\132n\183\226Nz#f\199\236\152\1\192\167\178\203\236S\163(\155\0293\0\152\29\159aE\217\236\1841\15=\187\4\179cv\204\0`v\204\142\2171\3\128\2171;f\199g\233\248\255\251R\247\176=\232&W\0\0\0\0IEND\174B`\130",["TracerGalaxy"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\3\0\0\0004\152\1284\0\0\1 PLTE\166o\218d\160\239\166^\214\170d\214\149+\208\208J\203\165h\216\203T\207f$\205\208X\207\163\139\226\217U\206\232\217\243\165-\205\136\134\228\2248\200\144)\208\209\153\227\221\165\230m\34\206M\34\197k\163\2401\26\192(\24\184\157\146\230\2248\200\1820\200\223\202\240\2248\200\137\161\236\212\140\224\2248\2006\29\192x\144\232\143\193\246\182\212\248x\192\248x@\208W\168\247\2024\200\1742\204\1790\201\2014\200\1810\200\2024\200\1741\203\147w\224\207D\201\174c\215\2036\200\139\130\226\142(\208\148v\224\149u\224\2066\200\209C\200r!\207\206C\202\170d\215\147w\224\1820\200\1993\200\140(\208\196R\208\247\246\248\1983\200\196R\207\171d\215\205B\202\142\130\224\1730\203\149u\224\141\129\224p\148\234\134\131\227\137\130\227O\178\248\171d\215g\162\240\168g\215\207C\201n \207\173d\215u\147\233\162p\216J\180\248\224A\200\173c\215\2248\200J \196\141(\208\1992\200\208C\201\2248\200\198R\208\173B\209\178\202\221d\0\0\0`tRNS\226(W\161Y \29c`\239\234\163\225\30\34\225\164\239\163\150 R&\26\160\144\242\180Kaq&E\136S\144DD\0pn\145\142\178\249Nl\180\251\213\144*N\176\176\211)q\180\144\209MH\249\251*\178+\143\212,+\177KLq*KJ\212\246\17\146n\179\17\213nqM\17\17M\180\141k\225\227\150\151\0\0\16\1IDATx\218\181\220\11W\211\202\218\0\224\154\148\134\182\1l\180\10F\234\214}N)\133R\185\181\20,\196R\20E\5\145\13*\208\254\255\127q\222\203L23\153\180\184\191\245\205Z\186\92n\222\199wn\201d2\217\185:\150GP>}\250|vvp\224\238\239\239\187\131\193\160\221\238v\175\23\184\220w\154\205\230\10\150~\139K~n{{\2517\134\2302\129\238\4 \159\151\241\26p\150\153\193\189\9\204Y\129*\2\187\8\184*p}].\0159^\2s\22\224\19\2[\12\236\171\0\198\151\135C\142W\128\223V`\235`\247*\1\186\20\143@y\216S\128\15\4\212\167\1\148\2\198\7Q\168\3J\13R\192\174\14\208\191\239GQ0R\128\15J\0134\224\135\1\180\187\156\127\24E2\131T\13T\224G\10hs\253\203A\217\0\182\211\1927\19 \1\226\131(@\163\167\244\226\135\15I\13\24x\148\5\180\17(\167\129\185?\0\184h\227\136\128\250\195\0!,\169\128Sx\0 [Q\8*\224\132\17t\195\20`?\0014\161\223r\28\167\22@\252\4@N\6[\10=\136\199\26\232\192?\4|\139\129\184\17\186\24?\160~d\160\215\243<Go\2\29\168nm\157\170@\23\136AY\1\1880\10\157\194\220\195\128b\183\203\194\128\170\208\164\4\162(\154\4\252\216R\186\161(\133\182\4\226\12\182\183\191k\192?i`?W,\22/b\225~\169\201)8_\29\7\19\176\2\159\20\224\28\128\163\139\11A\148\229Eq\12\157\208\194\1698\0138\7\224\232H\10\237\182\0\26\13qA\253>\17\216\189:\7 \199\0\11\247|a'\0\166\178\210\4\10\240\141\129S\5\136\5\0058\132\248=\19\248\34[\241u\12\188\141\129\11\13\200O\6\170\18x\203\0\21\232\206\235\251N\231A\192\15\5P\5\29\216\203\0\190I\192\205)@1\170\168\192\161\29\248B@\149\128S\6\222Z\129|6P\141\129\211\92.\247V\173\0034\130\10\236\217\1297\254\155\229\229\229E\4\22\133`\2\141\137\0\2043\1,F\149\127\13\252X\132:,\250\165R)\167\212\225\226A\0V\161J\192\233b\169T\209R\16\192j\163q\152\13T\169\21_3P\225JX\129=+\240\5{\1\6\194kj\132\146\239\151P(\254\9\240M\0T|\159r(r\129V\164\201\176\138Mp8;%\3*QT\169TD\184_I\3O\159\166\1\30\203\139\139a\232\195\130\2\10f\129@\228\23i(\18\144\159\6\188&A\198\19\128\191?\28\248!\218\0\171 \235P\148\211\145\128\217\12\224\139\6\1324\150r\197\138o\1f\237\192\23\158\142\208\143[X\13\140\207\21!\147\226\219\7\2b:\194H\2!\0081\30S(\226p\146\192j\30\202\236\236S{\27T\151\171\213*\3\167\139\139.\132c\5xD\27\0\1504\224G\127/\235\0T@L\9\30\138\12\248\225\134o\3\222\240t$\1.J\148\1\197\167\0\255\191\142\14\212\25\240\163P\2[x]\164\18\3\11\157NGVa\246\169\21\160\12\170:\240\214\0\30S\188\29\248\15\12>\4~0\176\155\0 \164\129g\207L\160\250\230o\184\164-\211:\7\214\236\4\2489+\240\235\151\9\224\21\165Z]~\243F\1\174\176\21S\25<\158\205\2\190T\171\127G\208\145\0\156\197\192\2194\144\159\0\192\170>\212\128\183\6\176\166\1\207S@5\12\151a>-\131p@\221`\1\92\159\128_:P\23@\149\22\9gg\244\236\181k\0\155\12,2\240\204\10\224e\145\30\254\0248\183\0\212\138Y\0\199#p\198\25\156\155\192\218\227\199O\158\144\128\192s[\6\2\216\178\1k\10\240\151\1\252\163\0\159\4p\149\6\30g\1\245?\1\158d\0_d\27\224C\188\0\206%p\1\192f\2\204\2\240\2529\11\10PU\129\131)\0\9\10 \235 \1283\27\208\153\0`\10\143\34\159{A\2\180\92\20\192\5\0\155\2x\146\5\248\225\255\17x\244M\5\14&\1J+\10\160.\23\155\2\216@`_\8\18x\1836\13\192G\248\24pc\0n-i\224/\19x\148\0\159% \5\4\214\1xg\233\134\24\168K\2253\1\27\0188O\3Ol@=\13\224\134P&\0167\130\29\216\128\34\1Z\250\11\224\133\10<\179\1\143\8\248\204\128\171\1\235\255\10\216\151@\209\4\2285\197\14\236\164\0\172\195;l\132\24\248\139/k&\240\168*\1\165\17\4\160\244\227/N\225\217\255\7\240\153\0\189\0141\176\166\2\191\12\160\158\13\196\3!\190,\18\240\212\6\204O\7\92\223a\1np)`~~^\1\174\228\140\20#\137\175\171\143\131Y\9\192:C\7\230S@.\233\199Mqk\160[\252\172\21\152\159\247C\19\200\233\192\234\4\160\14@\228\207\203nt\92\20r|\131\226+\130\0\242\138`\2\178\10\152\192b\4\130X)\1p\189)\214\24\2\152\157\14\4\2\160g\151\163\235\235\182X\164\8`v\10\0\23\132\24\224e\127\187\13\0.\180\164\144\9P\27\30\160\128\209\240\16\8\207\14~\165Xn\195C\7.\217\165\0\203v\13\1527\128]\1\192\19L\5\127\149\219C|rk(\192\247\201\0\175\22K\17>\131!0\24\242\227\171\20\178\129\13\13(\225\227\19<\138\249\176?=l(\194\3\1\16J\248\0\229\195\238\242\176\215\171\141c!\11\2161\0\217\15\184C\222\171E\129\16\242\255\14\240Bo,jq\184m\7vl\0\214a\128\219\203P\26\162\29\14qw9\0198\176\1\188\173\136\241\2228\19\216\201\6\218KK+B\240\189\150\29\248\248\209\10\148\240\9n\208.3\128B\139\182\213L\224\227G;\0C\1\0\24H\229\159B\144\187\244\26P(\164\129\147\147\18\21\31\231\194`T\246\188\158\182\197=\0058\149\241\21|\28\135\173\209\145GB_\188h0\129\143& \227K8\21*\184\205\239\145\208\199\130\241\26PH\1\167\240/c\137D\193?\0065\207\235sy\255\222\10|T\128\147\18\0192>\12B\136\247^J\224\246v\26\16\183\1U!\224\26x/_>\8\1606\140{!\194x\6\238@x\201\128vg\18\241\25\128_Z\188r/\17\240\238\238\238@x\249\222\0\10\211\129\203\203\27\135\1 ^A1\0c\28\152\128\139\0\9H\204\204\204\128`\2\5\0138\197qT\145#I\0007\14'1C%\5\20\12\0\175\200\34\5\0\92\4X\152\177\0\199\6p \0\145C\9n\19\4\220\192\6\189\5(\20\142Y\136\129-\4J\145_J\0\151\129\175_\157B!\11\216\145\192\22\3\152|\169\4\127\128\185\9\247*\135\129\175\252\195\5\0218>\166\191tT\224\148\134\16\2''\8\28\184\142#\1\252\233\250\4\224\140\0\145?\196\2310\30\1\199\177\2\5\2\142\11\142\0\206\206d\6\28\207\9\28\0288\92\30\2,F\139\167b6\193\239\176\225\189\139\155d\203\142\179A/\155\10&@\241\199\248\223d\6\161\4N\0088\197x\216j\218\216\128\31\248X\16m(\1\145\192\241W\9`\27l\209P\2449\1\2\224\237+<\140 \128\165PO\1_\211\128\31%\9\128\176\156\0\133\135\1'J\2P\206\178\128c\19\224~<\225\18\199g\1q\2i\160d\2\27\15\5\182\166\0\28/\1\25\207\192\6\221\222\237M\176\241\0`C\5NT@\137\215\128\164\6$L\00062\128$>\6\248\130b\0\27\27\1472`\224F\8\242\198\162\0\0072~'\30\1351\128\4\199\11\128\239\238\10\128SQ\5\10&P\16\9\176pp\192\187a\185\19\190\20\240\92\150\241&\0\2156\188\146\136x\20\220\24\160\178+\4\173\6:\0\4]i\8\184\132\171\167\182BR\128\29\163\9\18`\6\222(;\28\127I\130\178DS\0\26\168V\192\243\132pyI\194\149\171'@\128\179\92\227\203Q\161`\3H\184\228\2\15l.\174\2064\0\222\187G\203\34\222\10\0\225r\252\254>\2\149\168\20\199\211M\193q\150\141\4\18\224\238\142\4\188\127a<\0089\6\92*\224\17\16_P-\0\9#~b\166w\215TD\184\10\208\229\219\6\192\187\245\17\20)\156\19p%\128\253K\188\185\203{\138\14\192B\1\227\1\232!0\16\2\189<\134\208 Z\132\248)\192\171\151\30\1\195\225\8\14\14\196\15\254\231\216\152a\20\164\128B=\5\188|\233\0170\28\12\136 \128\26\243J&\144\9\220\190\127\143\192\207\159\4H\193\221?\231\182\160N\185\156\0\220\2\208\239{\222\207\159?=\4\240\204\130\172\134\136\188\20\241\217\0u\34\8K\4\180e\18\174\26\207\1281\142\20\0:\17\128\165r\34\12\220\184\92^\138\149z\0060sW\139\160\13W\0XZ\26\210\233\17&F\28?\26\149\241X\18\15w\1778\210\128\187\187 \170\1\176\210\212\133Q\92\240TO\20\198@\221\0\250\208\4=z\150!A\28aa\192\243X\0 \200\6\250w\28/\1322\11C\138\247\136(\151k5\207\14\204a/\246Wdi\2q\127\207\192\144\158Ty\142x\162\220\165\129\15\31Z\26\208\4\224^\3\208\240\188d\153\157\6Z\173\21U\184gA\137\151%\19\128gQ\5\232\160p?\252C\160\161\0$,\149\179\129\216P\1A\16\128\4t\199O\217t\6\144d\161\3\13\1\176\128\128Y`\214R\180\31\8\1\129\185\185\150*H\160\147\1\192\245kf&\168i@>/\129\134\2@\127\218\129Wz\21~oo\195~F#\22\20\128Ob\165\129WZ#\2px\152\0\141\166\20$\160\150~\159\4\173\27M`\181\153\148\21\139\192O\172)\192*\172d\1\1836`<\150\192\2344\224}\10\128V\172E7\227\127\15\128\16D\222\248\230F\23\212\0256\1\224\20\28g<\14\2\217\0100\145\12 \0172\128<\0\178\21\26p-BA\3\154Y\192\247\239{T\7'\17\198=\223O\3M[?2\176\199\0\10D\140\189H\7\154&pk\0{\135\16\239\251h\212P\25\215\188^\26hN\6\240\186\141\203(\216p\4\1\230\254\4\224}\10\152\205Ch\132\139\184\16\135\195x\12\215\144\4\208\198E\10\168#\176Gm@\133\27\18zt5\22\180\177\157\1\204\198B2'`@i\241|\232\152\129[\21\144\2\29\177pZ\10\0\165\17\255\243\195\17\29\184\205\2\246f\15i89y\29\224B\241\145\223\235\153\173\168\0(\28R\22\22`\21G\183\31\246Vl@]\2R\160\17746\0\154\31\10p\171\2J\10\135tu\162\193\4A\240JC\169\133l\196L`O\0\173\198\216\9kc\23\129\184`\10\205L@O\1615\30\195\254Q\205U\227\215\214p\5\135\251\177\12\188W\1\163\14\249\150c\1\240f\15m\0\27\194\2\184\213\128\239J\29\16\128*8\0060\8\224\232w\15w\148\31\0\208\144\214\0\183\141\147M\0}\11\240]\7\184\23 \240\157\6\12\9h\165\128\186\9D>\141\3\4\222\169U@ \174\195$\192\199\183\16:\224\210\154\169\2090\26\193\0\182\147*\196\192\187\184\25\134\238*\1}+\240=\1\176\27\26\2HR\224Q\201@\223\4\234\26\208j\141\25\16)P\17\2.\0\212\161\148\1\220\212x2\174\233\194T`\27\239r\8\4\145\147\1\128\176\2\207\0223\178\14v\0&\19Of\21\136SX\185\243\253;\19\160\233\128'\137\241.\215\138/'k\182\20VV`\201;\9\160%\155\184\8\24)\8@\233\6\21\160\248\237\185|+\184I\1/^\168\205\136\192\7|\191\145\13\172\186\163X\160x\20\226f\164\215#\244\130C\5\182c\0\26\209\29\149\221\4x\193@\146\2\11\26@\203\4*\216\4c\183\12o\92\2154\224\197\159\0\174\27\4m\23\127\28b6\143\142\214\255\0\248@5p\131\16>\31\128\159_\235t\186\190\127\177\174\215!\27\160\165\251\24j\16\250e\252\0\1W\172]8Do\164\208\186\187kY\1\140\135\185\236\192c\166_.\139\175Y\186\23\23\235\6\208\11k-\238G\229\29\11\2\240\151x9\244\202\229\8\191\30\225\15j6\215\215\21`\141\0X\139\216\0\248\187B-\8\213\23KAy\147\0\163\17\224\12\191\5\152\195\4\188Z\16\248\226\176l\0\241E\142\23\130\210\138-\19\152\195xj\2\143\30\181E\21\186\18XW\235\208\200\6\224r\214\27\137F\164\22\136\129\245\184\14\19\0L\1731\30\194\179\182_\198O(\224\24\146\5X\157\0024`#%\8\139\28\158\196\175\175\235\211\193\4\234\2\192\167\158a;\8D|\26X\155\10\172\0P\14\210\9\172\191\211\26!\3\232\211\178\174\13\159\161p\252\5\142C\19X\205\2x'\1\129v\145\226a\24\23\19as2\0\1879\8\224v\20L\34\25_\137*V\160\145\5\220\193~\5l\195\196@\209/\154\192Z6\208\199\237\24\184\141\11\160{Q\241\143..\30\4\220\222\242\150\24\196\195Bb 2\128\10\28)\141\152\13\240\142\128\5\184P;!\27\144{\10f\21\244N\156\12\132\17\236\8\204 \1606\226\186^\240T\149\181\23ff\224q\197'\160\223S\187\209\140\215\1299\5\128O\157B\0\224}2|u4\196\167\2554\176I'\4\19`N\5f<\172\193\12nl\226H\20\128\145\0\206\14;\16\183\34\237\140\254\180\3\155\248YP'\185?\230U@\10\240V\28\2475\151,\0\196\251~\183\29'\144\215\1a\224\214(\2\247v \26\180\227\181Z&\208\235!p\223\225\153\160\180 T\128\239v\9\240\219\14\12\17\184\199\8u\26lv\225@R\187\195\1430t\144\133\190N\211\142\15@_\0160D`\1\128JE\10\152\15\220\176\241P\149L \191m\2\199\133\25\2185\131%1\2\11\215x[N\128N[\137\183\3\199_i\223\13\1282\1\215EY\7\140\167\173%%\1\19\224wU\2h\223/\8@& \246\182\148\4\14u@\188\172\1947\251\1805M_\233\22\139\26\128\207\191\28o\1\230\231C\31_V\129\128\147\177M\223\249\22\165\16\199\0159\158>H1\1?\154w\240]\219\136\128.gP,.\200\4(>\168e\3\243\243\5\1\140\232+[\4\240\20\209\130\10Da\92\3\11\192o\170\92\6\186\216\138\18\16\241\205\158\215\155\4\236H` >\244\149u\144\1288\14%\129\223)`\199\193We\174\1\224\193\194NS\5Z\24o\0056\240]\153\242\1772\29\234\139\1\17O_\141S\13\20\128\143g\198\192@\5\138xp\159v\15z\2420\149\13\192\3\162\0\208\171\190\129\168\3\220\23\17\128\147\137\24\143\155\203\2260U\220\134\6\128\231\26/\227:@\2\18\128g\206\209\8\142\18e\2\226\140\235\25\1\2511@U\240\163\2352\2\184#\208\235\201/\231\15\183S\192'\4\14\4 \26\129?\169\250C`\223\0\138\240\225v\7\0\143\170\160\0\191S\192\153\9\240|\186\198/\186\240\92\0314b\234\227\255\156r^\155\1\203\183\255\0118\12hs\127\165\149\13L\248\223\23,$\155\220)\224\127\223\215\228C\147m\210c\0\0\0\0IEND\174B`\130",["TracerChain"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\5!IDATx\218\237\154-l\28G\20\199\127\185^\164\25\169\150vY\12\10\12\29\24\169 \129\6\5-s\130\234\178\1489\204\134\6\149\154\178\28\168te5k\194\26\230B\195\132%,&\149\12\175lWJ\164\29`)\5\251q\187\179_\179\215\147,U\2559\201\246y?\222\127\223\188y;\243\230w\2313\193\205\20\159\152]\150D8Lu\204\17\241\132\132\148\4\135\195\133\222t6\193|\222l\205\236\248\217[\0200~cS\251\4K\152\5;?\255i+\3]gY\12\182\18j\182%\192xOg{\5\1481b\194%\204\2\205\131!&\198\16\19\17u\220\222\177\143\193\18\21\231\4v\196\157\207\161Oo1DX\30rLL\210:\211\177K\198+^\147\145\226\200\170\209\2246\23P7\31ax\196\0091@\167\128\8\11d\188\226%\1424L\194\144\0\223\252\25\7\213\177~\1\0\215<#\193\213r\130\155.\160i>\230wvkG\147F\26\2\135)|S\182\167\92\133H\152\141\134`n\254\143\134\2492\184\92-\235\249\225v^\4e\255\176\29\20\208\28\247K\239\233\192\18A\17\235Q!\148\150\132\184\214-f\170\7\202Q\29q\204^\199q\139\225\138\21)\239\161%0o\203*/\244\14\201\249h\222\223\227q\199\25\31X\144V\253j0<\173\133h\217\2468\226\28\135\153\26\132\235\156\22\177\228~\235\248)\215\197H_\11\182D\188\240\34\0052\158\176j\4\227\132 \204\159\2237\159p\196\21\9+\210\198'!\229\25\239Z\2478,b\164'\14\186<\144\247W\212\243\252G\213;\191\237\1C\204\210\243B\198w\181Y\130\11\243@9pl\203\252\243\226f\9\9iu\211<\245\230\223O[>x\2089FF\187\192b\216\247\254\183\226=Y\213\163\235<\224*\143$8.\189\171\30n\146\7\202K\155\237\165g\18\239w\238\155s\239\170\0075\159\154q\1\1666\14\252\152\206\159?\171\210\175\171\254\162\150p\215g\228\237^m\1462\209\3\251^89/\253\214\223\5u!W^g\14L\232\166\204\9\155\134\187SK\254\236i\231;er\12\216\137\19V7 lb\16\14M\164\178Q\9\217\127\0230fb\139m\182\209U\238\182\5 \1\18 \1\18 \1\183-\192\220\158\0003y\150\176\145\128M\223vf\250Df6i\234aF\205\219\169\2213\155\240\222\143\27\181\175!C\247:\238\148u{vX\192\149\247=\170U\14\154\18LcQ{\223[Mf\253\29;\235\157Z:\28\215\222\177\131\162\20iZ\213\195u9#/]4\215S\27w\193\27\239\251a\163Ti:\139\180\134\19\239\170\183\181\9\189\11\23\144ux\192\242}Q\132,K\145\245O\140\193v,\232\223\12=\227\1887\248\242\170\198\165W\247x\204[\92\181\2440\141\165l.\235\231V\7\92\247\135`\183\7\234\203\172E\235\232\11\246\139rmLL\140%\174\190G,[Y\224\188\1752\144\183/~\234\246\203\13\6\184\203\156\175Z%\170o\152\2437w\217a\142\225K\12\134\29v\248\154_[\230W,\248\196Gn\184\225\166KD_\141\136\202\1651\23\157\17\242\154\191j\21\146G\28\182\214\210\0g\92\146\22\197\11\194\5\148#=\194\18\241-gd\157\0096+\170\195}\201\247\130\197Pyfx\20\148+}\199%\23\216\206\21\159\29\204\253\171\162\1487\184\1354\0274_V\128\22\188\235\145\208\223\18~l\148\178&\215\138]\149\195\29)\167\92Nz\203]\243\3IQ\178\223J\185\222\16q\192Y\160\249?\249-t\199 |\195\34\223/9\233(\200\226\21q\127a\21\190g\18\182eC\149jc\12\199\189\34>\176\224\159mn\217\248\18\242\189\3C\196s\162F\252gX\142\139\146m\189\1428:\187\154\7\20#Lkb\226\188\193\181~\133g\211\204\135\8\168\191\154r\143d\173\217\144)\140%\222\184\15\152[\206\9-\202\152\198Te\188D\229\182=-w\132\213\17'\237\157o\1780\201\130n\239\254\135K3\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\196\15 ~@\252\128\248\1\241\3\218\182\147\0\9\144\0\9@\252\128\248\1\241\3\226\7\196\15 ~\0\241\3\226\7\16?\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\218\182\147\0\9\144\0\9@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~\0\241\3\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\196\15\136\31\16?\160m;\9\144\0\9\144\0\196\15\136\31\16? ~@\252\128\248\1\241\3\226\7\16?\128\248\1\241\3\226\7\196\15l\175\140\245/\18t\164\213\0ts\145\0\0\0\0IEND\174B`\130",["arrow"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0(\0\0\0(\8\6\0\0\0\140\254\184m\0\0\5/IDATx\156\237\152Ml\19G\20\199\223z\237l\156\205\218N\236\196NP\213\180H\180U\15m)j\161ME\200\133V\149@\244Th\154r\235\189B\148\11\10\9\28 \162\167^\145\130\2\226\208\10\132\233\1\149(\229@8q)T\192\145J\224\136@\192\31I\214\235\143\157\127\245\150\217hI\29\127\4\3\151<\233i\180\235\157\231\223\188\247f\230\205\16\173\203\186\188^Q\234\253\16\128R\229{8\198\20\197i_)\160\7l\165z\225\158\211f\130*u\192\249\228w\220\170\21 AD\194\163\238sS@\149:\224\92\245\179\230r9\191\162(>EQ\148\246\246v/\156\189B\155\2Z\13\208\231\241Z@j\139\251\206\178,-\151\203)\221\221\221e\9T\146\202\207\229f\129\214\2T=`\173\150e\5\167\166\166b\134ah\3\3\0039\34*.--\181\21\139\197rGG\135\197\207\30ua\155\234Q\23N\1\160\2\208\0\24\11\11\11\221\0\222H&\147[u]\127@D\185@ p\227\192\129\3?\1\248\2\192'\166inK\167\211\155\1\188\11\160\15@/\128\24\1280\0\29@+\128\0\0?\15^\166PMa/\173&\203\19\195\231\2439^4MS7\12\163\243\252\249\243\198\246\237\219\183\156<y\242\23\1950~\29\25\25\217\25\12\6C\145H$\152\207\231\163\217l6JD!\34j'\34\157\136\130D\164\201H\248ed\212F@+y\144G\219\6 \154\207\231\217#\239_\190|\249\235x<\158+\22\139\2@\249\202\149+b\199\142\29\206\210\18\14\135o\141\141\141\141\2\248\10@\191i\154\159g2\153\143\235\240h\227\160\178C@\26\234\202\231\243\27\1|8==\253M\34\145X\156\155\155\3\0\134d\177\25t``\192\5\253\231\232\209\163cU@{x\208\0B\210\1-\141\134\221\5\228\142\237\0\186\179\217\236&\0[\174^\189\250mOO\207\226\252\252\188\3X*\149`\2196*\129F\34\145\255\129\202\28}\7\192\155\0\226\0:\228\127h\13Az\0\0136dY\22\27\253tff\230\187D\34\177\228\2\10\241\204\137\229ryUP\246\232\177c\1998\244_\2\248,\155\205n{\250\244\233\7\0006\202\176w\174\132l\0200aY\22\135g\235\245\235\215\191\175\4\232J\13\208[G\142\28\25\0010\8`s:\157\254\232\209\163G\155d\200;d:\181\200\156T\26\5|\15\192\182k\215\174\13W\3\172\7\2120\140\191\15\29:\2443\167\12\128\183\1\188\197i$s\178\181./V\1\252\161\30\192z@UU\189\177\127\255\254\31\1l\146\161\142\0\8\202\201\249j\0W\3\157\153\153\17\187w\239fH\140\142\142\238d\15\166R\169\152\156\213\207\1\214N\200&\136\162(<\232\229\199\190\190>\17\143\199\157w\165R\137\23\237U\183>^\213_\154\8!\28\8Ue\6\194\157;wp\226\196\9\223\228\228$\191\248wppp\226\224\193\131\247x\191\215u=\255\194\128\28\146\181\128\221\189{\23\199\143\31\247\1579s\134w\168\251{\246\236\249\237\194\133\11I\34\226}\157\197\14\135\195\182\167\158l\24\208\233d\219\246\154\193\136\232\193\190}\251.\158={\246O\34\154\229\207ggg\181H$\178\208\214\214\198\149\143\23\16\141\0\186\29xF\1365\128\165\134\134\134.MNNN\17\209\28\255\254\248\241c\132B\161\165\222\222^\147\136\2202\205\174T\142\213\2\132\167e\3eog!\158\241V\2S\20\197\5\155\150`4??_\138\197b\139]]]\156o\5\169EO\221\248\156\247j\1\186\31\10\203\178\132\166iv\161P(\177\167\24\140\195\173\174H~\215c\195\195\195\151N\159>\189\12\246\228\201\147b4\26]\140\197b\150\7\204[}/\159iV\22\179\254Zp\172\154\166\177\145\162m\219\5^\200t]w&\204\237\219\1831>>\190\156cCCC\127x=\198`\134a,E\163Q\215c\222J\187\92O\165]\203\131Nh\133\16l\172\144\201d,\246\218\205\1557\233\212\169S\190\137\137\9\206\189\251{\247\238\189x\238\220\185\1918\138\220\241\225\195\135\197\206\206\206\213\192\220#\128\168\231\8P\11\2089\173\9!\216\184\162i\154\153N\167E\127\127?\135\249\222\174]\187~O&\147\12\150f[\156c\161P\200L$\18\181\192\28\219\245\156M\170\29\154\156\178\92\14\130\203\245\214l6\171\143\143\143oTU\181\245\240\225\195s\129@ CDmrVZ\154\166\21\154\5\182\150cg\139lI\190\11\166R)\255\134\13\27\1889Uj\22X\163\7w\199\147\153L\198\175\170\170\2234M\149\247R)\149\14\237/\12\214\232\213\199J\173v\245!\154\1V\23\160\7\210{G\227\246\225\214\187\176\138W~yT\1\178R?\184\237\203\184~[\151u\161\215,\255\0016k{\155\230\1817G\0\0\0\0IEND\174B`\130",["TracerHearts"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\11gIDATx\218\237\157?l\220\200\21\198\127\218\240\128aGvR\23\149rgwV\169R\238\164T\231\235\214\157\220Y\157\29 @\236N\238\172\206\235\234|U\172\206*u\157\220\201\157\182\92\23\7X\29\9$\0\167pp)8\203\157!g\134C\138+'9\142!c\181\154\229\2518\156\191\239{\239\219\141\223\249\190e\194\8`\0040\2\24\1\140\0\254\232\0\34\199\251\162\246\187\92\23\128\141\223\219L\175\25\134\9@x@\200\245\128\136\26\230E\13\136\172\129\16\195B\208[@T?\2\136\181Z\5 \145\21\28\185\142\22\208\205\199F;\200\234\174\229\208\247\223\28\5K\243{$|R\239=$\231b]\2210\170\25\23\196\220\231\13)\0\143\129\247\0d<\229s\163E\194\199\143\19\252\170\15\8\245/\229\3\219\20@\204W`K\189^pH\1344\250B\184q'\136\200q'e\23\220\130\234u\226\188\168\232\208\2\245q\213\0\16;\159s\14\196\150\1915\7o;\8\233\6P x\201\204\242\209\151j8\218\205\11\163\229\154\1650@h\16\34\11\1989\211\6\132)s\207\221\151\157\215\221\14\165\201X\205'\206N\136\234\132\130\132m\3\194\148\0059Ru\194\213E\132f\190\252\236C`\193\141\246\217M\182\129O\234\179E\189\27G\214\198\146,\180V\152\178P\31n\222\127\249S\154\127\201\158\250\203%\167\234\213\17\187\234\213\5/l\143\1609\21\235\247\243\15\224/.\236Z\253\20\193[\238i\2242^\1\207\213|R\150k\158T\173(\221-\176zF_y\7|\133\202\188\189\196\8\14\184GQu\193\130\148m 5\222\187\199\1g\245\145\212\92\142\155\203\145\185\20\201Z\237\132\152\164v\255\203O\213\199\1965O\200)\200]-\224Zv\218\215\193-K\187\216k\9\179/E\150\1c\155\237\219\150\225\175\198\211v\215j\92#\178\142Y\187)\223J\248\169\241\8\236\181\130v\197\182\238\230\238\130\229\251gd\173\2303\206\15472q^\214\252\231+\5\146\130\23\214\169Z\239\146/T\205\193\206\5R\27\29\146/\204\156+\1\196\204\248\162\213\246l\203\187\20s*J\217\225\196Q\243\1529\1536\13U\15b\227\150^2\29BB\204\166u%\157rCAn\219\208\12s4+/\155Sp\195\212i\222\218\155&\1836\189\252\201\144\228d\220p\200U\245\247+\14\185!\171\214\210\250lz\235G`[\196\0041?\147\2\25?U\139Xa\223On\12\226)\21\218\174h\9\226#\240H3\142};\27\13\212\7\154S\247\169\218G\174VR\219nz\160\0220W\210\242gK\155\251\157\230\135\4\224\218\31\183\172\164\27\131z\203\133\199\185!C\29\20C@\232\176\146n\172\129/\232\228\222\217\24\9\139\17\192\8`\0040\2\24\1\140\0F\0#\128\17\192\8\128\255R\234\182\237\168!oU3\248\92 ,\175\164\229\226\194\250\25\25\2\34\10d\130\132\147\1jc\142\172LQ{\11\136\198\145\219w\222u\241F\178\223\233X\212\188\30q\163a\139\218y_g\140l5= \220\241\3\186\195\165~\217\21\3\180\172\29\27\212\149\157!\147a}\192\230rJ\184\207\01410\231\162r\186\136\6wR\146\190;@\193\156\207\228\20\170^\225\226\92\235\143\160I\219l\242\172\230\9\255\202)\159+\199\211\1387\186\207Q\1417\184\23057N\202\199\203\152\164\138\11y^\145Nf\185\226U\245\140\203\230\127\206\3k\205K^)7e\128\159\176\238\251}kaBV\229\177\214\2\239\241\209\20O\236~b\219T\188\234z)o\188\230\225\13\9\155l\146\240\198[o\1397\164Z\159r\174\5\230\240;P\28\186\187\164\236\147\170\255\241\242\9\219\28\24\166\133o1*\145\198\236{\152\224eyDB\194\163\150Z1\176\175\174*\252\171\161\168\238\127\179\165\249W\23\143\131\234m\177\169]=`9\158\6\174\166;\236\4\214\156\134.FeS\133^v/x\225\223!F6#\16\238nC\34\190\247\142H\134\3\144\148\142\246aKn\0071\1772|E\02174\92\185PW\246\2X\145J\231\131\0038\183s\176\19'gz5\168\249+\23\7;qR\177\191\12\10\224\23\27m[\7 \13Bv\206\229`\230/\153\1876f\19+\15X\162}\29\192\136\135\148\140\215\234\138\22\222h\226 W\202\231u<\8\128\227\218>\160\181\19.\219 \227\134S/)\223V\10\224Tm\202\10;o6qP\242R}\232\220K\202\183\175\1493\206\213\2058\226\240&\173t\2449\179^\173P\1282\159\251\130 \34\7\11*\212%r5\133L{\222}I[\23\181\19U\235\209\204\220\156'\196\158\208\4<!\11\1332\239\10\131l9\27\154\16\146*\2083d\224=\173\2\150\188\230}}\0\141\249./\2464pz\190\0107\239\247\15\172vpi\21\164q\2288\168\232\179\222i\21\172\145\185H\251.\14\10=\2060E\176\239\237\1443\206\213\160\203|\164}8sZ\135 H=\16\202~/\195\205\195\159\254\230\7\240\141H\253\1927\254M\1967~\227_<\160\224\7c\212\255P\153\207\249g\168\249\16'\213r^X^(!\179\204\12\177f\190\0087\31J^\155\193\171\9\130\148mcf8fa\152\15\14\130\15e\207\155\16\244\201\169\156tz\152\15\223\150Km\133(\200\201\201\152\243\17\128\143\204\201\200\251\152\239\22?`\182B9C\92\2\187\10Z\15\243\221\194x\204P\199\130XE\11-C~{\152\239\26GT\143\182,8\0035\223\209\199|\159\16\142\186SR\132\184#\135\141!\1779e{\231\224\244\13b\17Ce!M\6;\235\202\1612\173\24)\155\17\192\8`\0040\2\24\1\140\0\24\227\7\184\203\216\226\187\138\172v\2YGly\167\212\241h-\198Ex\218k4\248\3\176e\159\22\238\1350\212#0\19\199\169\165\142/\131\25,~\131\161[`E\251\235\169\142\177b\206\215\214\7L\175\226\223\21\153{\193\12\152*n\241#\127\181=\134\201\224\227\127\159G\138\158\218c\151]\246\212o\143\216\183\209\215\238 \150.\167\34\221\143\246\179\22oa\166}^\243S3u8\234\145\196.\188\7\177-g\218\231\150-k?\26*\137\189\250\236\5\135\184\152\195 \1\4w\236T=8KX\143\168\2398\212F\0\218Hxg\131\28yS~\235\30\128\216\29\142S\165\206g\204,\158\212\152\25\1536%I\151\2\131\30\188dsA\152\129I\205$a\9\188GrT\3p\202\7[\190\229\10\128\208\0028\18vx\12\192L\11U*\239\234=\243Z\20\153\180d\174\127\224\186\202>\0078R\188a\225^\13\5(\247c\194Tk\194S\174\128\7\218\29\205\152\25\30A\217p\225\165\142\148\191\204\230G\155\212\132\31\4\187L\171'Up\196\22[\28i\239L\217U\243\189}\177\149\202i\153qHA\193a\245\187\180M\199Qc\4\28h\2277\6~4Ft\12\28piM\240\19\141\132\241W\180\166\252E\150X\15\17943\170\239\7\248\213K\143\226Y-\244/(\2251o\165\166n\130\19\31e{\202\223$l\190\10\174Qg\159e\155\134M\147\190o\143\1578\247\238s\1653u\188\133\182[\238Y2\142\157Tm\1\28+V\185-\11\217\255\142\179\5\202\208\133\153\17\176\169\207\2313w(\130'}>\224`\178\242\131\11\149\166o\159\207\207|T<\183\242\1486\179\200O\140\241\144q\236\206 \31J\145i\21\206\185\148\246H+\243+\9\143,\156\19\235+\9\149zR\184\0075\239\138)\165\130\144\242\0014%\162\0006\2486\167\227\213L\150\169}A\206\12X\180\167p\15+\140\166\239\140\18 w\138\161\172\1@\207\20\238!\1\244J\225\30\22@\143\20\238\161\1\220\153B\223\200\25\141\0F\0#\128\17\192\8`\0040\2\24\1\140\0F\0#\128\255\25\242Zt:\27u\168\29\154\252\222?\251\158\190\177\229\194qa{&u\183\218\157\142\231\225\135\244\246\2502\92:^4\146\218\129Z\174\136t\208\214u\145Y/\8[\234\183\233\162\17\181n\181t\233\218\0\152\180\245\210\1607\3?r\198N\163%*\215esE\195[\188\18[o\214\23\26\201\231\213\172n\134n/\243\233\31\178\13\192g.\249D\25\202\172\131\136+\255\34<dWQ\26\11>U\185\250\194\224\14\130\4\147Kw\2373\139\12\240\153\242\24\155\217\247\130\148\3\14,\18\193\175+\149NK\202\139\205W\188\204 8Q\247m+G|\209H8A\204\159\13\162\206,\11\229\228o\178m\22\229\246\210\252\182U\240\20\131\138\188\208\0\2365\168J\26\137\207\11\3\130\3@\169;P:h\241f\146\197\234\174P\173U\180&\197\29jz\165\21\128\137U\232\243-\4$\180\159\144\146\144\144r\18\144(\15o\141\145\34\92\196\165\224 8\165k\153\254\31VR%\2`huL,\147\201\143\193k\233\30\9I\135\252\243\31k_\205`M\255\223\233\148\224\152\6\183V\249\224v\218\210\255c\14:\237'\194\211\255\203\210\152'\162Z\226?\29/\184\11\29\1\151\1439\183\179\231\220\153\8\128\248^{B\233gN\191\3\144I-\231\28\21\162\177\1742\175v\8\142GP(q\243u\1493\191n\185D\178\184E\1665\173+\200\194\167?\176\2200\157\173\241\254=\217\247\178R\0308[\235\3\144\230WiL\26\234QR\233M\15_N\141\205\136\180\247\129\18\225\5\215\131\155\191\230BS!h\253\26\145Tc\206\25D\4\225\137\177\29q\180\0U\232\233P\226\7\212D\16\10\255L\184J\246\206\172*\244}\203T\19A\240\136\231\215\197\15\134\130P\138\231\7JB\181k\241\2473\239\20A\1528\164\220\138\129 L\141C\137\133\252\1598\191\14`\8\8\173\230\221*\28\210\128\240\184\135\34I\198c\223\145\172M\14h\213\25s2r\158\178\232d~\193S\245I\233\15\251\241K@\232A=\9\207\28\218kX4\24^k\34\8\222\192\15\191\143\168\155\248\1}D\16\218% 0N\204\155\173\11\213\145\154t\2e\0\194% \150\16\18\239\185y\170\154>X\133 D\2\162\2387pC\168\155\151C\168\247\215\0297\137\19\194\180\234\247\29\242\240'\29\149\7\150\195r:\140\249n\10\12\190V\176\153\31\92\129\193l\133\27M\131\226\164\250\182\150\162k\172\225\164\243\151\7\173 \252\170T\171.\249\181\175\249\174qDM\5\207\11`\207\255e1\12\172\192`J@|\128Jq\168W\160gt\171\19n\193\185E\2\130\187\148\128H\13\0\127\28\9\136\1\131\253\250G\211\137Q\2b\4\240\127\2\224?\128\24\9\173\158\220\202\149\0\0\0\0IEND\174B`\130",["logo"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0\128\0\0\0\128\8\6\0\0\0\195>a\203\0\0000\199IDATx\218\237}y\184%Uu\239\170\185\234\204\2476=\208\208\12j\131\224\16\13F\209\196$b\02018\139\3D\17\163q \14\132(&Qy\143\232\195!\34\14\136\3\14\136\160\162\6\242\28\226\20\5}1F\197\24\163\18\193\17h\232{\238\25j\222c\237\245\254\232U\157\226p\135\6{\184\200\173\239\171\239t\159\187\171N\213^\191\189\134\223Z{o\11\17a\253\184\231\30\246z\23\172\3`\253X\7\192\250\177\14\128\245c\29\0\235\199:\0\214\143u\0\172\31\235\0X?\214\1\176~\172\3`\253\184\7\28\238z\23\172\249\195Zf\208ZK\156\0\0\30\0<\5\0\174\6\0A\223a\227\212\235\0\184{\8\219Z\230\239Ma[\4\136\250\19\1\192\7\128-\4\4E\1273t\174k\1285,tk\15\219\204\158v\227\4\0\8\1\224p\250\1483\2471\235\0X\219B\183V\209\10Ma[\13\181n\211\200G\0\232\0\1926\250d3\247\194u\0\172=\193\239\137\218\175\133n\0\1287\254\214\2\128y\250\174jh\128#\0  {o\209\223\204:\0\14\172\224\247D\232M\1288\244\169\26\206\156\11\0\191\3\0\15\2\128CH\240\183\1\192\13\141k\30\3\0G\3\192\179\1\224\243\0\144\3@\6\0%\153\132\241\237\30l\189 \228\128\8~\185O\155\132h\26\234{SUU'8\142s\1781\230\222\182m/\0\192\207\0`\7\9\183\3\0\7\145\218?\17\0006\209u\21\0\252'\0\220\4\0\191\166\207\5\0\184|]\3\172\13\193\207\142v \161\227\2057\223\28m\220\184\241\4\199qN\3\128'\3\128\139\136W!\226\171m\219\2546i\5\135\132\28\1\192c\1\224\17\0\240#\0\184\22\0^\5\0\127\13\0_%\237Q\143~\189n\2\246\175\141_N\224VC\240\134\4\4B\136cm\219~\218\150-[\158\227y\222v\165Tj\161u\161\212\242}\173V\235V\10\237|\0Pq\28w\7\131\193\201$\236\251\0\192\5\0\240v\0\216\12\0O\2\128o\3\192\148~G/e\255\215\1p\224\4\239\146P\10\0\240\181\214\143G\196\231Y\150\245$\207\243|\165\212D\8q\14\231\252\146~\191?q}\183\13\0]\178\229}\165\212\25\189^\239e\0p\20\0|\19\0\30\10\0?\1\128\13\4\168\155jm\2108\215\157\192\253\160\238\247D\240\21\217\238\174\148\242\217\0\240\23\158\231\29oY\22(\165\10)\229[|\223\191\8\0v\6A\208\3\128\1\0\196\0\176\161\170\170\179\1\224E\158\231m7\149\209UU\157\2338\206\197\164\21\14\0345\159\147\205\207\27*\191j\0a\29\0\251\208\206\175$xCB\233)\165\158gY\214_\250\190\127,\0@UU\128\136\0313\198\156\31\4\193O\0\160G\2\29\209\136\1279\0\188\220\243\188{S\251k\171\170:\211\247\253\31S[\160\136\0\233\243f\178\253U\131\0Z\215\0\251p\212/\199\2129\228\217g\0\16UU\245\231\136x\182\231y\199\2127\210Z\255\160\170\170\215\5A\240y\215u#\178\225\19\0\144R\202\211m\219~\181\231y\199\2\0(\165\12\34\190\201\255\181\127\158\179\221Q\0\208'\135\176I\244(\0\216I\159U\227\251%5\0 \226\157=\173UN\248->-D\180\233t\232t\17\209CD\31\17\3D\12\17\177\133\136=jgq\206\159\162\148\250\30\34\162R\10\1411\168\148*\149R\231!\226\0\17\221<\207\15F\196\14\34\218\140\177\19\181\214\223\172\219#\34J)o\225\156\255)=G\139\218\1343g@\127{\28}z\141\211\165\231\189\221;\221\21\193\219{p\2546\130aV\248.\157M\193G$\248\8\17AJy\156\214\250\179\136\136\198\24d\140)DD\173\245\183\164\148\199\211}\15B\196\141\4\148c\148R\151WU\133\136\136eY\10\18\254\191L\167\211#\168}\167!\236\128~\191>=\250\238x\250t\27\130w\232\217o\247^w\166\30\192i\196\171+\217\194\230w\2462\127\255mP\249\179\239\231P\152\150fY\214\214Z\191\197\178\172\127u\28\231d\198\1524\198\128\2278\150\214\250\239\29\1999\209\243\188\31\18\155\151\199q\172\170\170z\141\2278\223r]\247T\206y\1979\175\162(\242\165\148\23\222p\195\13'\13\6\131[F\163Q\151T\187\153\177\235M/\223\144\20113\170\127i\198o\15\144_\171\143\230H\8f\212\202r\231R\154\225\238>\234g\213}4\153L\250\244oPJ=M)u\3\34\34cl\247(VJ]\207\24{4\221k\11\141zG)\245\216\218<H)\177(\10QU\21*\165\184\16\226\207\2339\218t\6\141\145\190\92\223\187\136x\228\18\253\191d\223\175D\5[\0\0Y\150m\240}\255\15\1411\29\215u\127\185s\231\206\239m\219\182\1415\156Hw\6m\203e\159\150\2507\222\13G\253\172\147\231\2@\2\0\135j\173\207w]\247\207\16\17\24c\210q\28?\8\2PJ}\204\243\188WQ\187\218\187\31H)\255\206\182\2373]\215\133\178,+\203\178L\20E\158Rj\135\214\250\212(\138\190A^\190ZfD/\213\143\0229\146\11+\142\252;\153\11p\165\148\247E\196\199\219\182\253{\150e\237\4\128\207x\158w-\254\207\13\194F\230i%a\223\29\128\176\146\240k\181\239Q\156]J)\159i\219\246\219\92\215=\1321f\16\177j\181Z\158R\138\3\192\171<\207{\31\0\204\209\181c!\196I\142\227\188\213u\221\163\24c\136\136H\194w\149R\215\149e\249\204~\191\255s\242\242\229\30\8\127\182\255\230\137\5\92\189_\239\132\26\4D\132,\2036K)_\171\148\186Ik\253\11)\229\185\156\243\163\26\237kO4\152qN\188\25\167d9\199\241@\155\137\213T~\139<w;I\146\13R\202\15\144c\135eY\170\178,\21\169\252\27\202\178\252C\186\2540D\236fY\182I)\245\206\170\170\208\24S\1837\181s(\165\252\191\211\233t@\215\244\26\206\222\172\218_\205\164v\246\244}\239\12\0\28z\16@D\136\227xN\8\241V\164CJ\249\25\165\212\201\244\1925\16\2183/\225/\1\4g\149H\194Z#\246>\162\142\237#\34\148e\249\7J\169\31\147\183^\21EQ1\1984\245\197\23\202\178<\12\17\187$|\191,\203?RJ\253\128|\131\170,\203\138\132__\243>\250\189\136\174\187\171\194\135\218\31\217\219\0\168;\166\238\20\23\17!I\146\163\132\16\159\171\129\160\148\250\142\148\242/\234\142\162\135Y*t\153\5\130E\2239\7 \180\92I\248\205\240\174\141\136\150\148\242,\165\148 \225\171\178,+\206\185AD\20B\188\157\222w\0199{m)\229\171\149R\188nO\206\161a\140Ut\205\27\2329\186\139\139\139{\34\252=q\220\247\25\0\156:\206m\170\26!\196\233R\202\197\6\16~\170\181~Y\3\8\179\228E0\19\187\246\26*\216\223C\237\176/\133?\171\242\2218\142\231\149R\151#\34r\206w\143|\165\20J)\149\148\242Lz\246m\136\216g\140\29!\165\252\199\186}Q\20\21}\26\206yE\223\255\21=G\159\250'j\244\205\172\201\220\211wv\246&\0\154\157\228\34\162%\132\184\191\148\242\2253\130\5\206\249v)\229\151\17\17k2CJ\249S!\196\11\26j\169\2150\13\187\181BY\150\191\2079?\169\209.hh\4g\21\191ao\10\191\169\242\219\1368\135\136 2\241\192Z\133\215\182\187(\138Z}\1439\231O\160\235\142@\196H)\245h\165\212\141\205\2464\242+\206\185QJ\25\198\216\11jsJ\1915+|\231.\134\208\214\190\2\192n\0160\198N\20B\156A\127\247i\1488\136\232*\165\222\160\181F\206yUS\153Z\235\127WJ\253iCE\245\9<\17\157NQ\20\199\11!\222\192\24{l\227w\195%|\6g/\240\11\214\30\216\251\1\1\251\201J\169\201\140\10\175\29\183\159\21E\241Pj\127\24\34FR\202\151+\165\1841\6\139\162\208\140\177\154\19\168\132\16F)\165\132\16\167\146\240\231\247\178\240\239\212yW;\204\163\142y*c\236\29\181m\164\14\235 \34\20E\241t\165\212\148\188]\222p\22\175\228\156\31S\219<\210\8-\186\7 \226&\206\249\197\156\243\143dY\182\185\225G4\169M\2477\4\130\181\138\189\175\159\0118\231gk\173Q)\133eY\234\166\240\149R\223\225\156oG\196yD<\24\0177H)\223\223T\249M\225K)Q)%\138\162x:=G-\252\22\253\182\191\132\31\180O\157\224\223D]\6d\251Oa\140]\203\24\187\23\181\27\144J\131<\207\31$\165\252oD\196\162(DY\150\21u\92,\165|\245\142\29;Z$\1289\2N\183\14248\231\231(\165~\173\181~^\227\25Z\203\132\148\206\1570\11\214\30:{\30\231\252\221M\175\189)|!\196\151\139\162\216\138\136\155\17q\3\34\222GJ\249u\210\18\186V\249\141\145\143Zk\2069\127\10=\199\6z\231\246\18\17\146\179\191\152\211\223Dm:\181\189&\16\236TJ\253q\13\2B\183\155\231\249\193\141\142QEQh!D\237(~\171,\203\1357\156\160~s\244)\165\30+\165\204\164\148_`\140\29I\237\34\250\221\213\184\133Y \172\230\236E\244\251!\34\246j\231\1411\166\26\194\172\213\254\149\244~\135 b\143B\194\1595M\196\18j_\212\194O\211\244\160\6\224-\242\252\253\253-\252\223\4\0\205Nl\17\8\158!\1654\140\177?o8{\27\16\177\181\176\176\208\161N\219\221\161\13\27*\164\148\175k\8v\158:f\142\194\204\237R\202\155\148R%9\147u\164\176\220\200qV\201T.'\252\1\34\250y\158\31\172\148\250\230\140\189\223-|\206\249\135\8(\219\16\177S\150\2293\180\2141i9\221\20~Q\20\134\132/9\231Ood\255v\243\9B\136\7+\165Nh\248W\246Z\6\192j x.\141\2367R\1876\189p\15\17\253\218>2\198\234\142\213\156\243Z\27\92#\132\184\127C=\246\9\12N\154\166\27\133\16\255N\170\247\31\25cG \34,,,tfl\231J@pV\11\243\24c\247\150R\254\215\172\240\203\178\212\244\219\239n\144;\29)\229+\148R\149R\234v\246\190!\252J)U\213\14_\154\166\27\233\250\1\229\11\30]\150\229k\27\142\238~\29\253{\19\0^\237\196q\206_N#\251\242F\220\191\145F\180\195\24\187\176\161\9pF\27L\133\16\207\163{\215fd\190V\203B\136/R\187[\133\16\207\168\29\196\219n\187m6S\182T\182\204]F\248s\136\232dYv\127)\229/\150 k4=\239\5\244>\219\16\177'\1528\159\1907\181\127\208P\251\134s\174\171\170\194:\212\163>\232\213\154\141\28\232\171\232\158\206\204\232\135\181\12\128\149\226\231\22!\251\1414b\174-\138\226P\234\244M4\178\29\198\216[\155 \168\181\129\148\18\233\186\247\18'\222\34\13\178\219[\22B\92]\243\12B\136wQ\27\155FV\176\4\16\154g3\204\171\133o\231y\254\187R\202\29M5\222\20\190\16\226\205\164\238\183!\226\92\205\2553\198n\231\236\205^W\20\197+\169\175654\26\8!N\227\156\255\140\170\128\172\31\253\232G\254\129J\153\239\13\6mV\173\182\8\225\151\210h\189^\8\241\0j\187\185\206\1313\198\254a\9\16\152Z\221*\165\254\141s~\236\12x\186\136\24\9!\174j0\142\223n\132\149\189F<=[-\211\180\247\187\133_\20\197\239)\165v6c\246\153\145\255&\250\221C\17q\147\148\242S\179\207=s*\210\34\231\210;ojh3\16B<_\8\161\243<\127p\131\240r\238\206\0\152\5\193\238\0265\206\2495\4\130\157eY\254\17]\179\133:\197\229\156\191\179\233\0194FQ\29g/\16\195Vw\228\198\154@\18B\236.\181RJ\1419\231OCD \143\186\189D\189\92-\2486\145/vQ\20\15UJ\13\137\171\168\133\143\156sE\207\245fD\236\22X\28\130\136\135\212&h\214\211\159}n2sn\150e\155\8h\243\164\25_J\215\159\210\136h\14\136\237\223\27\0X\201\20\212/v\176\148\242g\4\130\156s\254$\186\238`\18h\1929\191d\169N-\138B\19\1S\17_\238\145\19\181\185\230\205\133\16_\174\227t\242\208\207m\240\5]\250l5\136\166N\237X\22Eq\156RjaV\248\245\8f\140\189\1414\202VD<\92)u\237\158\8\159s~\25\141\234\141\164\181\230kB\137\204\201y\141gt\15\228\232\223\27\0X\137XiSa\228C\164\148iUU(\165TB\136\231\204\128\160%\132\184r\185\24\154\10,j{\223n\176n}D\156\227\156\255+\9L\144\0>\222 \148\6\141x\187\155$\201\6D\244\132\16\15\148R\222\218\20~S}s\206\223E\247?\24\17\239%\132\248\246\158\8\1594D\151\252\150\131\232\247\160,\203\215\2093\254Sc\228\251w!\203\183\166\1p\7\16\144:\134\178,O%\167Mk\173\1451\246b\186n+\141\148\129\16\226+\203\128`\183_ \165\188\1866\3EQ\28\130\136=\34\154\254\147\156.\222 \152\14\167\231\153op\18!\231\252h)\229\175g\227\246\198\8\254\0\1g\11\34\222[)\245\221\149\132\223H\8}\143\180\211|\195g\1\193\196\27\8\28?\173\1\216\160\181\157\3\169\254\247\22\0V\170\25\8hD@Q\20u\216$\169\163k\15\249\16\234\172\131\165\148\215-E\168\204\248\5\223\34V\176v\204:\140\177\251H)\127I\142\92\13\130_\228y\254\187\212\209\155\201\139?\188AM\235%l\247\21$\192-t\207\239\1732\242\1811\6\165\148\191\164\156@?\207\243-\196\244\129\16\226-\4\142\162(\138\135\205\208\217\7|\244\239M\0\172d\10\34\34ll\198\216\231I\248u1\197\171\16\209\169\195+\26\157\191\34AV\203\129\128\34\139\251\147I8\12\17\163\162(\30\34\165\28\19)#\169\1786c\140\253\9\34\182\242<?\152s~\221r\194\23B\252\19i\151\205\140\177{\11!\190\187\138\240+)\165QJM\169\198\191M&\227 \202\150^PG*\164\241\160\193^zka\244\239m\0\192\10\185\245\22\34\6Y\150m\18B\252\156\204@\173\9^M\237\15C\196\174\148\242\17R\202XJy\7\130e\6\0047I)\31J\247>\28\17}\206\249I\1872\173Bi\173Q\8\241+!\196\239 bW\8\241\181Y\1296\132\2555\18\222fD<R\9\181\154\2057B\8\173\148R\196\239\135\13sf3\198\222^\11\191,\203\0157\132\31\28\136\132\207\254\4\192l\221\192\172)\176\202\178|\132\148\146\11!T#f~\21\181?\2\17[\148J\214B\136;\16-M\187\171\148Z\160\194\203\136\174u\25c\207'\161N\164\148\199Q\248\245\169Y\129\214\247\160\145~8\217\237mB\136o\174$|\198\216\2380\145XO\159\204\216&D\180\133\16o\171\137*\198\216\127\206TA\249k\193\243\223\151\0X\137 \10\235,\31c\236\204\218\31\224\156\235\134O\224\209\164\134\176\14\155f9\130\166\253\165\200b\194\24;\129@p8\34z\140\177\243\202\178<\13\17\129\151\187R\1863#\191v\220\254\155s~_\18\222\214\229\28\209eb\253\11j\225\231y\190\133F\254[\8TJJ\153eY\246\192\153\196\213\154\26\253\251\10\0\176B\230-j\128\2242\234l\2019\175h\238\220K\168\163\142D\196\136s\254\158\213\1560\226\10\1664\235&$\199p\142\162\143W\205\178vEQT\4\156\29\164!6\34\226\230\154b\222C\225_\133\136m\170\0078\152\152\2057\18\1449\34b\158\231g4\138^\130\1818\250\247%\0\150\139\10\194F\5L\1591\246#r\202\20\149\143\153\178,O\167v\135#\226\128s\254\165\229\34\131\25\129\142i\246\236fD\236\151e\249L\202\196\233f=\158R\10\149R1c\236Q\20}\28\196\24\251\216j\194\175M\0069\1465\155y\8\34:\156\243\215\0190\234\202\223\0154\132\31\174\213\209\191\218\212\176\1895\187f\169\1535\30\0\148J\169\7\1\1927\0161\172\170\10\29\199\177m\219\214UU=+\8\130/\209\234\24\174R\234K\158\231\29\205\24\171,\203\186\221\4U\203\178\160\170*\213j\181<)\229\167}\223\127\150R\234xZ\34\173\167\181F\203\178lc\12\186\174\139\141\251_K\235\242\156\23\4\193\153\156s\189\220z\9\136h|\223\183\1411\183!\226c|\223\191\1411\214\137\162h\7c\236\236(\138\222\2049\151A\16\248R\202\31\4A\240\0073\1476W\154\217s@\143}\185Z8\174p*\0\232x\158w]UUg\251\190o[\150UW\18{\142\227|\148s\254pZC\167\4\128\231i\173\19\215umD\188\221r\167\198\152\170\213jyB\136\31\251\190\255\10\206\2496D\252\136\235\186}\165\20Z\150e#\34:\142c\92\215\181\181\214g\6A\240u\0@\206\249Y{ |t\28\7\1401\162\170\1703|\223\191\9\0zQ\20\221Z\150\229KH\248\218\182mGk\157[\150u:\173\210a\1750Cw\237L\133;\0S\173\252F.\190\223\244\7\138\162\208eYVZk\148R.R\181\237A\136\216\23B\156VU\21r\206o\167\210\165\148FJ9\161\1440\226\156\255\203LZw\183\215^\150\229k\136\229\155\163T\237\146)\221\153\188\190\162\251\189\132|\152#\201\209<\131BM]\135\180y\1587\171\161\214\180\234\223\215>\192\30\249\3D\16\181\17q\1421v=q\243UQ\20U\205\176!\226\2095\147W;ZuY\25\231\92k\173MY\150\207\161\132\203{\151\176\229\205\228\206\0\17\231\203\178\2523J2U\203\9\127\9\143?\164\194\215\160,\203S\136\0030EQH\2\200\135\151HI\175i\225\239/\0\172\20\26\214Q\129S\20\197\241J)V;m\13\142\253\251D\178\28L\142c\237\173\243F\202\22$\147/#'M-\193\239_J\20\239\6\198\216\227\164\148\133\16bI\162i\9\225\127\150\158\241\8Dl\209\245%\205\229\175\219\252W\163\188\189\181\130\215\15\247T\0,\5\2\127\166 \19\136\11h\214\12\214\2\252\18\133v[\16q\27\231\252\135\4\130\207\34\162\167\148z\180\148\178\20BT\13\243P\11\231\243u-\129\148\242\161R\202\5\173\245\146T\243,O\1929\255\17\133\149\135Rd\241\251J\169\9\209\205Z\8Q\17\207\127\28\189\215R^\255\154^\28\227@N\189\246\150\240\7,\198\216\167glx\13\130\15\19\1716\167\152\250c\165\2127hTn\19B\252\188\206\31\208\132\140Z\128\255F5|\155\17\241h!\196O\235\186\253\21\132_)\165\140\148rD<\193&D\220@)\228\29UU\213\215\171\25\158\191\223\152\192\178\230U\255\129\2\192J\166\160C@\216$\132\248EUU\205QZw\246y\212\254`J\7\183\25c_\168\1\211\20\190\16\226zD<\138\132\127h]7\176\28\1590\195\241k\1700\218\157\22\22B\220P\131\167\254\13r^\1611\205-\188\187\168\254\187\178H\212\190\12\13\13\173,\226\1\192\200\182\237\231WU\165\29\199\169s*\142\16\162\242<\239u\156\243\23\0\128n\181Z1\231\252o\1950<\1371\166m\219v\170\1702a\24:J\169\29\0p*-\201Rq\206\223\17\4\193#\234v\203\18\23\150U\249\190\239(\165^G<D\7\0l!\196'}\223\223N3\155\172(\138\28)\229O\1940|\25\0\180\225\127\214\2277\171\172\136\178\230\142\3\177k\216\236\210&\205XY&I\210w]\247\26\173\245\185A\0168\0PY\150e\17Q\4\150e\29\15\0\139\140\177\147]\215\253\27!DeY\150k\1401\190\239\219UU\197Z\235S}\223\191e\23\207#^\31\134\225S\25c\218\178,w\133pX\135a\232\10!>\18E\209E\180\204\10\147R^\26\4\193qt\189\237\186.h\173\153\214\250\12Z\249\211\153Y\138u\181\229[\214\214\177\6V\223r\151\160\138\251T'\240\185\230zy\140\177\31\144Z>FJ\185\160\1482EQ\152\198\12\28\1989?\153(\222\1\165\154W\170\224\157\165y\191I6\2550\1388>9\19V\214\156\192K\27\211\186\163\187\163\234\223\31T\240]\161\138\235\173Q\92\0\168\202\178\156s]\247_]\215=\188\170\170\169\231y\143\1\128\159\8!\190J*\189\2\0\219\182mt\28\7\148R\207\141\162\232\11\0`I)O\178m\2512c\140\169\170\202\182,k\201\181\10\1411&\138\34[k\253+\207\243\30G\163:\21B\188)\8\130\151\214\154\3\17u\20E.\231\252\1780\12\159K\139>\201%\214\2363w\155\209\15\7v\227H\92\193/\168\0\192o\181Z\183\25c^\136\136\172\170\170W\3\192u\140\177\183\214\246\156\132o|\223\183\181\214/\139\162\232\179\0\224q\206\31lY\214\251\1401\160\181^I\248\232\186\174\165\181.\170\170z>\173\172\149q\206\207\14\130\224\165\156\243Z\248U\20E\174\16\226\191\1940|\5-\221V\221\201\149\187\214\230Zx\7x\203\152\213\182A\243\0@r\206\31\30\134\2255\140\177g\6Ap\185\148R\27c\28\219\182\1710\12]\198\216\223FQ\244.Z\130}\163eY_\176m\251\16\206\185\177m\219^\142\227'\2408R\202\231\135a\248O\0`\202\178<\173\213j\189\155R\2126\0\128\235\186\8\0\133\214\250Q\173V\235\199\176k\151\14\213p^\215l\178g-k\128=9*\0h\133ax\13\0\28\2378\206\187\180\214h\140\177-\203\170\1940t9\231\231GQ\244N\198\216\28\0x\198\152\203<\207;D\8Q-'\252\218\227\15\195\208\145R\190!\12\195\171\0\0\24c'z\158\247\14\206\185\161\223\176l\219\174|\223\183\149R\175l\181Z?\204\243\188\215X\135\127\165\1331a\29\0w\222\28,\165!4\0\1808\231\151\248\190?\175\1482\245\162\138\140\177w\135a\248F\0008(\138\162R\8\241\2540\12\31X\150\165\158M\27\207z\252d\207\175\8\195\240B\0p9\231\199\185\174{\9\34\218\198\24\176,\203\170#\3\198\216E\237v\251C\0\208\234t:r\133~\179\214\1p\215M\193\29\142$I\92\0\136\139\162\248\2510\12\31N\130E\178\199\31\138\162\2325\0\176\17\0&\140\1777\7Ap\34\181Y6\220\163\244\177+\132\248\127a\24\190\26\0,\165\212\189\28\199\185\204\182\237\142R\10m\219\182\235v\156\243\255\23E\209\217\140\177\223\23B\92\12\0z:\157.e\190\238\158\199\26Y\140\249\14+t\209\236`\200\178\236\25\1662u(')\172\171g\255\28\142\136\237<\207\207m\172\198\133\203\157EQhc\12\10!~F\19O7p\206\143\169Y\190\154%\204\243\188\162T\239-\245\26@\140\177\239S\1557-\179\184\211\221\130\251?\208T\240\158r\1\29\250\247}\132\16#!\132)\138\162\230\2\174\166\204\219a\148\34>\131*puQ\20f\5\225WRJ\20BL\202\178|$e\7\143\224\156\127\135r\249\154\218\25\206y%\165\20\140\177\199Q\189B\205\7p\202\5\156\242\219\194\3\216kL\253[M\179T\150\229\135}\223\223 \165\148\173V\203\23B|1\12\1953`\215\14Z)\231\252\17\142\227\92\164\1482Zk\187\142jfOc\12\146?\168\16\241\133Q\20\253\23\0\132\140\177\247\5A\240{EQh\203\178\28D\4\203\178\170 \8l\165\2129a\24~\185,\203\191\15\195\240\0254\11\200\211Z\163\2278\23\11!\142\238\247\251%E*\203m\229n\173\251\0w\174^\176\222`)\207\243\252\141\173V\235\15\138\162\224\157N'`\140}-\8\130\211`\215\158\184BJy\184m\219\151Z\150\21)\165\192\182mk\149p\207VJ\157\21\4\193W\137+x[\20E\143%\225\187M\231\176(\138\247\182Z\173K`\215n\156\167\27c\192\24c\217\182mK)\141\239\251\27\1401\31!\26\24\225\127\246\6\178W\0\195:\0Vp\250\234\142\242\0 -\203\242\201\173V\235\175\203\178\20\237v;\20B|Sk\253\172F\221^h\140\249\152\239\251[V\11\247l\219\174\162(r8\231\231\181Z\173\203\1\192a\140\253\2390\12\159\213t\24\17Q\183\219m\1511\246\149v\187}\14\236\218\138-\247}\255\5Zk\238y\158e\140A\199q\156\162(t\20E\199\23E\241f\0\200\146$\241V\16\250:\0\150\17\254lg9\0\1929\231G\216\182\253~!\132n\181Z\1\231\252\223\148R\167t\187]C\0\225eY~(\12\195\251\231y\174\1\192YF\237\1311\166\30\209\239i\181Z\239\128]\170\229\236(\138^B\14\161\139\136PUU\213j\181\92\198\216\245Q\20\157.\1328\1321v&\0\216\174\235\254\171\214\250\21T\184ZQ\225\170[\20\133n\181Z\127\153\231\249i\253~\127J\128\177\150\208\2k\154o\177\15\144\234\159\253\191\189s\231N\11\0\176\170\170\143\184\174\1871\8\2\151s\254\157\170\170\158\218\233t\4\236\218*}\146\231\249\5\173V\2351Y\150i\216\181\167\238r\14\142\238t:nQ\20\31o\183\219\255\27\0tQ\20/l\183\219\127K5\135\14\0@UU&\8\2G\8\177\232\186\238s\0 VJ]\24E\209yy\158\159\6\0N\171\213\250xQ\20oj\181Z.\34V\20N\218B\8\227y\222\187\133\16\199\194\174\234\229\187\159?\176F6c\232P\200w~=\175\174,\203\239\209\34J}Z{\223\207\178\236\127!\34fY\166\178,\195\229\2064M\235\172\221\231\168\158\176\155\166\233\139\168\142O\167ij\178,\195$I\12\21\151\178<\207O\166g\248`\157\129\20BH\250~\14\17\7i\154^\129\136\152\166\169\202\243\28\2114\213\198\24\204\243\252\187\20\18vgV\252^/\10\221\211\149D\138\162x\130\16\162\162\206\191\142\138@\187\181\240\147$y\190\214\26\243<\223-\192\165\206$I\234\18\240\1755v\2348U\8!\203\178\172\146$\217-|\170\2353i\154\190\128\132\127^\13\176$I*!\0042\198n\163E\174\14B\196MEQ\92\131\136\152$\137j\254^\150e\0237VI]i\237\223{d\24\184\1567\236\0\128\224\156\31\1\0\239\247}\223.\203\242\251\136\248\4\160\141\146\163(Z,\138\226QA\16\92$\132X-\220\211\189^\207-\203\242\223,\203z!\0L\179,;\193\243\188\15TU\229)\165\192\178,\203\24S\239\209\227\8!\254\174\219\237^R\150\229\139\131 x]m\30,\203\178\25cU\16\4[\148R\31$\27\15\182m?\1591v}\187\221v\171\170\170,\203r\179,\211\237v\251\197i\154\158\14\187\246\249]\201\31XS\166`\127e\3W\202\250\233\162(\190\216n\183O\200\243\252:\219\182\159\216j\181\18\2165-,-\138\226\222\142\227|\217\178\172\141\171d\247t\175\215s\25c\223\179m\251\180 \8n\203\243\252x\207\243\174\4\128\193\204\181\186\219\237\186Y\150\189\181\219\237\190:\203\178\167\6Ap\133\214\218SJY\205\144\178\190/\249\18/\5\0_J\185\213\24\243\207\182moa\140\25\203\178,\207\243\208\182\237\92)\245\200N\167s\253L\198\240\03095l\181\209\239\2\0K\146\228\239\219\237\246\9EQ|\215\178\172'\180Z\173\152\242\237\5cl\206\182\237\143{\158\183\145s\190l\184\215\24\249\255a\219\246s\130 \184\1411\246 \215u?fY\214\1281fl\219\174\213\175\238v\187n\158\231\239\237v\187\127#\132x\188\231y\151j\173\253\154O\184]\197\140e\185i\154\234v\187\253\236<\207_\9\0\220\247\253\155\181\214\167\34b\230\251\190e\140\1!\4\184\174\219\3\128Ka\215\14j\166\161\1lX~\191\225{L\20\208|i\15\0\138,\203\158\220\239\247\207)\138\226;\136\248\132v\187\29\19\203'\1\192\170\170\234\178(\138\238\155\231\249n\166n)\181\223\239\247]\198\216\247\171\170:-\8\130[\203\178<\198\178\172+\28\199\217\196\24\171\154\194\239\245zn\158\231\31\237t:\127\11\187\234\254\176\169\13g5b\189\5K\150e\149\239\251\231\166i\250$\0000\157N\231?\164\148gX\150Uy\158\135\150eYy\158\235N\167\243\160$I\222\9\187*\139\220e\132\15\247\20\0,\133t\23\0\248p8\188\183\239\251\159`\140}\207\24sr\167\211II\248\134\192qq\167\211\249\195$I\150\205\238!\162\238\247\251nQ\20\223\179m\251\212n\183{kQ\20\247\1\128O\184\174{hQ\20\187g\0197\218^\217\233t^B\130\247\131 \248\6\237\251\199|\223\191\195\228S\170\29\176\170\170\178\181\214\232\251\254E\140\177\7\0\128\215\237v\191\172\148z\177\239\251\182\2278\6\0\1564Mu\191\223\127^\146$/\1\128$\142c\31\150\223J\215\186\167h\128\221\29p\227\1417\34\0008\157N\231\159\17\241\191\165\148'v\187\221\12v\149W\0039n\255\167\219\237>s%\225\215#\191(\138o\187\174{j\16\4;\165\148\135Y\150\245\241 \8\142\204\243\188\170K\192k\225\231y~u\187\221~N\158\231GJ)?$\132\232\1@\187\215\235}C)\245\28\219\182\165\235\186\1501\198,\193(ZRJ\180m\187\139\136\151\10!\230\1\160\219\237v?\206\24;\187\213j9\182m\27Z\129\212\4A\240\1824M\143\31\12\6\217\10\252\192\0017\5\246~\30\253\206\246\237\219E\146$WZ\150\1659\231\127L\9\1496=\203(\142\227\179:\157\206Yi\154.K\244\24c\244`0p\139\162\248\186\2278\167\6A0\202\178\236\16\173\245\199\131 8*M\211\1706\0255P\242<\191\170\211\233<\131s\190\21\0.\247}\255)J\169\139\169\224d\208\237v\255Y\8\241<\199qt\13\130;T\208Z\150]\20E\21\134\225\17J\169KI[m\232\245z\23gYvn\167\211q\0\0\9(\145\2278\31\205\178l\158\156Aw\5\130\200\250m\214\0M\187\207\146$y\157eY\247\229\156?|0\0240\0h\229y\238\0\192x:\157\158\22E\209[\242<\223\205\212-\165\246\7\131\129\155\231\249\231l\219>=\12\195$\203\178\205\182m\127\34\12\195\251\165iz\187\145O@\249d\167\211\2493)\229\209\198\152\171\163(\250\1578\142E\167\211\249\1634M/\2\1281clc\191\223\191Zk\253<\215u\181\235\186\2462\154\192I\211Tw:\157\135\229y~\17\0$\140\177M\253~\255-Y\150\189\185\223\239;\142\227`Q\20\186\221no7\198|\16\0\196*&\224\192i\129\253A\252\252\242\151\191\12i\195\132\167\196q\252m\202\163\7\1368G\235\255zq\28\159\200\24cY\150U\147\201\196\196q\140\205s:\157\154\233t\170\137\137\187\156\166lm\224\156\31U\20\197\15\170\170\194\233t\170\234\182q\28+j\251\145\186\190 \203\178W\34\34\198q,\155m\2268\254\7\34l\142@\1960\203\178g\149e)\242<\199\201dR\205>\11\253\134\34B\232\1574k\248\8D\12\2278\190\128\238\169\166\211\169DD\156N\167\231\237\193\252A\27\127K\215\8\242\17\17\166\211\233\131\2268\254GZE\211#\198l\3\34\6q\28\255^Y\150\227\162(p<\30W\211\233\20\155\231x<6\211\233\1802\198`\154\166\239\170\215\246\225\156\31\149e\217\15\170\170\194\201d\162\2268\198\201d\210\4\202\187\137E\220@\139Ayq\28\159\163\181\1988\142\171\201dR%I\162\8<\127E\203\204\29\137\136a\154\166O-\203\178(\138\2'\147\137\158}\166\233t\138q\28\171\170\1700\142\227\191i\172k\20\196q\252\142\26hq\28+\2069\142F\163\167\205,\30\177&\168\226}E\0045\189^=\26\141\182z\158w\150\16\226m\1556m\26\145\205w\0\128\165i\186\205q\156\175\184\174{\24m\161\238\2048{\198u];\12C\16B\188\190\219\237\190\11\0<!\196\188\214\250Sa\24> MSm\219\182K\211\199\176\219\237\218y\158\191\177\215\235\189\158\8%l\196\229\211$I^\26\4\193EJ)PJU\158\231\129\231y\182\148\242\185\189^\239\147\156\243C\1950\188-M\211Gy\158w\185eYseYV\179\243\10\235\165g\130 p\24c/\28\12\6\1513\1986EQ\1803I\1467\247\251\253WL\167S\229\251\190cYV\2029\127\228\252\252\252\245\163\209\168u\208A\7I\184\227\252H\216\223$\209\190\0\192\237\156\156\233t\218\177,\235\20\207\243>\223n\183\23`\215\132K\135b\253~\150e_\142\162\232v\182\187!\252*\12C\7\0\164\148\242/\7\131\193'\1 \200\178l\163m\219\159\10\195\240\216\134\240\141\231y\182\239\251 \1328\171\215\235]\152$\201|\191\223\175\26\157[\135\161\211\201d\242\2040\12?bYVX\150\165\246}\223q]Wr\206\159677\247\21\206\249\2140\12\23\178,;\206u\221O\184\174{\8\241\17\238\2043\162\231y\2328N%\165|\214`0\248\34\0\28\4\0;\147$9\191\223\239\255\213t:\149\237v\219\23B\252\216\24\243\200~\191\207\8\140\21\220q~\228~\5\129\189\15\157>\11\0\208q\156c|\223\255B\187\221\222I\194\175K\189\253,\203>\221\233t\238\151e\153^bt\233n\183\235X\1505\212Z?u0\24\92\9\0\254t:=\216\182\237\171\130 h\10\191\138\162\200v]\151s\206Om\8_\209o5'p\200$I\230\230\231\231?)\165<\9\0\134\253~\223UJ)cL\16\4\193\21Y\150=,\12\195\219\24c\155\186\221\238\127TU\245x\165\212O\250\253\190\139\136z6<\212Z\1311\198\243}\255\210$I\30AN\229\150~\191\255\1544M\207\31\12\6~Q\20\178\221n\223\15\0>BN\225r\21Dw\235\92\192R|\191E\29\0314\0WeY\246\153n\183{\226t:\189\195\168\170\189\247\178,\127\4\0\167\183\219\237_\1\0$Ir/\215u?\237\251\254\225Y\150U\142\2278\198\24\221\237v]\165\212N!\196\179\7\131\1935$|\185\196\200j>\163\15\0\241x<>&\138\162O\182Z\173\7\140\199c\217j\181|D\92TJ=\190\223\239\255\136T\250\14816o\140\185\180\221n\255Q\28\199\26\17\157\230\1483c\140\9\195\208\6\128\177\214\250\137\189^\239\135\176k\254\224\173I\146\188\166\211\233\188!\207s\217\235\245\2528\142\255ann\238UD|\169\21r\5xw\210\0+\21B\248\227\241\184\6\3O\211\244\210\165\132\143\187\208X\205\205\205\185EQ|\222\182\237?m\183\219\183\16`\142\245}\255\255z\158wx\150e\149m\219\1421F\207\205\205\185R\202\31\20E\241\168\193`p-\0\204\245\251}\1\183\159\179?;y\211\0\128\152N\167\253\13\0276\220\16\199\241\9y\158\127v\195\134\13>cLY\150\181\209\247\253\171\243<\223\30E\209\144\178\146\137\214\250\169Y\150}l0\24\184\150e\1611\6\27\154\192\166\242\180\13\174\235~&I\146\251\194\174\185\134[\251\253\254\249y\158\191<\8\2?\203\178\170\211\233\252u\28\199/\164\140\167\183\204\232\223/\26aoi\128Y\129\2193\25\191\186h2O\146\228C\253~\255\185\147\201D\219\182\237\18\193\2\198\152\202u]'\138\34\144R^\208n\183\207#\147\17'I\242H\207\243\174\176m{\174,\203zF\176\25\12\6N\158\231W%I\242\194C\0149$%\231R.cW\151\3\171\7\0\234\154k\174\209\15y\200C\222\16\134\2259Y\150a\16\4\22\34\222d\1409\169\219\237\254\28\0006\144\234.\178,;\199\247\253\255\165\148\2)ee\219\182\211|\143v\187\237h\173oVJ=q0\24\220H9\135[\146$9\213\243\188\15\2@\128\136Bk\253\132~\191\255\21zO\185\204\2327k\29\0K\177ZM\0008t\166q\28_<\24\12^4\153LfG\190n\183\219\174\214:7\198\188\178\219\237^\14\0\155\0`\152$\201\147=\207\251\16\173\1h,\203B\207\243\28r\246\222\216\235\245\206%\243\226\146:]\206\179\6X\186\30\209\162\231\179\0 \159L&\207\14\195\240=\150e\13\136\7\250\149\16\226\228\249\249\249Z\144\6\0\198I\146\156\226y\222{\92\215\157\155u\14\1411U\167\211q\180\2147)\165\1584\24\12n \0\221\146$\201c\29\199\185\162\213j\205\231y\190\168\181~\212\252\252\252O\168\228M\237oS`\239'\225'q\28\191c0\24\188\168\169\246i\249\151jnn\206\213Z\255\196\24\2438\226\2147\147\23\253\231\158\231]^UU-|\211\237v\29\199q\166\156\243g\245z\189\2156hd5\163\226\151\178\171\6\238\184\132\171!G\177\2\128\222\252\252\252\1999\231\1434\198\252{\16\4`\219\246\17\190\239\127~:\157\30\3\0\139y\158[y\158\31\212\239\247?\131\136\143\214Z\127\127~~\222E\196\138L\0248\142\227\228y^\185\174{\152\231y\159M\146\228X\0\0242\198\14\237\247\251_\181,\2351EQ\252\172\215\235mt\28\231\211\195\225p3i\23\231N\164\211\0158\19h\173\176AD\132\136\157\201d\210GD\152L&\23\24cp2\153\168\241x\140\147\201\4G\163Q5\157NQk\141i\154~\130\22}\26\208F\147A\146$\231\9!p:\157\154\209h\164\199\227qe\140\193,\203\1903\153L\30\208(\191jN\207\242\151a\216V\219C\184\185\175`\23\17\237\29;v\180\242<\191 \2032$\2\234\150\209h\244\176\198.\160\27\17\177\149$\201\134,\203.QJa\154\1668\26\141\244d2\169\223Q\151e\137i\154\238\28\143\199\191O\213\196\135\34\162_\150\229aI\146|\131\152\194o\208N\234Acc\236\253B\16\237\237\141\162\130\1982/=D\132\241x|\129\214\26G\163\145Z\92\92\196\209h\132\139\139\139\138:\134\17\3\23\17\181\187\17\17\187q\28\127Pk\141\227\241X\15\135C\149$\9r\2061I\146\139h#*\151\230\14F\13Vm\185\229\216gw\16_\234\217g\129P\131\10\146$yB\154\166?'fq2\157NOh\236\0\190\129@\232$I\242\252<\207\167B\8\92\92\92T\139\139\139f<\30\227p8\212y\158c\150e\1478\142\31K\191\187\21\17[\139\139\139\2218\142?J\172\225g\232\217\194\153M\165\246\233\92\195}%\252.\209\191\23\214\194\31\141F8\28\14\205\226\226b\165\181\198$I~\152\166\233#\233\218m\136\216-\138\226\1444M\191TU\21\142F#\185\184\184\168\164\148\152e\2170\142\227g7\182^\233\206\204\201\243\238d\135Y+l*\237\207\204Q\132\157;wn\158L&\31\172\170\10\243<\199\225pXo\2528G\249\140\131\16\209\202\178\236\254i\154\254\139\214\26'\147\9...\234\241x\140\139\139\139:MSL\211\148\197q\252,\186\182\222\255\208\154L&\175%\16|p\149m\229\172\3\13\128=\17~\27\17\173\233t\250\30\18\164Z\92\92\196\225p\168\147$\193\178,1I\146\247\210\174\154m\170\250\245\134\195\225\239&I\242c\165\20\14\135C>\153Lj\243\240\1338\142\239\211H\166\180gF\189\247\27t\212\158j\3\143v%}b\158\2317\144\218\254\235\198\158\0\3\2027\132\148G8'M\211B\8\129\195\225P/..\154\225pXM\167S\204\178\12\167\211\233Y\164]6\212\219\203\141\199\227S\202\1784\148G\168A\176\207M\193^\217\31\176\30-d\199\2208\142?\172\181\198\197\197E5\28\14\171\225p\168\165\148\152$\201-q\28?\147\174\221H;nX\211\233\244\169i\154N\242<\199\133\133\5N\234>K\146\228\149_\255\250\215]D\244\201\159\136\150I\164\252&\163\196Z\1937\152]\205\20~\254\243\159\247\179,;\159s\142i\154~\244\202+\175\172\219\15\8\160\3\210~\191\155\166\233W\164\148\24\1991.,,\232\225pX\141F\163J\8\129q\28_X\207\137\160\193\0\195\225\240\193I\146\236\156L&oBD\184\233\166\155\162}\173\5\246\134\240\131\198t\238(\142\227Ok\173q8\28\170\225p\168\2268\174\237\247'\166\211\233\145\136\232\145\1957G\217\185\215\166i\138\227\241\184Z\92\92D\165\20&I\242\149\157;w>\1761\194:{q\212\223\21\179\224!\162O\0\247\200\177}`Q\20\215\198q\252\237\225p\184\189\241\172]z7\31\17\2538\142_\156$\201\173J)$M\168\134\195\161\166\140\228\231\178,\219L5\135\155\16\209\218\177c\199A\139\139\139\223\28\141F\175ml.\189\207\180\192o,|r\202\1568\142\231\2278\254\170\214\26\23\22\22\196p8\172\148R\24\199\241\142$I\158C\215\245H\248~\158\231[\146$\249\20\231\28\135\195\161\230\156c\28\199\1638\142\207l\188po\9G\207\219\135\163b)mp\7\211@@\0R\227\167/..~\137\210\189\246\140\19\220\163\189\139\182%IrQ\28\199\138\204B\181\176\176 \132\16\152\166\233\1277\162\139yzOk<\30\191}qq\177^\135\216\219WZ`5\34\200Z\129<\169\249\244l\231\206\157GFQ\244\1530\12\31\156$\9\143\162(\180m\27\180\214\151\26c\206\157\155\155\187\1532d\8\0\139\211\233\244\145\150e\189?\8\130\251J)\193\182m@\196\203\17\241\245\253~\255\23\0\208\25\14\135\176i\211&\13+/\197\182\1752g\203\205\240\181f&\181\0\0\136\241x\220C\196Sm\219\142-\203\250\231\185\1859\209\224X<\138\241y\154\166\15C\196\191s\28\231\9\142\227@\154\166*\12C\207\178\172Rk}\246\252\252\252{i>\129\11\0\217h4:\213\182\237\201\252\252\252W\174\187\238:\251\184\227\142\171\246\250;\223E\7\169V\2510\26\141\30\154$\201\175\2114\197\133\133\5M\163\254\199\147\201\228\137t\143\14\133x-\10\223\206\142\227\184\168w\243\136\227\248\186\241x\252\248\26\233\163\209\168\183\132\135\239\225\254\223q\203ZA#45CPW\243\12\135\195\131\169\218\169\233\24G\141\213OmD\180\146$9)\142\227\175\23E\129Y\150\225p84EQ\224t:\189\236\214[o\221\216(\28\1298\142\239M}\231\236\139\234\161\1494\192r\163\191\230\245\203\241x\252t\215u?\8\0=ZC\183\176,\235m\136xa\191\223\143\137\254D\162N\239\133\136\23t\187\221'!\34\228y~\139m\219\255\144\231\249\7\182n\221ZRf\172\162\19\14\192\168\223\147\244\246J\127\179\137\207\183\27\218a9\2029\3\0007M\211\147\16\241\149\150e\157\224\186.x\158\7eY\254\180\170\170W\206\207\207\127\1454l3\23\176\247k\6\238\164\221\143\26!\209k\166\211\169\161Q\140q\28\127\186\193\208u\137\212\9\200a:m:\157.\34\34\142\199\227I\28\199oZ\92\92\220Z\135;\180uL\176\140\157_K\251\236-\165\21\150\211\16K\133\148A\131_h\2153\166\2278\254\1478\142?5\30\143\11Z\179\24\199\227\241\187~\253\235_\2075\28A\127_\244\197\157\241\134#D\132\235\175\191\190;\26\141.\163\5\155p2\153\252\251d29\153\174u\137\20\169\137\160#\198\227\241U\0207\203\241x\252\174\225pxT\195\177Y\206\187_\138\202]kS\171\173U\0\177\28\16\252\25\222d\183C\153e\217\3F\163\209\155F\163\209/\169\207\198\147\201\228\207\26\191Y\155\195\253\10\128\218\158\193M7\221\244\128\233t\250\19\26\2017\140\199\227\191\168+~\17qP/\237\134\136\238x<~U\28\199\21\133x\23\141F\163cj\196\211\136\15\27\0292+x\7\239f\203\173\173\2\10g\25~\161\185\185\246n L\167\211\193h4z\250d2\249B\28\199*\142\227o\141F\163?Y\226w\246\137\15`7\236\151K\30,\140F\163\151\182\219\237\139h\187\244\243=\207\187\132\150F\169k\252\18\0\1288\142\159bY\214\249\150e\29ZU\213\251\164\148\23m\222\188\249\23t\207\230\230\10\203m\172p\183\218p\225N\250\14\214*\159u\253D]\208\2\227\241\248\208 \8NA\196G\9!~\169\181\190\34\203\178\31l\223\190]\237\141Z\129\229\0\176{\26\245-\183\220rh\183\219}\191m\219\127\128\136o/\138\226\221\7\31|\240b#\7_P\185\214\159\0\192Y\150e\29fY\214\229\0pI\183\219\29\209}Z\176\250\142\26\191-\130\1913a\229J\0\177\169\15D\253\199\241x|\172\214\250h\215u\191\187a\195\134\29{\163\159\150\2@\189\3\6,,,\188\200\247\253\23\187\174\251\181\162(\222\188e\203\150a\195\203U\0\16\13\135\195?t\28\231)\142\227t]\215\189\186\211\233\92E\249u\251\214[o\13\183n\221Z-Q\152\1293\158-\28\136\146\2325\166\21\150\1414n\188\241F{\251\246\237\21\252\207\34\213\187\139n\247IE\208p8|\16\34\158jY\22w\28\231}\13\180E\0`\22\23\23\231\1411\247\179m\251Xc\140\244<\239\155\243\243\243?\174\137\143\155o\190\217\221\182m[\181D\8\179\210\191\127\155\5\191\167\161\229R\0X\170\160\181\218[\253u\7\0,,,<\217\178\172\174\231y\215\206\205\205\221D_\7\181\10\207\178l^\8q\191\170\170&R\202\27\183m\219\198\26m\160\17\199\175$\244{\170\224\239,\207\0\251\186\207\14\244\134\17\235\199\1>\236\245.X\7\192\250\177\14\128\245c\29\0\235\199:\0\214\143u\0\172\31\235\0X?\214\1\176~\172\3`\253X\7\192\250q\0158\254??zE\137\132\148\129\199\0\0\0\0IEND\174B`\130",["TracerFrost"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\21IIDATx\218\237\157=l\227\216v\199\127\227\168\184\4R\144\197\3\204n\217\4\144\129\20Rgm\245\180\157\220\217\11\4\176\6\8\1762\16 \154\206\222\202Z \192h\170\216\221(\213h\171\149\139\135\216\157\213\173\182\147;\169\179\138\20z\29]\4 ;\222b\128I\193\163+\146\162d\201#\205C\18k`\143\172\15\222s\207=\247\220\243\249\231\155/l\252P\128B\161p(Rb\204\132\0\141F\3z\179\139\237\2417~\188\18\240J\192+\1\175\4\188\18P\200\209\243y\15\253m8\160V\28@j\247\28PK\137\208\242\142\222%\1*\241\147$C\239v\17\0109\231<X\137W=\158\8\208(\249Y\223fX\139\236\189\133\149\246\24p\137-\255\254\157.\135\9\9Pk\12\157\148\151geg/3{\139:\30\138:.\14U4\30e\172\196e\213\218<\152\127C\173+\3\22\138!\154\26\17\3\20\167\132\180\240\229\2\207/A\252\254\156P-\191\215\92\130\152\11eJxh\20\10M\145*\142\204A\1739\239\217\236\21vB\180\213*\2\226\143\196\140\238sM\29W.\241\142\14\19\28\225\206s\154\34i\174z\140\228\138\17168\127\247o\241B(\10X\252=\255\194g4\138\1M\254\129\191\240\0258\197\230\31q\153\0\159\249,KW\160\128\197\159py\226\191y\195g\10|\150+\149\249'&\2523\127\194\225\191@\222\139\191\245y\2496<\166\2015\231\12\8\137p(\163\0\23\143!\21\30\185]c\219\197[x\138M\27\139\10\29\217\210si\200HE\146\128S\92\142qq\241\177\176\241\233\2\30M\238\240\184Yc\248\248\255\18\208\165\139O#\163\210\230D\232<\2~e\31\240\185\147\149\244)2f\194\7J\156\16\174$\192\226;\198\242\215\19\191\241\150\30U,n\229\155\22\17\10\189\184\147\222|\153Qn\227\160pe\240s:@\147.Oh\34B\180x?I\145\139=\163\34\0307\216\2449a@\0\20i\19\162P\0923LxL\145<KxP{Faj\34 \160H\147\143\242\177\144\14Mjhy7\255q\131\166M\25\139)E,,\158\248\128\135\226\1401\22\138K\138\216|\148\157\148\218\15{\153SO\0190`b\2165d\194\200\208\189L\165<\0U~\34\194\150\1417\21\9\138\213\155\139\143\194\227\19\131\172F\216K\13\31\161)\211\198\231\6\13\140\241iRY9\127\168\160\168S\167L\135\162Y\30\155\177\232\0\155\0\135.\30.\221\229\154P\11\163GLQ\12\8\240\233\18rO\143(1\255E.\12\233\0030\2\142\168e\14w\1971G\220\2\129\8x\174\30\152o\145\7\26<\153\247\175\137R\236\207_\4\143s\166\140\169c\211\161FK\244\129\162J\29\128\22c\34N\216g\154\254\234\155/\171\13\18\157\248\153[F\217\248\128N\233\130\22\251\12\1680\161\2\244\232S\164\142O\139Pv\20syz\243e}\147L/\13P\232\148\5\0005N\0\159.S#\192\135\248<,\0062\10k\219\191\171\14\213}9)\226GU\228@\167\216=H\237\34\157\191\11\150\15\190\218\14\8\169rI\17h\208\165\206\13S\238\153\210}\222\30(|\133\253o\153m8\164C\137\22\16\209b\138\226\1486\224\211\161G\159\10%<\174e\183\172$\224%\143\18\167\132x\192\189\28Y\26\11\13\244\25\240\145:C>\136\26\222\137k\230\226\1608\225\150\155\204biB\250\248\148\248\14\139\6\205]p\224\4\31\184\0\92B\179\230\243\249N\185\161D\7\232\210\217.\7b\245|K\135)\26\133o\196\245\19\22\158l\184\16\143\1\247@\149\253]y\199m\34|:DD\148\248\132\143\207%\223\17\0171\193C3\161I\192\249\162\152\23\182B\128N\168\161K~\228\20\155\255\2247\222\0180\165\11L\249+')\173\186#\0024?\160\168\162\137\184`\31_$\162\1597\248\246\8H\171\233..\1434\184\206\136c\238q\182\189\8IDD\132\166\194\144\136w\132x\242J\250\31\203\173b\190rGh\20\17\183\244\169\1\29c\1\146\209\13;Y\130\244@\229\133\131|\169\154\223\30\1\201UV\153\21\215\235\31F\219\218\11\207\206|7\28X\28Lo\26\166\219\230\240\250%q\194\237\243\2245T\251J\192+\1\175\4\252\255#@\253\173\8\216<\156\189U\2\172\151\146P\216\1\219\245&\233\157\237\17\160\2145AvA\128\133\197\159\177\232\155\144\196\218\233\157\194\139$Z\165\226\3`\3'x\20im6\252*!L&\92T&\19D*\15\208\195E\225\129\132!\173MD\177\176r\142\234\25>\204\2229\151\216\199\20\11\143\135M2\140o\190\172\18\171d\26/\202\184`\0226\10\151\18!m\34,\2\134\28\1\21\252\148\31\244\130%P&\130\174\176pP\216\28\224\200\2439\155+B\212#\22\224pD@\27m\164C}\157\34RX\184\252\142\141M\155{l!\200\146\1j\180\169\1\202\4`{\188\227a;\154p&t=\92nq\136\0\7\7\155\223\248I\222\29\224K \22\9\199\14\151,\225\0119\16g\17\193\225\138\3\192\198\198\161L\217,\195\5P\7< \144\21\255\179\16\165\150\228R\215\216\5\201\175\222\224s\129\151z=JD\146{\212\241(\1C@s\201\1\129\4\163T&\247\158\171!\159?\140\198\140d\15\196K\128\145\1\128\1\1\13<@sH\151\3z\28e\34\202*\149S\220H\19\214D\179\197\27\177m\254J^\166\203\5\22p\2\18\144\156k\202ha\238\11:\178\144\235\92)a\245\132!\154\9>.?aq)\145\208Y^XI\194\162\2\248\92H\206e\246\137\134\201\143h!&\167\8`5\7&\92\224`c\163\249@\27\139F\174\164\192\136N*\167\22\167A\247\233H\230\241\221\178sroe||\22d\138g\2142\2500}6\20%\24\143\201,)\20M\34npphQ\166$i\193\1334x\225\25?Wq\201\17\1\10$\1\9Uz&Q?S\212\147\148\180[\28c\209\197&N\253\222\242\132\194c\188y\140(\249q\155@\244c\151\134\153\137\3\4\153\4\174\162A\192\8\7h\2024\202D|/[X\175\203\1\5\252\194\7\163\251\227\159\174\200~\2528\148\249'O\207S\160\131\131\226\24\23dcZ\184B\234\154\28P)\30Df\247\199\210}E\151\169\216\1\227\140\173p\0044q\18\175\249\140\24\227\175\175\9\213\2\25*\145\188l\208%\162\193\149H@`\136+R\19\189\233\152\248\161\5t\25/\206>\223\30P\169\146\150l\34\207\146\172\168\197%\14\17!.\17\29B\170\148Rs\134\129\236\141\26U\224\1453BI\131'\164 K@v\248\223\185I\20.\204\172\127\27\11\155\6\238\194\242@\192\16\205\0090\162k\146\158\31\233\211\201\171>N\19\144\28\222AQ\225\10\8h%r\169\202\188[\23f\207\136\152\210gb.}N\25\24\2085\137\255\220\226\231<\2f\3\196\191\27T\129\17\215f3\214\168d\152\13W\11\21\6\176O\27\7\184`\152xo\5\1\201\225\155\212xg4W\1312p\143K1\197le\254\138\215{>\199\200d\148N\249A4i^\232:\135\128x}?q\0\220\243\135\232\245rj\190\143<0Eq\204\129!c\196\141! \202\228\157\151\14\159%`6\127\27\135C.\18\219h\182\206\15\244\241\141\136^b\209!\226\130\8\203\28HZN\1905\134_\166\136\170TE\192,\25\248\9\15x\1511\181-9\172\218\180\136(\211L%\230\244\138\0\246J\2\92cx\0\140\196\230ms\159\177\245\171r\10h\224\130+\34\202\162%\213\243\3\175\34\192'\194b@\196\17>7@D\27$/\26IZVQ\134\196\249\22\207\190B)Q\174\228p\207\207\171\157\245\189\92+\224\140*\0294\208! \160\140C\151\144\128(!\225\17778\203\22!\137Y\11\135t\34oC\223P\3\19\20\251\1560\149s\238\148\136^\162\20kn\142\164++\6T\137\176\164\8& D\203\30Y\139\3\243b\157\128\1441#\218\4\4\156b\165\12\174X!\1995\18\243\242\151\217\251\22p@\205\148\243\169\213\14Ja\133\17\242V\190\244\129'SI6\187X\27\215\16\144\182v\187\156bQAq\195\1E\20\29\1692\201\149\133\194\130\0092\187T\242\0\238\164\170\14\207\197)\133\178\169\23\152\219\210\19>\208\6\202Fy\13L\149\217\26\174\153N\1764$4K\18\167 \21\13\238\169pKO\132\2412\245\29D/\204\204\215\128:G\244W\137\226\222R{8\157\237\140/~O\157G\26\226\1?\209\197I\28\2013\13\24\251\6\177\195\222xY\132D/\24dJ\202\214\34\198\216\146\154|\196\199\167N_\230\27[\5\161,a|FT\217\231l\221]\176\200\137l\224\173\199\31\9\0290Fs\13\92\25\158\141\24\17\16\18\2\3\206\228\147\243J\180\0238\167y\199Hl\166`\130\18.\135\0343\191rFH@\0008\1324\9\248>QC\184A\140(\207L\137\205\236\185\181\251\200\175Dx\132\12\197\210\139\140\150p\205)\161\19\165p\250e\129\202\185\179j\211\2\238\169\224\16q\128\34\0)\215\154\215K\170D\205@\178\20\238\171\146\215\177X\1344x\194\230\8\184\161F\219\132h\230\167~\214\5\127\2304\220\2190':&\18Ka\2005\200&\212\11:de\209\194\230\28\152%\228#\169\27\131)!!'()\205\137R3\221 \133]\216`\2543\198^3!\18oH}m\246\184\176\241\2400\165#\165\239q\152\250\171\146\215\133\23\148i\232D\233>\219n\243y^\14\212\250\214\206\1829\144N\197\168D\188\240\27\166\237\244\1545\150;\204\154\189\160\179\2465u\251J\192+\1\175\4\188\18\240J\192\183-\231\219\208H+\236lj*\227g\234oA\128Z\248+\183\193mW\4\168D\214h\254[\175.l)l}\246\243\242\14\155\26~\162\173C?\31\162\225+\202X\34\1471\155\185\179\31qq\169H\163\224\146\206\229\237m\195\184\174\192\225P*+\154\92`SOt\179\146\215\181Z\216\234\0024)1\193\197\230\15J\212\185\227\20+\17\248\205\225\194\222V\133\176D\25\27\23\11\197/\28S\7\174%^\232\229\199\10\247\182*\132}\142phJ@\255\134\0227(\154\1844hr\176KU\28\175\238\132Kl\34\154(\20\251\248\128\162H\137\159\168Q\203\227\192v\139\217B\174\1\133\199\21\23(\226\1903\151\144k\142M\184S\239^\15\248t\232\18\2252\230\2\143&>ow\221\224\0\240\29-:\2484QL\217\231\134\0\152p\150)\131\250*\2\150;\164\31\185cJ\155\17]4U\0064L\23s\244\181\167\161Z\163\229\203\227\156\14\182d\24m\160\1951=Fh:\132\249D\20^4\92\222\251}\246yb\140\135\6\246%r8\230\1321=j\203\34\230\133\181.\174\214\240\152}:h\20\29,\254\149#\2\238\0\151\14\2231\224vY\188\176\176\162\140/\159\4\189\162\239\18)\233\10\232\162x\207\207D\132\216\12xZ&\5\133%\195\171\220\225+\137j\177e\129\11E\11\143O\28\209\0\238\208\248<$\194\152k,\193\34\1\22p\204\132\30e\19\3&\183\249/\190B\15\159+\137\150k\6K\130\222KqH\20U\170t\168$r\29\138C.\153\210\164\199T\206\180\197N\171\217\243&.}\19\190\214\171\226*\249g\193\148:\31\1[\180\250{\20\191b\177\143M\184$@\153\12\212\246\233\226\19\153d\246\138\128m!\183\140\177\198\144\0107(\190C\1\19*\4\196\2130\234\217>\171,\252\199J0\153\189%e\170C\1664\1690\193\194\226\129c\218\12\169p\143\243\12\17:\5r0\159\185~\2063J\214\205\220\209\231\29\208\230A\136\26\224\224\225\241#Qn\153\239b\16/9\180\222\4\12\199\2\26\212\164|\235P4X\153G>\172\25\158\253\138`\1812\219\232\14\133\162HK\18oU)\201\210(\254\147\31W\232\132\23vZ\165+\1350\229|\183tQ\20%m\9\138\247|@\241\145\210.\0\145fy\225}~\145\225\250\1844q\25\0112M\145\3j\156\227\224R\229d\187\238\185\194\226\18h36\1379\133\207\1\14\21:ti\201\144w\4hc\227l\209=\223\167B\1491\10\143^\162\153\213\226V\202\1784m\166\244\185\227\167\149\192\24/\12P\220\2\142\228:o\169\211\160A\7\232qb\148\233\5%\154&\163\190e\2\190g\192#\13\6L\185\145\1\235\244\0250\164md\252g\218)\92\142\173\17\160\137\152r\6\92\242\179y\205\165\15t\17796\159Z\163\153us\25\136\183\217\13\01082\1492\231<\2020\239\232R&\192\161/Ur[\221\134\139\142\179E\141\26\174T\211\1963\1839K\1813\171m/\1296)X\139{\169\161\249\179\129\241x\199\3\191Q\227x\155Y\147\189\156\243<B\227Sa\200!-n8$\34\162\200\148>\142\129\248\216Q\156p^\140v\206=\22S\134\20\209h\254*XU\158\216:;  ]C\28\242D\196)\154_\4\153(D\211\226N\186\234\163\237\16\144_S\26\151+\1408\161\200]\202\224L?\182\128U\187\188\136%\160\206\136\209\210\21W\187\9\213&\1638\131\21'\188\218m\2388\171\21\244\174\134\207\175\166{\22\192f{\195//fS+\231\207\238\195\245;C\229|\205\152\188\18\240J\192+\1\175\4\188\18\240J\192\255\1\2\230v\179\149i\17\254\230\28\200\2268\175\15*\252\21)\155\228\252U\170\197\241\133VT\225\133s\143{\239\171\180\128\128\183 \200|;\6DR)Lf'\5\6\1606\233\185\255:\14\196\243/\1549\199\9\170(\211\248\178\3\14$\231\127O\7e*\3\28\186\220\191\140\7\133\23U\10(&\148\185\146&\23\151\247\204\26_7\134\151\127\243e\147\188a\178\25\2382\213\1297\226\3\1a\194K^s)\242\8P+\151 \6\132p\176\169\152\14\146\17]BBC\194\6p\171{+n\19\144\5\254\152\189R\18\0290\149n\212\136;Y\253b\174:R\11\26c\141\180\221r>\28\210%\144f\246I\202\165\255\13\135\6\131\140\247\1722E>\25\231\183\144\219\242\154N\198\235\212\6\156\18\224\2401\213\18\8p\133C\192T:\203\242\192\246sA\179\11\185\27m\214\222\23525\216\1\152\252\232\17\2478\180M\27\172\6\206q\8\12\182w\18*F\225\9Re|%\157\142?d\241\138U\2i\228\158G\222\161\1\135c\19\176\140\223\189\197!\192\231@\154\27\28\2\222&\186n\21M\238\164Y\254#\7\28\153\232r\148\6I\217c\177\231\244=%\28\20\17\30\14\14\138s\26\28\166\216y\198\8G\202R,\28#\21\1524g\131s\28\28\28<\34l\28\154)e\181$mgq\200\17\29\154\216L\176\4\250c\0T\205\153\23\255\187\150\0\22@ \240\15$r\1750\144\1550XL\177\249D\29\151\247\171P\187g\128\207\16Q\229#.P\196\198f\10\6}\4\211S\2101$\180RlU\210\14\234c\227R\4<:\2\166r$\208\236K\239_\0-\145d\11\23\168\10\248G\128\151\184\143\195l\184;\153\127\18X}v\243\128\0\7K\26#-Y\170\17\213,\4@!'o|\193>-i\224)\227\208C1\166\138\189\160\201T\174\174\140\205\179\161@\208[\166\149\182\157\135\127\159\31\170\181\18\207=Z\148\136D\10\156\133~\211\2173\203\12oS\5\92\26\180R\141\226V^\22\185\176\16\170\182L\187\255l\155!\185\178C\134\132\178\150\139@ Z\16Z\20\138Ci\8\140\164)\220\195\225\128+\224\136\167\213%\28\17>\1>}\166\178\230s\148\129\3\188\0046w\246\156\176\13.G\213T\141Y<r'\18\226Q\195\197\207\198\157\179\138\200\22k\207\145\231q\254\248\200@\28Li\25\20\22%=\218\129 Rk\193pw\12(\194=c\25>4m\192\25\12\134Bn\1324\134\187\15\209\1489\164\152\232A\247\2321\160g\210\220\201[\144D\130\219\19\201.\130*.\15\140\18\240\7Q\214V(,9\173mN)\27\132\5\159>#\234TDGT\233H\201\222\236\211\154\10U\25\220bH\14325\92\233\189\1572\226\1540/\217\183\136?0;\142~\199%b\204\144\135\196\17\221\198\149\182\198\128.\22M \144\202\201x\230>\173\132\180\31R\161\132\133\207\15\249\247\0\200\199\160\176\1778\22\1561R'\155\162\200\185\25,Ja\19XD\92\11\10E\18\133AS\5\238\12l\254\10\12\138\172\231\151E$\177\164<\243\132j\142\1692\160O\128\150\170\177\228\158\159\131\234\172\141Y\173E\29%[\187\180\177u\6\1408Iap\4R\186GN\205H\0268zk\206\169\218N\8\191\176\194\251\201[\130\217\253\9*\11\190B\147@\10:Yh\131\211\203!\0006\17B%7\133h,`\175(#\150S\218\169>\244\141\1320\233|\164\183\161J\220\171\194\145m\24\241+E1<&\148DGX\192\128\158\25\162d\182\225Q>\20J!\23\145\205\194fH\25\143\138\0^\245\25Iep<H\143I\130\205\1}\2388\199\21Eu\200\13Z\176\136\16E\164\204mu\158\197!\153\159\6JT\177\149\2\189\25\209\145-Y\21\14\12D\201z\9\29\17\127~\204\144\169\129\137\9\179&i^\21\141elc\27\11\159>\1909\140,\163\231t*s6c\238\1323\142\229\240\142\176\8\25$\0040\144\22\217T\175A!\167\146\240\247\212q\28c\238X\130\1960\204\173\28\152\207Jq\199\128\142|\195\165\197\173\28\225\135\212p\249!\139JUX\216N.\142\24\220\1\211\132Y\1\143r\174EKJ\216\34\227\186<r`\148\245\137\248\13\136+\175WYD\10E\196\9EN9\192\145\175Y\140\1282\15\169\3\149\133\146F-\193\10x\224\128\27\2\1\141\155a\217\181\25\19ek\140\247r\139\179\131\4\222P@\155;|\144[M\233gn7\18H\17\167GH\219\228\159\227-\153\2271\22r\239\199\224%l\228.\154\136\10\152\225\243\28y\189P]Z\226\22\139\1\202h\205#\170\220\25\143r\201Y\2242\192\147KD\192-\129\172\22541\188J\0A\1963\155\219GZ\202\129\28\193b\24\2>\190\200R)\171\11\246\22\128p\238\197\220h2\5&\132\132\184 \0028\199[Q4\13\0X;e\172\199h\20\241\34\132L\196H\185\197\34\226,\187\128\139U4\191\16\208\229Ln\128\16\18J\195\255\192l4%.G9QIq\149\1940\211\226M\198\128\24\17EB~\229$\225A\1740\203\225\7a\169\197\163D|\174\153\242\144r\92>\225\152\2375\5<>\2416a\132<\208\21\131\28\166\28\136pN\22\133x1>\144<\136\221\4\190\4\9`\180{\28\2\1749\228\8\184\231!\17\160H\206q\0229\242\13T\150\206br,3J\151\221$\196b_\130\19-\0289\11\134\12\8\185\20\18\158R\214\143\202\169<f\149&\212&\146\1477|\236z\196\225\8;\243\137\11\174p\240\204-\148\242{\237V\222DC/\196\178\178\195+s\207+\219\196\136\193c@\132\230-\251<<{\7\7\253|%\21\185\245\192s\6\142e\149=\217\7\158\20\250\205p\26\151\7*\245z\205n\203\170\134t\194\222\211\130\214\134\185k\199\7\131\199\179Q\181\225\222\218\168\3\233\130\237\24\2421\144\211\34\162\204\229\194gv\6\128\16\161)\10\232\29\192\144\11\9\211\190 m\179\25\6\197\22099\162(\133\254\177\3\211d\178\26\246g\155\249\2\13\132r\231\203\153\9\146\237#\216\25\14\201\156\0073\164\170X\191\5/\155\255\250\9\139e\16\138.%\198\248)xD\189\203\164\149N\245\209\146\178\1\190q\231uD^\127\201\142\177h\178\165~*\151\156\255]\217\243\255\1/\152\255\142-A\220\4\0\0\0\0IEND\174B`\130",["TracerPlasma"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\29\132IDATx\218\157\1571\136\28I\151\231\127S\219\11\145\176F&\236A\23\156\1614\179\141\131\234\131\131.oj\188\146'}\214\167\207\26\201Z\141\167>\206P\15,l\143\215\1303\212k\141>kz\172\149\188.\227\150\1691\22\170\173\237\1305:\1415\178\141\131,\184\15*\225\0062\14\250\1843\242edDfdU\214\148\144\212juUD\188x\241\226\189\247\255\191\151_\253?\204KY\127\214\127\191c\202+4\160\8P(\34BB\2B\34\18\206HI\184#G\163)\209\20|K\19359\5\154-\26\204o\207k\212\249\1426\127k\224\3/9\231\1665-P(\1581!C\1471!4\239?fLF\225\249\196\189\19p\135n\190\186\228\21\175\184E\161d\232\0\1369E\147\162H\209\156\18\154\239C\214\187\172=\18\208\214W\246[\0207\252\1291\183\196\34\131\152\4\197\189L\232\30E\34?\27\147\146\25I\237}\141v\204\212\254:@\177\229%\0053^\0163!fM\129\34\2`M\204\4\1368%\245\140\211;\161#\175\176\252?^\169\225\138\132)\167\220\147\201w\2J\182\164\156\162\129\0073\1\133\150O\210\195%\208\214\6,\253\175\254\28\147\144\240\192\26\152Z\239\201x a\194\157\165'\3d0\218\185A\170\245\181\34b\34\202\167\129\21\10\133\146\137\166h\10B\231\164\4\242w\239\20F{tD\201\254\215\235OD\249\178\150\172N\209hB\20\9\177\252,\2307\253S8\218\171\166\202\172\161\26\254\132\149\236\1786\231E\179\2\166\20dL)\216\1785\171\175'\170D\187\244\240\9(\179\254\234\207Xv?\149\15\9\156\15\11\129/(B\18\182\20\228\168\214\193VF\193\245\190-P\158\245\31\147p\130&%\19\211Z\2\165\24`\205\140%\176%Es\194k\209\14em\31\29{\186S\7\236\183\6\132\156\144pLJ*B\175\167P}5\227\142-%\154\148\148c\182\156\240\145P\222\223\157\194\206\9\168\2066T\187\159\144\145\145[;_O$\1V\230;\25\25\9\9\215\192\143$\222)\168}\18p\215\127LLLAJ\10\148f\229\0%p\198\194\154RJJAL\140\226\156\130%c\2354\181\1640\234\209zZ\234\23\19\147\145\177\149U\219S\152\178\144\235xKIIIF&\239Q\192K\230\188\247\237\255>\9\212rh\134\183O\1273\133\156\20M)\202XoB5\133\8\133b\193\130[\142eI;\149P9\215O\179\254\144\204h\191\237^(\34\25\222\213\138\140\140Pd\160P<r\201g\153\1303\137Q\239\2547\235\127FLFNn\25\159j\247\199<7Ji+\166&''#\230\153\200@\241\200\23\222\29b\138\235\245\143\25\163\216\200\250\237W\196\156[\2279\232\142\0126\242\238zQ+f\196\187'\160Z\250\175\24s\204\152\141\179\254\2505\167\228\209\242\249\26\205\168e\176al\137\189\246,\7*!\4\226\225\141\201\201;\235\159\146\176\16[\216l\10\150q\202\201\0253\230X>q\194Z\212x\175%\172\175\145z\248\173\227dV\134i\206\146\141\199\147h\236c\193V\166P\173\250-\159v\235\128r\20\16\227\130o\217\176mY\177\25\25w(J\235\253e\203\161\171\222\23\18\162P\92q\222\185\196w^F\1\138\144\136\136\130m\203>\204\136Y\154m\234J\161\222\150-\5\17\17!\151\156\2438\212!\9\140$\34B\182l)\156\187=f\198J\196\175\140q\241M\166\242\12B\34.\250\220\190Q\207\6\4@DH`\142Y`~f\138\230W\179\29\161y\151kf\27\203\16\16Z\147+\135\222\134\213\199\134\162\128\202L!\230\140\149\245\19\205\240\237\215\140\175)\216\202\20{\188\227\163\222\13\168\197\171\197\151Qh\2`J\198\218\154d\228\157\192{V,Q\156\160\157m\218s\10\220\27[9\158Q\245\235\152\137\25\30\2\34B\34GC\18~!\224\7\238\172\245\170C\2\147\230\34\170\253\190R\236\216\0253\238\216\136K\234S\189wl\248\1967f\200\234<\4\135\132f\181\205r\239\197j\133\207\129\25\15^\239a\204%\240\19325\250\247\197\134\16\178\228\146?z4\3\2J\207i\142\129\220\28\180\129\3\239\202\15\228`\226\187\210\18\245\21+6\150QB\34\226lG\128\27\180\172\229\160\9\188\2289k+DW(\230\188eL(\183?(^H06d\205zh~\192}K\165BJ\220.(\136\216\2o\1\205\207\214\13\184\219\181\215\173[b\192)\168\245^S\16\17R\144\178\6\177h\215\1317\184\202$\21^\9H\1446\242\136J[\182\1884g\248k \240\248E\180|d\251\206\172$PRH\178j`\142\168y\213\183\217\31\129;\235`\234\29\187\170,\191\167{\155\14\208\129\210r,\234\219\236\231\223s\192\156\219\180r\215bf\195t\160\182^s2\10\34\142\229\242-\7%\159\154\92\2021\17\133H@\3?\18\176e1\204+\14\185`!~]dt\34\244\158\22\188V?$\18\127\178\232?\174G\157k8\16\149\155rI`\92\203J\249\182D\230fl\31Ae\190\19\200E^\187\179\27\19I\191a\236\174\191O\2S^\154\195\182!\231X\188\251\13c'g\224;x\245\213S\249\1959\27\241\1685\1545\159\219\146\240O\224[>\25\159\166$Gs\140\0022b\162\142\231SZ\129\1542\142L\204\177\200O\155\208\173\180\34+\221\127\10bN\196\200\150(4\143d\196\140%\222y\230x\11e\203\151\192\220\142cb2\30\201\204\192\165O\19|\167\160:z\5\154+\34V,\201\24\19\147S\240\192\9i\143B\217\233\185*\159`\7\180\157\181\247o\193\134\5s4\154\200$\159\171`\27\30\9E\15\92?/p\156Z;\160\183\197\175[\225m\175%\252@\204\25\154\215\220si\34\254\152c eB`)\155}\241\214\206\252\224\225}\201\234\234\135\223\136O\251\193J9\132$(\214\196b\13\234Ih\203k\174\188\132D\242\9\155\214\253\162\187\22\213\151\174\175\166\240\29\240^\18/[\201\252T\219p\199\212\8[\183r\138\1cbbR\201\167\149V\180\168}\6\253\175\254\190\254\234\137#\224\136'\142x\2\190\34\229\127\240\247<\241?\129'\158\128\1361[6$\252o~\3\142P\132\252\133\223\172wO8\165`\205=\27J4\191\153\236\137\247>\241\225\5\218HAs\206\130K\198h\182\164<\0080\177\180dP\221\28\181sZ\229\146cRG\252\186\223_l$P\203\224\201\145\2\192\130\191\240\223(\200y\34\224\20\205\6\197\127\224/\192\19\17\127A\243\215\192\19\127\195)\167\172\2497\254\25M\201ohJ\158x\146\161\159\134yD\218\177\247\154\16\248\30\197\140\132Tr\193k^X\206I\0295\213\185\228\149\152\29\189[\252}\30\145\157\239\217RRPP\162YqCJ,\16\213\130\153\21\148*\11\198J\197\9\211\173d\245\193\176\157\173\13\5\165\224\128?\24\136*\21\183\92\153\172\137\226\1585\185q\210\202\221\30q\255\22t\146\234 I\154\144-)\17S\180\24\159\250\167&\130$\228{\92\182\129\128E\0037)G&\10\205\1345\138\132;2^R\146\11\140w/I(m\214\175\29WU\31\6\217h\143q\170\163\133\1405\25\19\20\183\20@\200\132L\132\175{\189\159\1311#\221\177\144\205\170r\193K5\185Q\190\1968lz\0\0086\16\180\234\130\153\24542Q\198\1561\138{6\146\182\251\216I\197\168\30\159q\240\4\250<\225\13kb\198\132(\147G\212\188\161\228\138\215\157tO\207\231\141\6\13\172\188o\214\228\1729e\205\157\3a\1949\215\156s\211qS8\0043j\7Z\129\149C\175\255g\204\132{&@i\192\235\250\255\174y\197k~qrHj\24f\228\139\240l\240\169\246\127\142\153\144Q\1441!\227\140\177\249\153\250\245\137ox\203g\199\131\26\136\25\185j\19\180r\232\202\195\31X2\247x\135p\201\27ny\219\135\159\14\197\142'\220\242\153c\179\194\177\225\15\132\192=\138\24\205\204\217\168:\225W\242\146\136\207~\133\30\13\92\255G\34\34>\202\191\198\14\127@\161Y\19\179\21@\162\217\132f3\174Xr\219\194\147\7\31\195*1QR\18\16\161\8\153p*V?\144\225rRNYq\214\2022\218\250\144s\217\149\238h\16p\175Y\17\16H\138\182\225\15`\193\247k\30HH\196W\10\172)\212\147X0o\157\149\189\224u\147\186\253\193\92\1895\127\160\185\176\234WJ\132f\194\218\1287\245\21\20\0%\27\34\9\236\244p%lv-\167\180\200+\27\207m\177\225\30\197\137\128\181m\1564\16oiPp\218\15\225$\156\8\128\171[\195k\144\255I\156)4\231\2555?w\1475G\131-!D\198\231\171\243\0006PW}/5\252\129\218\133\209\226\220|\228\179\24g\231\138;\218\201\154\176Y\16\202\240\7r\249w\195\31h2K9)cN\4'h\166p\203\7>\251h]G{o\191z\31+\254\192\157\4\238.\27\194N\211\165$\196$\20<\200\20\230\204x\222\231#\28\237\8\177\27\248\30\139?PX\195\183\3\143\250\154\14H\4\180S\252\196\31\248\210\209\150^\192\194\253\170\214c\151?`\187]\138\152\151\173tU%\252\152\152k\20o\188\30\133\222\141\0234\201\198\154\160V\7\220\165\252\170?\226\180C\127\171\246\188\202'\92\181P\152\157>\161j\1936\13{\200\229\15\184\4\134\21%\183\30\195]\1674\2\31^\188\15\188\1989\195.\127\160vO\207\185\146\201\164\20\214\6\188\3\9K\27\254@\147\190\244(\250\16834\173\251\223\229\15\212\18X\178m%\234_p\140\230\131IG\181\249\3\202\177\172;%\224\186\31.\127\160\150\192\138s\203O\158\3_\12\148\173$\207\172\13\127\192\181'\206\149\220\165p\92\240\209a\144\218\252\129nJ\255\5@\235\152U\167\255\5\167\4\146/\182\241\232\22\157\169\141\158_\240\154\25?\25ul\248\3\180\210,\239\24\11n\21061c\182\6I\170\242\165\202Qj\1999=\234\177\127\181;\229\227\15\204\152p\205\15(\34k\240\210\228\202\198\220\163Y\177\34\225\1481c2\139\220hG\153\30Kx\9\196\92\202L+\254@\206\198\240\135~\228\130\5\203\222\147]\146\16\242h.\232-cB\162\142\239\208\147\170U\4\92sa\4e#\0301\239\208\188\241\179\0\28(\1759\176\13\127\160\17{\204\143\188\242\221\5\13<\141u\1W\136G\204\152%\31\172S\208g\217\198$,\205\167i\195\31P\6\6\249\12L\201\249RmC\31f\164\4\243\170\238\252;V{C\238@\220w\205\218\176\170p\248\3JX\168[c\194\247\176\233l\254@s\248\222sk\133 \238$\198\156r/\248@e\172]\254\128b\197\150H\228\17674{k\248\3\165\165dS\232 \203M\248\162\185\179\18\25\8\251 \176\18\219\207\185d\214\144BG\189\206\232\165\197(o\160\137\10\182<\239\160\132\149zMY\201\249w!\0297(\253b\211\127\250&\240Q\208\240\192\172\191V\191\27\166r+\1866\173dJfh\141\205\173\217\230\15\184\18\237\153\192\219\14<\187?\2315e\194\157I\208\234\158LK\135@?\242\12\0161\241\242\195\187\16\180\182\142\240\140\165uVtg\26\218\202\30\238\9Lt\11\198\14z\215\129El\219\242\171\229\172\248\248\3\218\243\1873\129\202\197^2\221\153\227T\29\237\159\176\144\11\171\244@\250v\226\182\220O\229\210\252#/,\254\128\242^\166\238\250\23=\164~\155?P\250r\199\254\92q\201\27\174,\254@\208\19+U??!e\233U\2136\127@wUt\212#(\205w\204\13\127\192\205\20a\5\223\149\253[\244\16\181\92\254\128\246\241-F^]\215r\226\183\156\200m\214\144\180\3k\26\149w\176@\131\1\184\237\225\155\219\180\240\230^\157\9h\199\225\170-\249-[\131\1587\176l#\149\185\8\255\154+\198\22\221G9\183i\209\2075\241\161f\165\5W\20\20(\142\1850\131\1352\133\0\197\220\4\170[\16>\189\13_7\252\1\237\215\0\191\18\2180E\205\31\184!0\147P\146+\186$\225N\222\245\131I\206\218L\188\200\1\240\189R8\242`E\245\129\9\208\226\15\143\25S\240\129\128\132c4sa\148,\188~D\147Gm\134\31\136\25\185g\161\10/j\254@\181\170\140\13/\129\25!K\10 \225-\243\14~\174\28\254\192\14\182Q_\161Ss\22r\225\15\196&Pkv\24\1581\22\31\161\205 h\248\3\7\214\154\181\245 \179\248\3J\178\163\1\240\133_{,\159\203\31\2009\184\210J\183dP\165%bY{\1925\15\172\228\167\30\185\21\162W\208\195\31\224P6]W\6\185\197\31\168\217\214k\235g\255\2045\1608\247\240\7\1824\229R\221\10\134\222\187\192'\131\204\200`*\25\21163\236\154\128\151\156\16\180\242\9m~\209\1l\186\198\0304\252\129g`\130\147\174n/\200H\152J>\1\139\236\249\222\127\157\31\237\192\12m{\144\17\17\146\176!\225\222\187~eb\227\152\144\148X\234N\0\254\142\231\0\252\215.\130x\180\7+kH\173\15R\228\169\188\193Y\147\182KH\216\144\178B\243\1545K\180\28\211\169\232\144\30^mg\223\11\8\127 \239DC8\0v\130\146j,\205\7\150\188\231L\168\174\159|\216\217\209^\188\176\150\129F\243\200\140\19\10\231\12\4V\19424\181h\185\153\246\247\132\252\2009\200\1899\248\24\250\232}\207(x \225\153\1995S\22\127 5\177QU\244\243\13\243nq\199!\200\1696\230\183\134l\143\29\235\31H`\222\240\7\138\22y\225\130\144\247>s<,]_M#\34\0347\144m;\146\142,\254\128\166\20'\172\249\245\1291\223\30\138\158\187em\161\16\188RRN\132}\221\248\204\19A\18\178N\201O-\133/\188\234\240\17\7\224\5n\144\161\165\198V\145P\144\203$4\137\240\7R\241\164l\12\161>z\153x\8\7O\1604$\255\192\152\1695\138\9%\218\224h\25k\225\157\151-;YO\34\246U\235\140\14\144\128v\24\132\1492V\155p*\133\144\182\232]\254HI\201\11\190to\199\209AC\219\164\214B\240\210\234\247\189\8\223G\12\171\243o5n\168wGF\253\27\177u\24%P\176\150\9\172\141y\214\22\127\198>\198\31\133\157\214\241\142F\7\136\191 o\133\0319k\2S?e[\198\192\201\28\228\252Y\18\30\250\240S\160\141\161\201)\164l\171IJM(\153\8\144\233\227\202(nX\9%\214\203(;\218;\188\189\235\25s\142\205\7T\186?&gB\201\214\128\184\202\248@\159H\13\160\227\215\140=\151Q\219\222gR\222_\13\127*~BF\196)\154\181\129\235\21\240O\252,\25\209\157t\174C\142!d\164\226\25\214\196\173\202\232\220\155\146\239\10\198\186e\204\31ZY6\237\159\200\232\0\246\140\2RN\137@\248\3\181\209\221H\255\129\152\23\204(xiJ\191\247\2455\216\171\3m\212+\229\129\9HF\180a\156\165\178%+Rc1\247q\146\6\145X\186\181GwL,\28\188\18\236\204\226\15\140[\212\151^\253\223-\1\213*\127WV\246\184\176\170p\20%\218T\157G\210\6 o\201@\29V\228\210%\2204+\170|\190\234Z\158Z\8y\181\13\247\166C\129\13\251\170\195\34#\213B\208m\172\167\230\15\20\204\128\165\24\169\1347^y\10\213\20\216\135\153\250\182\160[\246\239\235>\145\178f\206\177\229\158\151\230<4\252\129\212\226\14\168a\209\177\234\132\216\129SS\248\218\240\7J\150R-\162\204\14W\191S\233?\144\24\175\177\143\137F\151\214{\212\3\223\6\252-\255\157\13\127K\204\1545\240\196o|\197\127\225\223\8\136(\248\205\186\227~# \1\254\15\255\139\255\11<\0099\184\34\245>\237\7\175\219\195'\252\8\92\27\254@}\244V\2\188(\235\138-)%\150ND\19\130V\221\129:\12\188\30\179\164\224\194\196\251\141\199\175\209,8\235\228\194\17U\172\242\9\199\173\4\231@\6E\253\134\247lxi\197\251+2\199\209\200X07\190@i\221t\25c\166V\130J9\10\169w+\161\146\246>\159Y\176\240\212\01141\15\172\157HQ[Ss[ \168\161\157X\170\31Z\146\243\153K6\30\254@\219\237LMm\185\155Y\177\251\15\4\22\203\176\23\190\183i\6\231\188\227\11\143\166^\194\237?\208\198Br\158\139\199cK\162\233?\16\11n\218S\0264\242\162\1593VV5i\195\31\208\14$\165\229Co\153w\234\138\155\254\3o\185rd0\176\13\1366\23Q\195\31\232\242\228\149\241\132\231-\12\1\211\127`\197\7\231>\233\225\19jG\187\215Lh:L5\253\7\234\179n\147\182\3`A\210\226\213\34S\168\249\3\193a\204\234O\188\21}\176\249\3\190tsm\138\151\29\174\160\182\250\15\132\1732\152\189\19\200\132%\163\172\254\3zg\1\235\154\140Yk\149M\255\129\168\179\9{\10\28`\1959\151\22\226\161\187\136_\235\181\244\14836\252\129^.\209h\135\227x\225 \30\187\178\8U\212Pu\217\176\21\173p\248\3^nu_\201'\14\127`Wuqi>\240W\147\144s\211\157\129\153\130G\11F{<\226\138?\240u\183V\212\227d*V\156Ye\31\129\200 tZ+\169\225]\185\154\254\3\11\22\156y\147L\218\170\207\174Tq\234\136\186\225\15(?\197\127\180#lr\245\245\142\11\34~\233\18s[\167ab\210\250\244\208\3\247J\192-^\183u\127\2037\172y\237\235)#\3\164l85\13\3l\254\128\242k\193\232\192\4\141\6>\241\3\8N\216\160\199\181\9\127\216q\5\7\135s\203\251_\231\22820\92\144H\2B\241(\248R\151\155\170\14\171\176\208=\252\1w\139\22`$1\149\27`#\20\247Z\141\203\29]\159Z.\153\219\24oW\177\146\157\174\1703\127+\243\239c\167\2\0294\175\193\16\0\7\149z5d\139\254>#\218b\160\165\92\160\169z\19l\173\210\224*kr&\197\1\28f\7\92\254\128\218\169\160_\228\239\15bAkCT\241\7\234\226\128\3\179\229[\135?\208W\145\166:\27\150\17\16\24\23EQ:\197\1\7\244\166\171\208\243\19\185\205\180U\226\218%\129\23\0295\251\21\248\1505\17)+\22\210\92c\144\4J+3X\223f\236*\213\233\221\196\159\2296m\145\151\134#&\21\127 \146\226\247\190\1582mr\134\146\168\1\195\31\152u\25T\195\12\1456\252\129\208\19\225\181\169\253\165\201\31\22\134\18U\249\147\11\222\245\245\227\25\2371\187\13\127\192\165\251\7=e\16\213\176[\153H\211\254\224\130W\15694\145\189\18(y\203\152\210\240\7\198\214e\210 e\2370\165\138$6R\139t,\209aI\213\243u:\148\192PUD\204\184\244\240\7\154\149\186\197\239\129\25>&\3B\167\255\128F\243\137o\187z0\234\181\131\141\161\173\249\3cO\15&\221\10S\20\207\0043\175\249\3M\155\176*\1274\248\20\252\137%\23\20\18\235\22N\164\139\213\254\160\236Tb<\16\16\10\127 7\224])Gr\15\137\197\214\212\11\20\1\154\173\21\239\167\244\2450E2\9\21\171\184\206'h\171Fs\206\162\219\201\229hG\142\188I\203gB\201\200M\1394\127\27U\132\137x,\249\132\141\133=\207\137\249\211P\200\198.\218\174*\175k\254@\226hA\208\233\203\20\11\164\23J=F\253\25/\152\241'_`s\228Y\189\246\164VS\195\31\200\1331b\151\250\212\147\153r'\226\183\11\192K\174X\242\198j\130\161\247\183\130\233B/5\127\160\142\147\186d\248g(R\142\133?P\245\179,\248\154)o\172vq\3\211\245\237)h6\164\132LI(\200\156k\184\150\198\148\133\0012RJ41\175y\197\207\158\225u\127+\24\255\20\2342\174\136)\5\202L\161\201\252T\245\167u\5\250\150\152\25\223\243\202j\128\226\13\240\154Li\247\158\171\219 \192W\28\1\1\191\17\1608\229?\241\239<\17\240\215(\20O\130 \253\202\127\228\148\1405'|\197\191\240\207\230\34\214\29R\239\224\219\208\13\193\10\1h1]\23k\1634c!\152IL\202\13K\3a\151\157\27\195\171\3j\239$*4,\231\142\19Bb+\5Y\157~\205\4\197\138;\25x\235\233?\178\247:V{e\0009\159-\254@\149E\9P\134?\176\149v\9\131\134\1833\228\1419\209;e\160\200\4\182\171z\18\207\8\184a\204\153\244\31\208\166\200\167\183\251J\159\4\222\243\211N\175\175\161\172\231\210\127 \4\10n\13\127 C[\230g\192\240\246\4b\206y\222\170\154\239\30\205\250vH\132?\16\179\149>\4\1691\189\219\225\195\219\19\168L\236}\0071l\167n>\130\244\26\184G1&h\181\209\246uo\24\8Z}\195\212\161(\181U\2435W\148\1881\31X\8\191\182\225\15\216\167~\135\226\249M\1776\245T\202CS\189a\205\181\229\27#W\143b\202\202j\152{XM\130\153\128\238\163\27\2\145\224\224\129cz\21\9%0!g\1306\1414\15~\237\195\142?\179\150\150\143n\162!\226\140%S2\0022&\148\164\22J6\160g\253\144\9\188e\206\159\216z\207\196\156\165\240\7N\12d\1876Y%\229\196I\250\247pJ\21\159\137xi\186\243\185}\5fhb\20c\158SJ\255\129\166e|\151\127\127\192\4\148\25~\201U'\230\9\196\241\156\177%\150\21G\134O3\145\216a/T\231\219\2\151\174qIn\245\219\12Z=$\206X1\229\158\156[f\130$d\132\156r\10\210\179\29'\152\31\136\158kS/77%\11\1295|\181\178\169\233?\160)\172Z\203\181T\145\189j!\206\234\208'8@D\196\166\19\130\213\141a'\194\31h\218&i\135;\188e\2202\194\234\144'8\212\220\209\164\229r7\207/81\134W\183p\211+`+M\193\148\167k\201\224S\176\229g^;\133\208\246\227\0190\13\228q\168j\160\1856\252\1\134n\131\223\14\220\16\242\1457N\23\150\208\226\15h\19\19\132N\127\178\162\195\31\216\187\13G=\237\176\174\217\240\11/\173\225+\241c\250\15h/nRy\206U\255\129\199\14}A\237\138\140\218\188\169\5K~d\201\175\34\196\138\148\144\153\2317\244\149\127\165D\156\145P\8\210\166v_N\163\29\31\5\223\241+\255d\20976lz\234\232\26D\209\229\15\168]\173\128\134\177\233\222\160\248\196\0131\5\161\21\223\187\245\134[G\6!\145C\224\12\134q\201\180\167d\165:JW\2\224\171\29n\134\182N\145\13\222\219\252B5\252\249\5n'\162\154?\16\8-W\247\228\149j\215\221\229\15\168]m5G\3\30\161R\243\7\180\244\22x\215!}\187>\179\238\240\7\92\142\229 \192\194n\158^\243\7\234\12\215\15\192\177\212\221\235\142\2426\18195\127\192}\30\194\0&\149\11\177\215\252\129\220\234^\12\0257\2\216\248$\224>\191@\237j\0041\218\179\1M\255\1\228Q98\5\188\154\2100\198]%n\158_0\238\200@\237fR\217\27\224\246\31\168o:7\217\248gJ\18\254\161\21E\234\223\199\31P\173& 5\127\160\14\201\198\142\12J\211\10&\229{\224=skr6\127@\29\198\31P\157\231\23T+\171\186\148\246w\169\190\2243\9?\153\226\255\134?\208\238d\170\252T.\213j\211\208\238\184\92\25\217\198W\10L\10\187\209\1285/\129\247\196\206\243\11T\207s\158zI,\129<\131e*\136\7\166\208%\177*++2g]\226XZ\157\252\190'eFl\241\7z8\20\163\158\22P\255\192\13\17\247\166\151\1306\158\1596\4\151\234\28\4\189\153\149\165T\226\215\252\129`\8\153M9\150\187\233?P\187][\2389\181\158M\210\190\239\92r\127\233\240\7\188\138\216fR\213>\253\7\222Z\252\1\187\255\204\157\200@y\131x\31\246\168\8x\235P\24\188\141PTk\159\240\228\7\170\163\184bjU\217\180\167\160\189\201\157\27\174\186\245%\187\30\162\209\252\169)\185\148\21475F\156\249\192\23o#\237\134?p\193G\167\25\132w\2A\175\255\186ul}En>\244u--\242\130\174\4\154aC>\243\163\135+p\225\216\250\208@\179\3\158^ge\220'\221\250\236Q\135\1965\150\1671\248\250\15\212\18xEI$\204\154`\231\240m\254\192\1\220\242\178E\200\183\175\221-\1290\236\217Q\248\218\246\152\166,\187\221\9F\173^\164\175\201\201\165\203F\195\31([\167\252;V\92\179hmC\176\179\255\128\230\5\255\216\245)\143:\1577\159K\234U;\252\1\221\217*%\189\188\233<L\16+0k\250\15\92\241\166\221}a\23\141\167N\184\150=\2\213B`\27w\218Iu9\218%\5s\190k=zIw\137L\237\14\235\218\233\166c\135\161ME\209\202\200@Y\142LmO\171\219\244\132-7\214\178v\6&\218\9:l\254\128\143\190V]\209\167\166Yb[\17\171\30\215+\243\252\2O\31\183Q'\17m+\155\203\31p\21\205\230\213\206Z4x%\237\165\142Q\166\255\128\182\214?\160o9\173\254\3\161\167\229c}Cf$\1569S\8\185Dq\227<\191\192]\191\30\246\152Q\237\240\7\250_\11\230\230\233]\127d\6\92\26>j.\1\173w\253}\240}\2117$w\248\3\170\5m`\250\186\2231\7.Q,\184'  t\158_\224\221\255a%\1596\127\192\235\217\19\1628&\224k>X]\237\237\231\23\216\140\220\129\200i`\206B\5\92'l$&\160Ea\214<\2319\151\140\249\163\213m@1&&\229\145\172\219\254e_h\0229\14\166\238\240\7\26\199\173\186^o\185B\177e\205\215N\3\128\194\225\227\247\180\9\234N\224\23\30\228\220k\243\248@7\216F\24\183\245Ce6\198Q\25\139\151\16\154\128>wZ\1363D\9S\161`\216\2453\153\213o\240\132W(\174\189\34]15\235\183\251\15\28\244\168\2177\226n\149\150\232j\254\192\148\132\140\133\147=\158Z\129\202#\14406\252\1\221y\128\194\239(\247+\229V\140I\165\183\128\219\193u%\29j\170\215=\167\134?\144\13i\31?\26\192\10\155\243\142\156+R6\166\138\138\30\222\232#J\248\3\15F\252!\255j7\131;\4\186\213\204\249\200g~\16\224\250A\128\137~\28\160\234O\208\244\164\173X\4\1\241\208>\165\246\199&\252\196\27\190X\247^\205\31\216\138\243\17tXE\9'\242\216\197\198\242\221q\234y<\227\222<\2259\9\255\185\149^\173\153$[\214^\23\236\25\9\15D<\147\13\168\15\224\182_\15\250z\213^\161ymj\205\27\168\178JBVp\149\11fi\225\15\164\230\169/\131\158_p\212\131\151\141ye\245\228\197)uV\194$\209\157\206\132\138\21\25\138\19\34\171&C\239\154\134\15\180\138yeA1\165\245\224\204R\250\241\214\252\1\156\214`'R\10V\16\18\182\238}}H\201g\213U\210\181\5\129u7\164\194\31\24K\209\163\150\198\136\247\226\154\213\141\2\202!\192\165/[\158\147[\238\182\219\26\182\148'{\175\201\1643\15V\255\129\166T\92y\31\227>\208\18f|\145<\168-\186\178\149\13\174\251\15h0\143\225.;\153\211\242\247=v\252\178\213c\220\151\158NM3\140\138?P8\164\214=\229\206\187:2i\129*\170\158\1\221\238|\141V?Z\253\7\138\22\236\179\221\253H\189\221\21\22u\231\144?\147;\137\136\160\147\227\201\228\249\5\219\22\238\152\155C\184\247\245\255\1\2284h\155f\19\23\206\0\0\0\0IEND\174B`\130",["TracerSkulls"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\8/IDATx\218\237\156=l\27G\26\134\31mH`\22\176\128%pEX\28`\149r'uJq\133J\166\8\160tvw\234\226tV\145\194\197\21vgu\150\171c:\167\179\138\3\162\34\1\152\206\2RH\157T\164`:\186\219\5b`\167P\224+8;;\179\255k\14i\4\153\21\4q\151C\206;\223|\243\253\205\232\221\250\192\167\189\6\189Z\139\194\189\92\29@\176B\247UOz_[\31\250u/J\227\151\155\1\144w/\140\238\29@\24\244\156\2\129\224\152\17o\184E\34V\215\130>\18\16\8\224\191\140\145\8N\184E\26r\216\128\18\2L\24\179 F\242\181\155e\216\23\128\212\18\137?\13\128\25\151\140\25\179`\234\6@?\29X\254~A\196\204\152\127\1859;\176\134e\248\1511Du\134W\214\182\146\238\1TK\160\25\162t\13\160\29ZQ\2\210\165;\238\227+\178\206[\204\181+\0hS-JS\208\8a\224l\252\153\12\198L\16\92r\213m\10\220\232@\230\170\4\19\142\213\168/y\129lwW\129\211)\8yD\130D\178\224\128}\5\1701r\10\156\206\255\129\238*Dr\176\14g\212\205W\2460E\3\167]_\147h\157\23\2046/\129\148gH\34\34\4S\230]\148\208\229*XjB\200\30\130KR\213\245F\0\216\206Z\24\206\1865^p\235\11r\131,\187:\236\173\15.\237\0\5\0\27\179\132+\228\142\237\0\214\144\144v\7 \10\175\164{\16\131\142Q\160\232\227\227\221\0\16\21\145p\14\194\25\132\186)\176MK\174\217\169\171|\160\155/\200,\219\17c \230\23.\92\235@\181\4\242\0#d\194C\18\245<\226\154S%\5\185\137\18M\200\14\15Y\232\251\5{\28\17\186\92\134Ak:.\141\14C\18\14\180t\214\14@\0\247Kb\30\185\234\186\155\4\28\219\189~\0$0/\141wa\248\249\181K \229\135\194}\196\185[\185\4\13\130_\142\244\185V8\193\152\31\184&\221\13232-\129\224!\187\192\239\0920wk\5\154\1\228\203-4&\193\177)\174w\199\162\228\146\164U\154\145\235\143\7DC@\0347\19\144\212eurS\17Q\21\136\141\134d\27\184\2<\128\191;\128\129\131\252g\1655\242\241\165Z\177zu\164\255\166U\249oU\167\189\242\167\238\185a9O\10\173H\129\154\164\92\1860\197\166K\10[|DZrXrug$t\2159\140rU8\239:\131\209\1D\179;\182\147\179,<\217cO\21!C+J\184\226\154k\164\17\178t\136\30\2343\163\188\248<\210]O\1520n\209\153\5\23\92h\24\177\21\194\202n\0\204h(D\16\17\2429Ox\208cy\223p\202;R\18K\34\21\16\202\0L\209\143\212\239\11v>\194`\2059Q2\136\235\167\162\8 \239~\164\198\254\13_\174`i\127\228\149\146C\92\13\193\6P\236~\196\203\2149\167U'\190%\174\135\16T\170\224\178\251\29\222\172\220=\140y\195\14\145\250\214Foh\206|\196\142\171\205Y`j@(\148|\130RED8\239\222\132PJ\236s\29\200\222\28\0171\226\205\26\92\255\215\196$jE\232\2286(\213D\4!/\215\18{\188T\223^\169\3\194\144\193\145\3\213\171V\199#c\18DQ\2\153\187\25q\188\182\248\235\152\145Q\246\171X\5\2\193\227\181\134\128\143\139j\24X\155n\130\144\195\181\0028T\189\212J\224h\237a\240Q\149\4\132\14\178\14\215\14\224P\173\3\213gP\216z\220Y;\128\29c\192\165\188\224~\195\7cU%l\191\218Z\2227\143\0\13,\29\24\215\4\23\223+O\6\130\195\134bm\20293\221r\196\191+\131\1521\183u\153\209^E\243g\250\200VJ\8\1563\2271\251\21-\1758#1Z&<g\151\167\165v{\230\158j`\24a*Fv\2045\00911\11\18\22\196\196$\156\234\211\1f\247\167\21-\175+\204\154\213Ssr\250T\5\150\137\250\234\236\149\228\204\168\161/\195\142\179\154\150\178B\6\29\179\227\27\230$\202\131\197H\29\213,\159=-@M\140\184g\2497V\207\230\220t\1\144BA\176Yp\157j\7*u\128\185|\149\235}\249]i|\250\1620Y\228\213\214\192\202n\18\171\225\173\138\232e\1616\154\170\204\231\214j\153=\205\179\163\252s\183\214\247&\2451\225u\175l_\246nW\209K`4\147\218\1364\159\14\20249\210wQ\197\10\0185\165\206\216.\246\7\22\202\148\183F\211/\172\179AB\255d\190,\183\5\251\134?\181C\14\161\14\0\230\215[+\149W\0\164\150\193+\204\253\34\161B\20Q\232^ \216\181\198\181[xW\232\248z\153S\230\215+;M3\167`\169F7V\8\21\169\244,\255\137\212\179'\22\128'*\156\141\172\182\203gf\136w\163W\134\186>\251Of\146\7\8\182\24\240\27_\233\230\15HX\176\165\222\21\8\238\177\2056\130\151l[\0\134\28\242\19C\134\133\182\17\135<2\218}\199;\222s\135\228\142;\27\192\29\3`\136\228\159\134S\222g\196-C\182\25\18\18\178\205=\254\193\11\237\235R\222+\245\0119\228W`\168Z\142\8\185\199\177u\250v\198\255x\207\31H\222\195\18@1/Xf\5?\22|\220\140\11%\180]&\150\135;#\182l\226\13\23j\213\11&:\248\200\174/\173\204\160!1\217\231\133\242hm\158\255\20x\216\161r\144\18r\194USb\146[\174\132+\166\1576hO\145H\190\239\2082d\202\149:g&\171\236@\14b\137\2405S\211bW^ouij\2142z\152\242\218\248\246Fo(UA\225\188U\10\23\26\226\172u\244\231H\18s\249\21\151!\192\157^\11\240'\240;s\254\213\144\239&\2201d\8\12\152W\198HYL\2453\177\234\254\174\185@\145\251\177\148\132\152K\30\21\2\143\92\253bcCS\16\215\1565_p\204%\177U\170\146]\138T\249\146\140*#\192\148\164P\168\140*&,\229\132w\133\165'\219\202\245\249\1\21IBX\138\18\178y\13;\29\242\147\149\17EKHf\150[\211\21w\201\164\14Tj\170\165\205\155\215\171o\210\203\182\239\9z\30\211\92\229\152\167\236\183e#\17\164\165H\232\138K0j\8g\192\129V\210\215$D\150\247\147\171\158\160(Z\195\164r=\152\239&\149\150P\186\219\180J;\22398\220^\165<\146>[Ui\27\136\160\131\234\196\13\160d#\132\164\253\184K\208*p\201\185%\220\174\0\150^\1785w\8Z'@2\231-!\169\2\17[3\157\234\187\212(N\164\164\132\196Lu\182\180\194A\166\20\201\9sm|m\211\156\232\187\208\26gH\202\183\229\240\163\175\29\144jT#\0301\225\136\7j\209\165\186\10\146\168\177\199H\198*/\134w\204\152\26{F\31\181kV\2207\171\222-l2\228\157\206V\183\31j\1817-\187\219\138\142g\171\251\237\156\246wC\14NV\11>\238?L\165\203\147\213\194\201?<8\255O+'\238\219\31\227\241\0<\0\15\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15\248=#\15\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15x\254\1\207?\224\249\7<\255\128\231\31\240\252\3\158\127\192\243\15\248c<\30\128\7\240\201\1\252\31D\27\162\23)G\132\127\0\0\0\0IEND\174B`\130",["TracerArrows"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\6eIDATx\218\237\154=h#G\24\134\31+k\24\193\29H\144\194.r\156\154\128S\4\228\226\192)S^\25ww\233\156\206\2159E W\28\196\165S\4\236RE\138\164\8\220\21\9\231\210\165T\4\228\210E\138-\174\144!\133U\8v\138\13N\177\163\209\204\236\236zWNp\243\1731Z{g\231}w~\190ov\244l\220\210\226P\128B\161\128.\10\197\17\187\188D\3\154\12\1416\231\141\143d-\249\174\249\220a\0318d\228IjTs\11\201\154\242=\186lq\6\192K4\239\200\28\209\22\22\146V\242x\242#{\245\0008\231\134^{\11\201Z\242}\148#\15\25\7\92\193:\22:\173\228\251\230\233\21\167^\137.pb\140\245\236\8)\238\186\183\1e?\151#\160\199)\253H\201\145\177P\180\19\205,t\26v\1292\207\223\167\199qT\190\176P\148ha\161\211x\236/\229\143\24\212\148?5mT\148o`\161\211Z~\183\246\142>\167\206(PA7\1824\224\207\252>\138\175\216%\243\202\156pR\178pl\198B\2233\209\218\128+_T\248\156}3\226\139\169\7\239\209h\142\205_\203c\192Q\201B\165\141\143\2224\145W<\2309\7^\137M\166\252a\162\255\7\158y\215\182\25p\201\0069\155\228\0\228$\230\172\145\129P\190\207\128\239\200\216t\202L\249\149\140\5\26\152q\237\141\141\140'\192\21\155\228\252c\254Wa!f\160,\223\227\12<\249\25?\177`AN\142\6\254\6>\181\0227\129\207X\144\178\9\245\22\202\6\150=\246\136.\138G\244\233ya\23\224\1347\166\241srr@\243\129m\158x\165vY\144\146\147\212Y\8\13\172\230\238c\27\245\127.\201\1916\242\154\156\143\153\00399Wl\179\237u\1963\254D\215[\232\212D\190X\212\7\28y\216c`\147\142f\196\172\34C\168\170\12\209\169\9<\241\168\127\232\200\15\1533g\8\246\127\199\220D3D\17\158\239\136\3a\224\137E\253C+\14Cs\215\156=\199\194\235\136\5\229\196\198\160\13:\145\230/\198\190\10\162~\6\28;\171\190\161\201\249+\11X\11\229\12\2093mZ\138\141\157R\223c\186\224\251 \234w\25\145Z\249\29+\191l\133\161\185\162\209\28F2\196\178m\131\236\208\9\242~\225\178\203\139R\212\0311\182\131m\7\229\200/\143z\11'6E\171\170.X=\127,\234Om\245O#\242\202\12\202\149\133r\134\248!\150\154\226\211\240E\208\248S\206m\213[\244\29ym\215}\133\133\29[.e\20\140\251]\211\186\181\6\34E\1522\178c|\139\129\247\244\202;\215(c\0014\227R\4\141\172\14\238^\146\205\28y\197\128\185\243\244\1381c\231M\168\176\240\212\14\2131\239\131\142h\180\30\200*\194n\17xV\242=\174\208h.\232y\22\250lY\11\239\152\198\3P\181\1\237\201\127\235\133]_>\181\211r\18X\24\24\11\26\205\25\211\232\163U\24\200<\11\175*\229\21)\151\246\234\140\137\243\26\162\152\219\12\161\209\252\200\204\138\151^]\235Z\224\192y\215\29\6\242\218\200gd\220\160II\189VXf\136\194\194+n\188I}\199\24\208F\254\218\233\251\240\221\247\220\136\23\2153\224\178d\193\205\16_\155\12\161\235\186@\155g\210\2449&%3n\135N\216]\202c\197\177-1!\13:b\207<sF\198\1909\215\190\137\213\130$\1\18\18\18rr~\179\139\135\207I<y\248\221T\132]\17\229@B\206\181\233\251\196\212\184\224\19Rs\231\130\191\1521\183\1398\179,\217\184\141\133\226U\212\222u\194n\241yn\247B\220\249\143\2217y^\186cl\199Bf\207\236\189\157\232\0\92n6\148\147NL\30\167\218\162\196\178#\138\207/Je\157\191\235\34\225N\16\245{\92\148\228\181Sa\241\140pn\165]\11\241HSc`\232E}M\143\9\243\146<^\147VYP|\217\238\213\172\203N)\234OHm\215\232\232\148r{\250<H\213\202\204\136\134\6\6\165\168\159Zy\29\149\15[!\150!\246\154g\195\157\160\241S.k\229c\1730\143d\136;[@\1492B\17\245'\141\228\253\238\201H\189\12\129\29\19\21k\194p\211i\21\247&N\34\161v\31\212\31\148Y\144!\162[\21u\251\3\203\176\155\5}\92w\132\22.\3\11\186\249>\225:\242\171\232\167\237D\156\0\219\213\22:\149\189\8\2406\216\128n\182\253\170\189\1\153q\17Y\1947X\15(\206\29\217v{\224\225]o=\11\250\238P\92D\179\217\154\242\190\133\226\231\151\170\249\211\137\222\216g\204\204\222\220^\222OP\218\180\130\138Y\216\184-\199\1\197\144\203H\127\182?\2529?\224\134\235\176\190\152\129\186u\242z\22jj\236\220)u\31\249\0065n\220\214\185\190\159x\163\0267ny\216\163\131\24\16\3\15|$\255Y\136Ys\202\1747\13\149w\166\239c\34\185g\132\247C\140jo\161}\11\168\224\151\181W\13k\25P\206\171h\215[A\148^;\255\143.(\243\3\135\12\249\198\172\31\179\246_\222\223\151\31\216\229%p\196\217C\241\3'@\198>\243\135\228\7\186\194\15\8? \252\0\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8?\128|y-\6\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\248\1\225\7\132\31\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\248\1\225\7\132\31\16~@\248\1\225\7\132\31\16~@\248\1\225\7\132\31@\190\188\22\3\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15 \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\194\15\8? \252\128\240\3\200\151\215b\0\225\7x\0~\224\222&\2141\224GxU\187T\23~\224\206\227_I\157\252C\141\28!a\0\0\0\0IEND\174B`\130",["TracerDNA"] = "\137PNG\13\10\26\10\0\0\0\13IHDR\0\0\0@\0\0\1\0\8\4\0\0\0\169O\184\141\0\0\6\194IDATx\218\237\154+\151\163J\16\128\191\221\131h\28\184\224\6\201:\226&?~e\226\0067H\198\129\11\142v{\5E\211\188\18\200\2049\215\20\231\172\216{\151TQU]\175\254~\253c\231c\0\131\193\16c\136\137\184\240NFAEEECG\139\165\195b\177\128\221\243\179\193a\241!\6\227\196\223\184bI\1\1680\251\132\30W`.>\229\194;\0097\174TX \197\136\10\195c\247\169\243\251\176\248\200\137\191\242W\196\151\148\196ddD\179\183~\192\2\243\175\207\184\144\147p\229F%\223\10\21\144\201\27\141g\129\167V\8\14\138\207\185p\193\240\151\194\19\15P\2\169D\195\1\21~\253{E\252\149b\227\141\4\248\228\139JN\3\207\206\195#\5\182\197o\249\214\18S\30S!x\34\158\133\248\242\201\9\175\156#\170=\142\8\158:`*\254\131\27\5\20895\172\247\175\7'\244*t{b!x |p\128!\227LN\196\149\27\5\221\170a\173\188\213\127\247\252D\244\191f\247*0M\187\153\156\251\130\130\130\187\136\238V\222\235\8E\5C\234\14\168\153Xj\135\2\211\224K9\147\147r\227*\226\173\216`\250\163f\18\7\6\200D\213\218\169\176b\131\224\161\248\136\132\156\1563WJJj'\222>\250*\207\10\253\191\172\229wWT\8\30\6_L\206\153\140OJ>\168\176X\238\224\20`\22\3\254SK\213@\222\178\18\0053\21\130\141\224C\130/#\163\165p\226\187\137\248\165\11F\1\13!\134\144\196\149g\158\7\225<\24822\12\31\148\148\158\241\237\170\223\151O\141!$\227D\231\142\228\194\13\235.\0081$dd\252\17\2393\17\187\167\234w\162BD\138\149Ve\229\237`\229\251C\207\252\159\148b|6\34~+\135\132r\2\34\12\9-\150\214\203\23v\203\5F\212H%\155\245\205\214^\209\2034fi\8\1379\209q\247\220\240\192\5}\244\247\10\148|If\235\227\23\186]*\132\158\18\150;5)-\9\173K_\206\6\193J\0\26\222HIi\169D\188\175\194\145\30rH\1991-\17\17\201\242\252\204c \4\18\18\18N\1484r\146\191\255\220Iii1\243\20\190v\12O$\156\176\212\188\241\246#\226-1\21\17\17\145+b\226\132\181S\16s\34\161>\222b?\177ALCL\179~\10\198\163\147\144\16\19SRQ\204r\255\206a\195\139\149!\173G\164$D\24\34\186\237 \4#\134\186s\167]d\191n\231\215\246ey\170\146\197b\1360\146!6\130p8\134--w\172\27\183\246\127\253\152p\167\127\239\176\132\132s\213\230y &\194`\188\186o\189\14\136\151T\232\243\135\165#\150c\222=\174\134\161\24\204\238\174\254\235q\2247b\198\169\212KpQ\245{\229EC81\187\221\232\0\158Y\192\174\148n?A\1535\11\212\20X**\233\127\252\230\243\168\5|7\196\210W_1\174,-\92`g\1bgqo\14\159}\227e\151\229\127\183K\23\248\2256f\134WD/kB\136\153d\148\133\5\172\215>[OG\243\141\2367v\23F\138\243b\160\9VB\199b\165\159\179\27\167z\191\2\161;WFb\191\149\6uf\129\161S\11\233\232\232\136\229\213\193|\221K\10\132\147\157RD=\25h\236\154\5:\233\223\140\235\142\248\166\255\141\236\148\250\250\210z\141\217FG\212\138\10\145\155r\127\226\137\165\190\2123+\204\20\232}}\231\196\1573\247oZ`\218\15$\2124\146\226\217\202\3}\28\180KC}\251\13704\2124\243\186\18\172\20\143>R?\8\169\168\188\163\179\167'0\139\241.\34\230\157\132\134\154\154\218\237\22\236\186\11\134\132\28\209\146\16\17\209L*\2\187\251\130q\200KI\137\184Q\241\229\142\249\147\253@?P\212$\180\210J\219Ib\182;\218\242qm\245F*\235\220\251r\175\176\22\3C+=\14\20\227w\239\233\12\1404]\189\239\199\1\167r\245\209>:\134HB\242\231\186\202\251?\219\149\209\204\234H?a\141\243\229\188\191\2208\134\195\4\196d\174[\170\176\174\184\15346\227|Y\202\249\127\186!\153\186\161\239\225R:\167\130?\219\218\141>\216\200h\246F\198\31,\165|\255}m\145\31<\248\154q\203\145be\194\183\147fkk.6n\183\20Q8\243\175\186/Xm&\173\248\243.\245 \155\4\206\214\206\207x\217?\229,\222\255\144\213\214Fk\27l\244\179\131?k\249\201T\214\242\251\214\154\253r#\231\131\130\130\154v\251\30%\216l\169\0073\215nc\128\23\140K\27\24\175\252\230\92\200\169\220n\233\1935N\240\176\132\244?\220\184\140f\189\139\25\191G\8'.\200\201\201\169\185q\221\14\190\231A\232\2397\135\205F\234Bs\222\172\141\29\127\206;g\217\172\149\147\180c\143-\171\167+\230\134\208e\245\236a$d\156\177\92\185z\163\237K\235\250\185\10\189\247\255py\208'Xb\178\13\241\246\149+\1555\21\178\135\213`)\254\201\29\226\175\127G\134\139\144\19\25\169t\10\211\178\155\144s9*~\207\173\217<\22\250`\204\220B\186\255\147\240\206\133\154\226\152\248}\23\151~n\132V\210Q\230m\193\7\241\195E\230\129\11\220`\247\172?\14\217-%V\246\200\21\144rq\231\190:z\127\28\28X7\248u\176r7C\134\11\239\148\220\184N\238\19v.5\246*\176T\167\17G\164\228\34\190=.\254U\5\198\187\129\148\139\196}\235\13\158\252\244\237\249Z\217\25.\240\251\1763\175\206\17\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\128\242\3\202\15(?\160\252\192\255\206\15\252\7\16\2549ss\25v>\0\0\0\0IEND\174B`\130"} do
local ae=`Onyx/{ac}.png`writefile(ae,ad)ab[ac]=getcustomasset(ae)end end local
ac=a.load'c'local ad=_P.vers if ad==nil or ad==''or ad=='v0.0.0'then ad=
'local build'end if aa.Files and not isfolder'Onyx/Configs'then makefolder
'Onyx/Configs'end local ae=ac.new{Title='Onyx',Folder='Onyx',ConfigFolder=
'Onyx/Configs',Script='Onyx',Build=`{_P.cfg} {ad}`,Version=`{ad} ({_P.cfg}), built {
_P.genDate}`,Theme='Onyx',Logo=ab.logo,TintLogo=true,Supports=aa}local af={}
local ag=ae.Destroy function ae:Destroy()for ah,ai in af do task.spawn(function(
)local aj,ak=pcall(ai)if not aj then warn('[Onyx] unload:',ak)end end)end table.
clear(af)ag(self)end local ah={Flags=ae.Flags,Interface=ac,Window=ae,Icons=ab,
OnCleanup=function(ah)table.insert(af,ah)end}do local ai={}local aj=false local
ak=coroutine.create(function()while true do aj=false local ak=table.remove(ai,1)
if ak then pcall(ae.Notify,ae,ak)else coroutine.yield()end end end)function ah.
Notify(al,am)table.insert(ai,if type(al)=='table'then al else{Text=al,Icon=am or
'check'})if not aj and coroutine.status(ak)=='suspended'then aj=true task.defer(
ak)end end end do local ai=coroutine.create(function()ae:Destroy()end)local aj=
false function ah.Unload()if not aj then aj=true task.defer(ai)end end end
function ah.AddSettings()ae:Category'Miscellaneous'local ai=ae:Tab{Name=
'Settings',Icon='gear'}ae:BuildSettings(ai)local aj=ai:Section{Name='Script',
Icon='gear',Side=1}aj:Button{Name='Unload',Confirm=true,Callback=ah.Unload}end
return ah end function a.e()local aa={}local ab=game:GetService'Players'local ac
=game:GetService'UserInputService'local ad=ab.LocalPlayer local ae=function(ae,
af,ag,ah)for ai,aj in ae do if not aj(af,ag,ah)then return false end end return
true end local af=RaycastParams.new()af.FilterType=Enum.RaycastFilterType.
Exclude local ag local ah aa.Marks={}local ai=function(ai,aj)if next(aa.Marks)==
nil then return nil end ai=ai or aj and ab:GetPlayerFromCharacter(aj)return ai
and aa.Marks[ai.UserId]end function aa.IsSpared(aj,ak)local al=ai(aj,ak)return
al~=nil and al.Whitelist==true end function aa.IsPreferred(aj,ak)local al=ai(aj,
ak)return al~=nil and al.Target==true and al.Whitelist~=true end function aa.
Allowed(aj,ak)return not aa.IsSpared(aj,ak)end function aa.IsVisible(aj,ak,al)
local am=workspace.CurrentCamera.CFrame.Position local an=ad.Character if an~=ag
or aa.Vehicle~=ah then ag,ah=an,aa.Vehicle af.FilterDescendantsInstances={an,aa.
Vehicle}end local ao=workspace:Raycast(am,al.Position-am,af)return ao==nil or ao
.Instance:IsDescendantOf(ak)end local aj=500 local ak={'HumanoidRootPart'}
function aa.GetClosest(al)local am,an,ao=al.Radius,al.Filters,al.FOV local ap=al
.Parts or ak local aq=workspace.CurrentCamera local ar=ac:GetMouseLocation()
local as local at local au=math.huge local av=0 local aw=ao or aq.ViewportSize.
Magnitude/2 local ax=am or aj local ay=ad.Character local az=ay and ay:
FindFirstChild'HumanoidRootPart'if not az then return nil,nil,nil end local aA=
az.Position local aB=function(aB)local aC=aB.Position local aD=(aC-aA).Magnitude
if am and aD>am then return nil end local aE,aF=aq:WorldToViewportPoint(aC)if
not aF then return nil end local aG=(ar-Vector2.new(aE.X,aE.Y)).Magnitude if ao
and aG>=ao then return nil end return{Part=aB,Mouse=aG,World=aD}end local aC=
function(aC)local aD for aE,aF in ap do local aG=aC:FindFirstChild(aF)if aG and
aG:IsA'BasePart'then local aH=aB(aG)if aH then if aD then table.insert(aD,aH)
else aD={aH}end end if not al.ClosestPart then break end end end if aD and#aD>1
then table.sort(aD,function(aE,aF)return aE.Mouse<aF.Mouse end)end return aD end
local aD={}local aE=function(aE,aF)if not aF then return end local aG=aC(aF)if
not aG then return end local aH=math.huge for aI,aJ in aG do if al.Score then aJ
.Score=al.Score(aE,aF,aJ.Mouse,aJ.World)elseif al.Mode=='Mouse'then aJ.Score=aJ.
Mouse elseif al.Mode=='Player'then aJ.Score=aJ.World else aJ.Score=aJ.Mouse/aw+
aJ.World/ax end aH=math.min(aH,aJ.Score)end table.insert(aD,{Player=aE,Character
=aF,Entries=aG,Least=aH,Rank=if aa.IsPreferred(aE,aF)then 1 else 0})end for aF,
aG in ab:GetPlayers()do if aG~=ad then aE(aG,aG.Character)end end if al.Extra
then for aF,aG in al.Extra do aE(nil,aG)end end table.sort(aD,function(aF,aG)if
aF.Rank~=aG.Rank then return aF.Rank>aG.Rank end return aF.Least<aG.Least end)
for aF,aG in aD do if aG.Rank<av or(aG.Rank==av and aG.Least>=au)then break end
local aH,aI=aG.Player,aG.Character for aJ,aK in aG.Entries do if not an or ae(an
,aH,aI,aK.Part)then if aG.Rank>av or aK.Score<au then as,at,au,av=aI,aK.Part,aK.
Score,aG.Rank end break end end end return as,at,if as then au else nil end
function aa.BuildFilters(al,am)local an={aa.Allowed}for ao,ap in al do if am[ao]
then table.insert(an,ap)end end return an end return aa end function a.f()local
aa={}local ab=setmetatable({},{__mode='k'})local ac=150 local ad=0.16 local ae=
24 local af=0.25 function aa.Record(ag,ah,ai)local aj=ai or ad local ak=if ai
then math.ceil(ai*240)else ae local al=os.clock()local am=ab[ag]if not am then
ab[ag]={Points={{Time=al,Position=ah}},Velocity=Vector3.zero,Time=al}return end
local an=am.Points local ao=an[#an]local ap=al-ao.Time if ap<=0 then return end
if(ah-ao.Position).Magnitude/ap>ac then am.Points={{Time=al,Position=ah}}am.
Velocity=Vector3.zero am.Time=al return end local aq=am.Spare if aq then am.
Spare=nil aq.Time,aq.Position=al,ah else aq={Time=al,Position=ah}end table.
insert(an,aq)while#an>ak or(#an>2 and al-an[1].Time>aj)do am.Spare=table.remove(
an,1)end am.Velocity=nil am.Time=al end local ag=function(ag)local ah=#ag local
ai,aj=0,Vector3.zero for ak,al in ag do ai+=al.Time aj+=al.Position end ai/=ah
aj/=ah local ak,al=0,Vector3.zero for am,an in ag do local ao=an.Time-ai ak+=ao*
ao al+=(an.Position-aj)*ao end return if ak>1e-6 then al/ak else Vector3.zero
end function aa.GetVelocity(ah)local ai=ab[ah]if not ai or os.clock()-ai.Time>af
then return Vector3.zero end if not ai.Velocity then ai.Velocity=ag(ai.Points)
end return ai.Velocity end return aa end function a.g()local aa={}local ab=16
local ac=1e-4 function aa.Solve(ad,ae,af,ag,ah,ai)if ag<=0 then return nil,nil,
nil end local aj=ai or 15 local ak=ae-ad local al=ak.Magnitude/ag for am=1,ab do
local an=ak+(if af then af(al)else Vector3.zero)-ah*al^2 local ao=math.min(an.
Magnitude/ag,aj)local ap=math.abs(ao-al)<ac al=ao if ap then break end end local
am=ak+(if af then af(al)else Vector3.zero)-ah*al^2 if am.Magnitude<1e-3 then
return nil,nil,nil end return am.Unit,al,ad+am end function aa.Position(ad,ae,af
,ag,ah)return ad+ae*af*ah+ag*ah^2 end return aa end function a.h()local aa=a.
load'd'local ab=a.load'e'local ac=a.load'f'local ad=a.load'g'local ae=aa.Flags
local af=game:GetService'ReplicatedFirst':FindFirstChild'Framework'local ag=_P.
cfg=='Test'and not af local ah if ag then local ai=function()end local aj=
setmetatable({},{__index=function()return ai end})ah={require=function()return
aj end}else ah=require(game:GetService'ReplicatedFirst'.Framework)end local ai={
'Abstracts','Classes','Configs','Entities','Interface','Libraries'}local aj=
function(aj)return setmetatable({},{__index=function(ak,al)local am=ah.require(
aj,al)rawset(ak,al,am)return am end})end local ak={Framework=ah,Missing=ag,
SpectateTarget=nil,SpectatePosition=nil,RealView=nil}for al,am in ai do ak[am]=
aj(am)end function ak.MuzzleSpeed(al)return(al.FireConfig.MuzzleVelocity or 0)*
ak.Configs.Globals.MuzzleVelocityMod end function ak.ShownName(al,am)return if
am then al.DisplayName else al.Name end function ak.ActiveGun(al)local am=al and
al.EquippedItem if am and am.Type=='Firearm'then return am end if al and(not am
or am.Type=='Melee')and ak.Holster then return ak.Holster.Gun(al)end return nil
end ak.Checks={['Visible Only']=function(al,am,an)return ab.IsVisible(al,am,an)
end,['Team Check']=function(al,am)return not ak.Interface.PlayerList:
IsSquadCharacter(am)end}local al=function(al)local am,an=pcall(ak.Classes.
Animators.find,al)return if am and an then an.States else nil end function ak.
HoldsGun(am)local an=al(am)local ao=an and an.EquippedItem local ap=type(ao)==
'table'and ao.ItemName or nil if not ap or ap==''then local aq=am:FindFirstChild
'Equipped'local ar=aq and aq:FindFirstChildWhichIsA'Model'ap=ar and ar.Name end
local aq=ap and ak.Configs.ItemData[ap]return type(aq)=='table'and aq.Type==
'Firearm'end function ak.AimsAtMe(am)local an=al(am)local ao=an and an.Zooming==
true and an.LookDirection if typeof(ao)~='Vector3'or ao.Magnitude<0.01 then
return false end local ap=game:GetService'Players'.LocalPlayer.Character local
aq=ap and ap:FindFirstChild'HumanoidRootPart'local ar=am:FindFirstChild'Head'if
not aq or not ar then return false end ao=ao.Unit local as=aq.Position-ar.
Position local at=as:Dot(ao)return at>0 and(as-ao*at).Magnitude<=math.max(4,at*
0.07)end ak.Checks['Armed Only']=function(am,an)return am==nil or ak.HoldsGun(an
)end ak.Checks['Aiming At Me']=function(am,an)return am==nil or ak.AimsAtMe(an)
end function ak.PriorityScore(am)if am=='Threat'then return function(an,ao,ap,aq
)local ar=if not an then 2 elseif ak.AimsAtMe(ao)then 0 elseif ak.HoldsGun(ao)
then 1 else 2 return ar*100000+aq end elseif am=='Retaliate'then return function
(an,ao,ap,aq)local ar=an and ak.ShotAtBy and ak.ShotAtBy(an)return if ar then os
.clock()-ar else 100+aq end elseif am=='Most Hurt'then return function(an,ap,aq,
ar)local as=if an and ak.EstimateHealth then ak.EstimateHealth(an)else 1 return
as*100000+ar end end return nil end function ak.GetLead(am,an)local aq=(if ae[
'Combat/Silent/Strength']then ae['Combat/Silent/Strength'].Value else 100)/100
local ar=ac.GetVelocity(am)local as=am:FindFirstChild'HumanoidRootPart'local at=
Vector3.new(ar.X,0,ar.Z)if not as then return function(au)return ar*au*aq end
end local au=RaycastParams.new()au.FilterType=Enum.RaycastFilterType.Exclude au.
FilterDescendantsInstances={am,an,workspace:FindFirstChild'Effects',workspace:
FindFirstChild'Characters',workspace:FindFirstChild'Zombies'}local av=workspace:
Raycast(as.Position,Vector3.new(0,-300,0),au)local aw=if av then as.Position.Y-
av.Position.Y else math.huge if(aw<4.5 and ar.Y<20)or(not av and math.abs(ar.Y)<
20)then return function(ax)return at*ax*aq end end local ax=al(am)local ay=ax
and ax.MoveState if ay=='Climbing'or ay=='Sitting'or ay=='Swimming'or ay==
'SprintSwimming'then return function(az)return ar*az*aq end end local az=
workspace.Gravity local aA=if av then-(aw-3)else-math.huge return function(aB)
local aC=ar.Y*aB-0.5*az*aB^2 return(at*aB+Vector3.new(0,math.max(aC,aA),0))*aq
end end local am={['Among-Us']=7227567562,['ar2 body']=2062015952,['ar2 head']=
2062016772,['ar2 limb']=6659353525,bag=364942410,bambi=8437203821,bamboo=
3769434519,bameware=7898991882,['bb hit']=4645745735,['bb kill']=2636743632,bell
=6534947240,bitchbot=5709456554,['bitchbot body']=3744371342,Blackout=3748776946
,body=3213738472,bonk=3765689841,bop=8829676038,bruh=4275842574,Bubble=
85730811347567,button=12221967,['carrier kill']=7139067012,Chomp=81906463817396,
click=8053704437,clink=711751971,['clutch kill']=7379106527,cod=160432334,crit=
296102734,['CSGO Headshot']=18315629371,Die=98450680047632,Ding=2868331684,[
'double kill']=6818527307,['doublekill 1']=1950547222,['doublekill 2']=130819307
,elevator=8322227967,emptygun=203691822,Exp=80611228518495,explosion=2101148,
fart=131314452,fart2=6367774932,fatality=7347423703,['fatality mkx']=6721975770,
['fatality original']=158012252,fortniteguns=3008769599,Gamesense=4817809188,
Gnome=115441166024380,['grenade hit']=5684745272,HEADSHOT=18362692980,headshot=
8418469749,Hitmarker=705502934,['hitmarker 2']=8543972310,['hl crowbar']=
546410481,['hl door']=4996094887,['hl elevator']=237877850,['hl med kit']=
4720445506,['hl revolver']=1678424590,['Mega kill!']=92723765069002,Minecraft=
6361963422,['MW2019 Killsound']=7644722553,Neverlose=8726881116,['nn dog']=
5902468562,OOF=79348298352567,['Osu!']=7151989073,['Plush toy']=136601315351295,
Quake=1455817260,Rust=1255040462,Sans=132322331764933,Snap=93172144688075,TF2=
8255306220,['Windows XP']=9066167010}local an={}for aq in am do table.insert(an,
aq)end table.sort(an,function(aq,ar)return aq:lower()<ar:lower()end)ak.HitSounds
={Ids=am,Names=an}local aq=function()local aq=workspace:FindFirstChild'Zombies'
return aq and aq:GetChildren()or{}end local ar={'Head','UpperTorso','LowerTorso'
,'LeftUpperArm','LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm',
'RightHand','LeftUpperLeg','LeftLowerLeg','LeftFoot','RightUpperLeg',
'RightLowerLeg','RightFoot'}local as={Head={Parts={'Head','HumanoidRootPart'}},
Torso={Parts={'UpperTorso','HumanoidRootPart'}},Closest={Parts=ar,ClosestPart=
true},Legs={Parts={'LeftUpperLeg','RightUpperLeg','LeftLowerLeg','RightLowerLeg'
,'LeftFoot','RightFoot'},ClosestPart=true}}ak.HitParts=as local at,au local av={
}local aw=function()local aw=workspace:FindFirstChild'Characters'local ax=
workspace:FindFirstChild'Zombies'local ay=workspace:FindFirstChild'Effects'if
not at then at,au=RaycastParams.new(),RaycastParams.new()at.FilterType=Enum.
RaycastFilterType.Exclude au.FilterType=Enum.RaycastFilterType.Exclude end if aw
~=av.Characters or ax~=av.Zombies or ay~=av.Effects then av.Characters,av.
Zombies,av.Effects=aw,ax,ay at.FilterDescendantsInstances={aw,ax,ay}end end
local ax=function(ax,ay,az,aA)local aB=az or 0 local aC=0 if not aA then aw()end
local aD,aE,aF=av.Characters,av.Zombies,av.Effects local aG=at local aH for aI=1
,32+aB do local aJ=workspace:Raycast(ax,ay-ax,aG)if not aJ then return true,aC
end local aK=ak.Walled and ak.Walled[aJ.Instance]if aK or(not ak.Libraries.
Raycasting.bulletCastLightFilter(aJ.Instance,true)and not ak.IsWindow(aJ.
Instance))then if aC>=aB or aJ.Instance==workspace.Terrain then return false,aC
end aC+=1 end aH=aH or{aD,aE,aF}table.insert(aH,aJ.Instance)au.
FilterDescendantsInstances=aH aG=au end return false,aC end function ak.IsWindow
(ay)local az=ak.Libraries.Entities local aA=az and az:Search(ay)return aA~=nil
and aA.Type=='Window'end local ay=function(ay,az,aA,aB,aC)local aD=Vector3.new(0
,ak.Configs.Globals.ProjectileGravity,0)local aE,aF=ad.Solve(ay,az,aA,aB,aD)if
not aE then return false end local aG=math.clamp(math.ceil((az-ay).Magnitude/60)
,1,6)local aH=aC or 0 aw()for aI=1,aG do local aJ=if aI==1 then aG elseif aI==2
then 1 else aI-1 local aK=if aJ==1 then ay else ad.Position(ay,aE,aB,aD,aF*(aJ-1
)/aG)local aL=ad.Position(ay,aE,aB,aD,aF*aJ/aG)local aM,aN=ax(aK,aL,aH,true)if
not aM then return false end aH-=aN end return true end ak.Arrives=ay local az={
{1,0,0},{-1,0,0},{0,1,0},{0.7,0.7,0},{-0.7,0.7,0},{0.7,0,0.7},{-0.7,0,0.7},{0,
0.7,0.7},{0.7,-0.7,0},{-0.7,-0.7,0},{0,-1,0},{0.7,0,-0.7},{-0.7,0,-0.7}}local aA
=3 local aB=function(aB,aC)local aD=ak.HitboxRealSizes and ak.HitboxRealSizes[aB
]or aB.Size local aE=aB.Position local aF=(aE-aC)*Vector3.new(1,0,1)local aG=if
aF.Magnitude>1e-3 then aF.Unit:Cross(Vector3.new(0,1,0))else Vector3.new(1,0,0)
local aH=Vector3.new(0,aD.Y*0.38,0)local aI=aG*(math.min(aD.X,aD.Z)*0.38)return{
aE+aH,aE+aI,aE-aI,aE-aH}end ak.Edges=aB function ak.PartsOf(aC,aD,aE)local aF={
aD}for aG,aH in aE or{}do if#aF>=aA then break end local aI=aC:FindFirstChild(aH
)if aI and aI~=aD and aI:IsA'BasePart'then table.insert(aF,aI)end end return aF
end function ak.Manipulate(aC,aD,aE,aF,aG,aH,aI)local aJ=aE[1]local aK=aB(aJ,aD)
local aL={{aJ.Position,aJ}}for aM,aN in aK do table.insert(aL,{aN,aJ})end for aM
=2,#aE do table.insert(aL,{aE[aM].Position,aE[aM]})end local aM=(aJ.Position-aD)
*Vector3.new(1,0,1)local aN=if aM.Magnitude>1e-3 then aM.Unit else Vector3.new(0
,0,-1)local aO=aN:Cross(Vector3.new(0,1,0))local aP=ae[
'Combat/Guns/ManipulationRange'].Value local aQ=function(aQ,aR)for aS,aT in aL
do if ay(aC,aT[1],aF,aG,aQ)then return aC,aT[1],aT[2]end if ay(aD,aT[1],aF,aG,aQ
)then return aD,aT[1],aT[2]end end local aS={}local aT={}local aU=0 repeat aU=
math.min(aU+1,aP)for aV,aW in az do if aT[aV]then continue end local aX=aO*aW[1]
+Vector3.new(0,aW[2],0)+aN*aW[3]local aY=aD+aX*aU if not ax(aD,aY)then aT[aV]=
true continue end for aZ,a_ in aE do local a0=a_.Position if ay(aY,a0,aF,aG,aQ)
then local a1=aD+aX*math.min(aU+0.5,aP)if ax(aD,a1)and ay(a1,a0,aF,aG,aQ)then aY
=a1 end return aY,a0,a_ end end table.insert(aS,aY)end until aU>=aP for aV,aW in
if aR then aS else{}do for aX,aY in aK do if ay(aW,aY,aF,aG,aQ)then return aW,aY
,aJ end end end return nil,nil,nil end local aR,aS,aT=aQ(0,not aI)local aU=0 if
not aR and aH and aH>0 then aR,aS,aT=aQ(aH,false)aU=aH end return aR,aS,aT,aU
end local aC,aD={},0 local aE=1 function ak.ManipulateShot(aF,aG,aH,aI,aJ,aK)
local aL=aH[1]local aM=os.clock()local aN=aC[aL]if aN and aM-aN.At<aE and table.
find(aH,aN.On)then if aN.Through>0 and ay(aF,aL.Position,aI,aJ,0)then return aF,
aL.Position,aL end local aO=if aN.Shift then aG+aN.Shift else aF local aP=aN.On.
Position+aN.Offset if(not aN.Shift or ax(aG,aO))and ay(aO,aP,aI,aJ,math.min(aN.
Through,aK or 0))then return aO,aP,aN.On end end local aO,aP,aQ,aR=ak.
Manipulate(aF,aG,aH,aI,aJ,aK)if not aO then aC[aL]=nil return nil,nil,nil end if
aD>50 then table.clear(aC)aD=0 end if not aC[aL]then aD+=1 end aC[aL]={At=aM,
Through=aR,Shift=if aO~=aF then aO-aG else nil,On=aQ,Offset=aP-aQ.Position}
return aO,aP,aQ end local aF,aG={},0 local aH=0.25 local aI,aJ,aK=-math.huge,0,2
function ak.Reachable(aL,aM)if not ae['Combat/Guns/Manipulation'].Value then
return nil end local aN=os.clock()local aO=aL[1]local aP=aF[aO]if aP and aN-aP.
At<aH then return aP.Part end local aQ=ak.Classes.Players.get()local aR=aQ and
aQ.Character local aS=ak.ActiveGun(aR)local aT=aR and aR.Instance and aR.
Instance:FindFirstChild'Head'if not aT or not aS or not aS.FireConfig then
return nil end if aN-aI>=0.1 then aI,aJ=aN,0 end if aJ>=aK then return if aP and
aN-aP.At<1 then aP.Part else nil end aJ+=1 local aU,aV,aW=ak.Manipulate(aT.
Position,aT.Position,aL,nil,ak.MuzzleSpeed(aS),aM,true)if aG>100 then table.
clear(aF)aG=0 end if not aF[aO]then aG+=1 end aF[aO]={At=aN,Part=aW}return aW
end local aL,aM=(-math.huge)local aN=0.04 local aO=true local aP=function(aP,aQ,
aR)local aS=ak.Classes.Players.get()local aT=aS and aS.Character local aV=aT and
aT.Instance and aT.Instance:FindFirstChild'Head'local aW=ak.ActiveGun(aT)if not
aV or not aW or not aW.FireConfig then return ab.IsVisible(aP,aQ,aR)end local aX
=if ae['Combat/Guns/Wallbang'].Value then ae['Combat/Guns/Wallbang/Max'].Value
else 0 return ay(aV.Position,aR.Position,nil,ak.MuzzleSpeed(aW),aX)end function
ak.GetTarget(aQ)local aR=os.clock()if not aQ and aM and aR-aL<aN then return aM[
1],aM[2]end local aS=ae['Combat/Silent/FOV/Enabled'].Value and ae[
'Combat/Silent/FOV/Radius'].Value or nil local aT=ae['Combat/Selection/Checks'].
Value local aV=table.clone(aT)aV['Visible Only']=nil local aW=ab.BuildFilters(ak
.Checks,aV)if aT['Visible Only']then table.insert(aW,aP)end local aX=aT[
'Include Zombies']and aq()or nil local aY=ae['Combat/Selection/Target'].Value
local aZ=if aY=='Near Crosshair'then'Mouse'elseif aY=='Nearest'then'Player'else
'Both'local a_=ae['Combat/Silent/Part'].Value if a_=='Mixed'then if aQ then aO=
math.random()*100<ae['Combat/Silent/HeadChance'].Value end a_=if aO then'Head'
else'Torso'end local a0=as[a_]or as.Head ak.AimNames=a0.Parts local a1={Radius=
ae['Combat/Selection/Distance'].Value,Filters=aW,FOV=aS,Extra=aX,Mode=aZ,Score=
ak.PriorityScore(aY),Parts=a0.Parts,ClosestPart=a0.ClosestPart}local a2,a3 local
a4=aM and aM[1]if ae['Combat/Silent/Sticky'].Value and a4 and a4.Parent then
local a5=table.clone(a1)a5.Filters=table.clone(aW)table.insert(a5.Filters,1,
function(a6,a7)return a7==a4 end)a2,a3=ab.GetClosest(a5)end if not a2 then a2,a3
=ab.GetClosest(a1)end if not a2 and aT['Visible Only']and ae[
'Combat/Guns/Manipulation'].Value and ae['Combat/Silent/Enabled'].Value then
local a5=table.clone(aT)a5['Visible Only']=nil a1.Filters=ab.BuildFilters(ak.
Checks,a5)a1.ClosestPart=false table.insert(a1.Filters,function(a6,a7,a8)local
a9=if ae['Combat/Guns/Wallbang'].Value then ae['Combat/Guns/Wallbang/Max'].Value
else 0 return ak.Reachable(ak.PartsOf(a7,a8,a0.Parts),a9)~=nil end)a2,a3=ab.
GetClosest(a1)end aM,aL={a2,a3},aR return a2,a3 end return(ak)end function a.i()
local aa=game:GetService'HttpService'local ab=a.load'd'a.load'h'local ac=a.load
'e'local ad=a.load'b'local ae='Onyx/players.json'return function(af)local ag=ab.
Window:Tab{Name='Ragebot',Icon='robot'}local ah=ab.Window:Tab{Name='Legitbot',
Icon='target'}local ai=ab.Window:Tab{Name='Weapons',Icon='bullet'}local aj=ab.
Window:Tab{Name='Targets',Icon='user'}do local ak=ag:Section{Name='Main',Icon=
'robot',Side=1,Needs='Hooks'}ak:Toggle{Name='Enabled',Default=false,KeybindName=
'Ragebot',Tooltip=
[[Targets anyone in range, on screen or not, and only bones a shot gets to with nothing in the way. Range, team check and zombies come from the Targets tab.]]
,Flag='Combat/Rage/Enabled'}ak:Toggle{Name='Auto Fire',Default=true,Tooltip=
[[Fires by itself while there is a target. Off: shots still go to the target when you fire.]]
,Flag='Combat/Rage/Fire'}ak:Slider{Name='Hit Chance',Min=0,Max=100,Default=30,
Suffix='%',Tooltip=
[[Holds auto fire until your spread gives at least this chance of hitting the bone. Lower it to shoot sooner, 0 fires at anything showing.]]
,Flag='Combat/Rage/HitChance'}ak:Toggle{Name='Force Head Hits',Default=false,
Tooltip=
[[A ragebot hit on the body counts as a headshot. Weapons > Always Head does it for every shot.]]
,Flag='Combat/Rage/Head'}ak:Toggle{Name='Auto Reload',Default=true,Tooltip=
[[Reloads by itself when the gun is empty, without turning on Auto Reload.]],
Flag='Combat/Rage/Reload'}ak:Toggle{Name='Best Gun',Default=false,Tooltip=
[[While it shoots from your inventory, uses whichever carried gun does the most to the target from here: a shotgun up close, a rifle far off.]]
,Flag='Combat/Rage/BestGun'}ak:Toggle{Name='Status Panel',Default=false,Tooltip=
[[A panel of the target, the bone, your chance of hitting it and why it is not firing. Drag it while the menu is open.]]
,Flag='Combat/Rage/Panel'}ab.RageCard=ab.Window:Card{Title='Ragebot',Icon=
'robot',Rows=7,Top=0.25,Empty='Waiting',Shown=function()return ab.Flags[
'Combat/Rage/Panel'].Value==true end}end do local ak=ai:Section{Name='Gun Mods',
Icon='bullet',Side=1}ak:Toggle{Name='No Recoil',Default=false,Tooltip=
'Removes the kick your gun and camera get when you fire.',Needs='Hooks',Flag=
'Combat/Guns/NoRecoil'}ak:Slider{Name='Recoil Reduction',Min=0,Max=100,Default=0
,Suffix='%',Tooltip='Cuts the kick by this share instead of removing it.',Needs=
'Hooks',Flag='Combat/Guns/RecoilReduction'}ak:Toggle{Name='No Sway',Default=
false,Tooltip=
[[Holds the gun still: no bob from walking, no lag behind your mouse, no dip on crouching. This is where a scoped shot points. Recoil is its own option.]]
,Flag='Combat/Guns/NoSway'}ak:Toggle{Name='All Fire Modes',Default=false,Tooltip
=
[[Every gun can switch between semi, burst and automatic. The server may not agree with modes a gun does not have.]]
,Flag='Combat/Guns/AllFireModes'}ak:Toggle{Name='Always Suppressed',Default=
false,Tooltip='No tracer and a quieter sound on your screen.',Needs='Hooks',Flag
='Combat/Guns/Suppressed'}end do local ak=ai:Section{Name='Bullet Mods',Icon=
'bomb',Side=1}local al=ak:Toggle{Name='Wallbang',Default=false,Tooltip=
[[Shots go through walls when a player or zombie is behind them. Missed shots still hit walls. The server may reject hits through walls.]]
,Needs='Hooks',Flag='Combat/Guns/Wallbang'}al:Settings():Slider{Name='Max Walls'
,Min=1,Max=20,Default=8,Tooltip=
[[The most walls one shot goes through. A path with more is left as a normal shot.]]
,Needs='Hooks',Flag='Combat/Guns/Wallbang/Max'}ak:Toggle{Name='Manipulation',
Default=false,Tooltip=
[[When a shot is blocked, aims at a part or edge of the target that is not, and if need be starts it from around your head where the way is clear. Targets it can reach behind cover are picked too. The server may refuse it.]]
,Needs='Hooks',Flag='Combat/Guns/Manipulation'}ak:Slider{Name='Shift Distance',
Min=1.5,Max=10.5,Default=4.5,Decimals=1,Suffix='st',Needs='Hooks',Flag=
'Combat/Guns/ManipulationRange'}local am=ak:Toggle{Name='Load Far Targets',
Default=false,Tooltip=
[[Shooting at someone far away builds the map around them and draws their character as if near, for a while. How often the server updates where they are is up to it.]]
,Needs={'Hooks','Upvalues'},Flag='Combat/Guns/LoadTargets'}am:Settings():Slider{
Name='Keep Loaded',Min=5,Max=60,Default=15,Suffix=' s',Tooltip=
'How long after your last shot at them.',Needs={'Hooks','Upvalues'},Flag=
'Combat/Guns/LoadTargets/Time'}ak:Toggle{Name='Shoot From Inventory',Default=
false,KeybindName='Shoot From Inventory',Tooltip=
[[Shoot a gun you carry without taking it out, while your hands hold no gun. The ragebot does it too, and Auto Reload reloads it where it is.]]
,Warning=true,Needs='Hooks',Flag='Combat/Guns/FromInventory'}ak:Toggle{Name=
'Always Head',Default=false,Tooltip=
'Shots on a player or zombie count as headshots.',Needs='Hooks',Flag=
'Combat/Guns/AlwaysHead'}end do local ak=ai:Section{Name='Reloading and Ammo',
Icon='cube',Side=2}ak:Toggle{Name='Instant Reload',Default=false,Tooltip=
'Finishes a reload straight away.',Needs='Hooks',Flag=
'Combat/Guns/InstantReload'}ak:Toggle{Name='Switch When Empty',Default=false,
Tooltip=
[[When your gun runs dry, takes out your other primary or secondary that still has rounds, instead of reloading.]]
,Flag='Combat/Guns/AutoSwitch'}ak:Toggle{Name='Auto Reload',Default=false,
Tooltip='Reloads by itself when your gun runs empty.',Flag=
'Combat/Guns/AutoReload'}ak:Toggle{Name='Keep Firing',Default=true,Tooltip=
[[Holding the fire button on an automatic gun keeps shooting after a reload, without letting go.]]
,Flag='Combat/Guns/KeepFiring'}ak:Toggle{Name='Auto Fill Mags',Default=false,
Tooltip='Fills empty magazines from the ammo you carry.',Flag=
'Combat/Guns/AutoFillMags'}ak:Slider{Name='Minimum Rounds',Min=1,Max=60,Default=
10,Tooltip=
[[A magazine is only filled when at least this many rounds would go into it.]],
Flag='Combat/Guns/MinFillRounds'}ak:Toggle{Name='Grab Ground Ammo',Default=false
,Tooltip='Picks up ammo within reach when you have room for it.',Needs=
'Upvalues',Flag='Combat/Guns/GrabAmmo'}end do local ak=ai:Section{Name=
'Hitbox Expander',Icon='cube',Side=2,Needs='Hooks'}local al=ak:Toggle{Name=
'Enabled',Default=false,Keybind=Enum.KeyCode.H,KeybindName='Hitbox Expander',
Color=Color3.fromRGB(255,90,90),ColorAlpha=0.6,Tooltip=
'Makes enemy heads bigger so shots land more easily.',Flag=
'Combat/Hitbox/Enabled'}local am=al:Settings()am:Toggle{Name='Visualize',Default
=true,Tooltip='Shows the enlarged heads.',Flag='Combat/Hitbox/Visualize'}am:
Segmented{Name='Material',Options={'Neon','Glass','Flat'},Default='Glass',
Tooltip='How the shown heads look.',Flag='Combat/Hitbox/Material'}am:Slider{Name
='Update Every',Min=0,Max=1000,Default=100,Suffix='ms',Tooltip=
'Higher is lighter on FPS.',Flag='Combat/Hitbox/Rate'}ak:Slider{Name='Head Size'
,Min=0,Max=100,Default=0,Suffix='st',Tooltip=
[[Edge length of the enlarged head. Anything smaller than the real head leaves it alone.]]
,Flag='Combat/Hitbox/Multiplier'}ak:Chips{Name='Apply To',Options={'Players',
'Zombies','Teammates'},Default={'Players'},Multi=true,Flag=
'Combat/Hitbox/Targets',Tooltip='Whose heads are enlarged.'}ak:Slider{Name=
'Range',Min=50,Max=2000,Default=500,Suffix='st',Tooltip=
'Only heads this close are enlarged.',Flag='Combat/Hitbox/Range'}end do local ak
=ai:Section{Name='Grenades',Icon='bomb',Side=2}local al=ak:Toggle{Name=
'Grenade Aim',Default=false,Tooltip=
[[Lands grenades on the selected target, leading it while it runs. With Silent Aim's Use FOV on, only targets inside that circle.]]
,Flag='Combat/Grenades/ThrowAim'}al:Settings():Slider{Name='Aim Hold Tail',Min=0
,Max=1,Default=0.4,Decimals=2,Suffix='s',Tooltip=
'How long the aim is kept after you let go.',Flag='Combat/Grenades/HoldTail'}ak:
Slider{Name='Range',Min=10,Max=150,Default=60,Suffix='st',Tooltip=
'Only targets this close are aimed at.',Flag='Combat/Grenades/Range'}ak:Slider{
Name='Tolerance',Min=1,Max=10,Default=2,Suffix='st',Tooltip=
[[Only aimed when the simulated landing is this close to the target.]],Flag=
'Combat/Grenades/Tolerance'}end do local ak=ag:Section{Name='Selection',Icon=
'search',Side=2,Needs='Hooks'}ak:Chips{Name='Hitboxes',Options={'Head','Torso',
'Arms','Legs'},Default={'Head','Torso','Arms','Legs'},Multi=true,Tooltip=
[[The bones it may shoot. Each is checked on its own, head first, then body, then limbs, and only one with nothing in the way is taken.]]
,Flag='Combat/Rage/Bones'}ak:Slider{Name='Multipoint',Min=0,Max=100,Default=75,
Suffix='%',Tooltip=
[[How far out from the middle of the head and torso it looks for a way in. Higher finds more, lower hits more surely. 0 is the middle only.]]
,Flag='Combat/Rage/Multipoint'}ak:Segmented{Name='Body First',Options={'Off',
'When Hurt','Always'},Default='Off',Tooltip=
[[Takes the torso before the head: always, or once you have them under half health.]]
,Flag='Combat/Rage/BodyFirst'}ak:Toggle{Name='Force Body',Default=false,
KeybindName='Force Body',Tooltip=
[[Never goes for the head while on. Give it a key to use it for one fight.]],
Flag='Combat/Rage/ForceBody'}ak:Dropdown{Name='Priority',Options={'Nearest',
'Crosshair','Threat','Most Hurt','Retaliate'},Default='Nearest',Multi=false,
Tooltip=
[[Nearest to you or to where you look. Threat: who aims at you, then who holds a gun. Most Hurt: who you have damaged most. Retaliate: who shot at you last.]]
,Flag='Combat/Rage/Priority'}ak:Toggle{Name='Reloading First',Default=false,
Tooltip=
[[Takes a player who is reloading before anyone else, whatever Priority says, if a bone of theirs is showing. Marked players still come first.]]
,Needs='Upvalues',Flag='Combat/Rage/ReloadingFirst'}ak:Slider{Name=
'Field Of View',Min=10,Max=360,Default=360,Suffix='\u{b0}',Tooltip=
[[Only targets inside this angle of where you look. 360 is everyone around you.]]
,Flag='Combat/Rage/FOV'}end local ak=function(ak)ak:Dropdown{Name='Hit Part',
Options={'Head','Torso','Legs','Closest','Mixed'},Default='Head',Multi=false,
Tooltip=
[[Closest takes the part nearest your mouse. Mixed rolls head or torso for each shot.]]
,Flag='Combat/Silent/Part'}ak:Slider{Name='Head Chance',Min=0,Max=100,Default=40
,Suffix='%',Tooltip='How often a shot goes to the head.',Flag=
'Combat/Silent/HeadChance',DependsOn='Combat/Silent/Part',DependsValue='Mixed'}
end local al=function(al)al:Toggle{Name='Predict Movement',Default=true,Tooltip=
'Leads moving targets.',Flag='Combat/Silent/Prediction'}al:Toggle{Name=
'Bullet Drop',Default=true,Tooltip='Aims above for gravity.',Flag=
'Combat/Silent/Drop'}end do local am=ah:Section{Name='Silent Aim',Icon='target',
Side=1,Needs='Hooks'}local an=am:Toggle{Name='Enabled',Default=false,Keybind=
Enum.UserInputType.MouseButton2,KeybindMode='Hold',KeybindName='Silent Aim',
Tooltip='Redirects your shots to the selected target while held.',Flag=
'Combat/Silent/Enabled'}local aq=an:Settings()if ad.Hooks then ak(aq)end aq:
Toggle{Name='Stick To Target',Default=false,Tooltip=
[[Keeps the same target for as long as it passes the checks and stays in the circle.]]
,Flag='Combat/Silent/Sticky'}if ad.Hooks then al(aq)end aq:Toggle{Name=
'Only While Aiming',Default=false,Tooltip='Only while you aim or are scoped in.'
,Flag='Combat/Shots/AimOnly'}aq:Slider{Name='Minimum Range',Min=0,Max=100,
Default=0,Suffix='st',Tooltip='Closer targets are shot where you aim.',Flag=
'Combat/Shots/MinRange'}local ar=am:Toggle{Name='Use FOV',Default=true,Tooltip=
'Only targets inside a circle around your mouse.',Flag=
'Combat/Silent/FOV/Enabled'}ar:Settings():Toggle{Name='Show Circle',Default=true
,Color=Color3.fromRGB(255,255,255),ColorAlpha=0,Tooltip='Draws the FOV circle.',
Flag='Combat/Silent/FOV/Visible'}am:Slider{Name='FOV Radius',Min=10,Max=800,
Default=150,Suffix='px',Tooltip='Size of the circle on screen.',Flag=
'Combat/Silent/FOV/Radius'}am:Toggle{Name='Target Line',Default=false,Color=
Color3.fromRGB(255,255,255),ColorAlpha=0,Tooltip=
'Draws a line to the target while silent aim is held.',Flag=
'Combat/Silent/Line/Visible'}am:Segmented{Name='Line From',Options={'Bottom',
'Center','Mouse'},Default='Bottom',Tooltip='Where on screen the line starts.',
Flag='Combat/Silent/Line/Origin'}end do local am=ah:Section{Name='Camera Aim',
Icon='robot',Side=1,Needs='Upvalues'}local an=am:Toggle{Name='Enabled',Default=
false,Keybind=Enum.UserInputType.MouseButton2,KeybindMode='Hold',KeybindName=
'Camera Aim',Tooltip='Turns your camera toward the selected target while held.',
Flag='Combat/Aim/Enabled'}if not ad.Hooks then local aq=an:Settings()ak(aq)al(aq
)end am:Slider{Name='Smoothness',Min=1,Max=100,Default=20,Suffix='%',Tooltip=
'Higher turns slower and looks more natural, 1% snaps.',Flag=
'Combat/Aim/Smoothness'}am:Slider{Name='FOV',Min=10,Max=800,Default=120,Suffix=
'px',Tooltip='Only targets this close to your mouse are picked.',Flag=
'Combat/Aim/FOV'}am:Toggle{Name='Sticky Target',Default=false,Tooltip=
'Keeps one target until you let go or it is no longer valid.',Flag=
'Combat/Aim/Sticky'}end do local am=ah:Section{Name='Trigger Bot',Icon='bullet',
Side=2}am:Toggle{Name='Enabled',Default=false,KeybindName='Trigger Bot',Tooltip=
'Fires when a target is under your crosshair.',Flag='Combat/Trigger/Enabled'}am:
Slider{Name='Delay',Min=0,Max=500,Default=60,Suffix='ms',Tooltip=
'How long the target must stay under the crosshair first.',Flag=
'Combat/Trigger/Delay'}am:Toggle{Name='Visible Only',Default=true,Tooltip=
'Off: also fires when the target is behind a wall.',Flag=
'Combat/Trigger/Visible'}end do local am=ah:Section{Name='Auto Shoot',Icon=
'bullet',Side=2}am:Toggle{Name='Enabled',Default=false,KeybindName='Autoshoot',
Tooltip=
[[Fires by itself whenever a target is inside the circle, even if your crosshair is off it.]]
,Flag='Combat/Auto/Enabled'}am:Slider{Name='Delay',Min=0,Max=500,Default=40,
Suffix='ms',Tooltip='How long a target must stay in the circle before it fires.'
,Flag='Combat/Auto/Delay'}am:Slider{Name='Circle Size',Min=10,Max=600,Default=
150,Suffix='px',Tooltip=
[[Only targets this close to your mouse count. Range, checks and priority come from the Targets tab.]]
,Flag='Combat/Auto/FOV'}am:Toggle{Name='Needs Aim',Default=true,Tooltip=
[[Only fires while silent aim or camera aim is active (their keys held). Off: fires wherever you are looking.]]
,Flag='Combat/Auto/NeedsAim'}end do local am=aj:Section{Name='Selection',Icon=
'search',Side=1}am:Chips{Name='Checks',Options={'Visible Only','Team Check',
'Include Zombies','Armed Only','Aiming At Me'},Default={'Visible Only',
'Team Check'},Multi=true,Flag='Combat/Selection/Checks',Tooltip=
[[Visible Only skips targets behind walls, Team Check skips your squad, Include Zombies also targets zombies, Armed Only skips players without a gun out, Aiming At Me takes only players scoped in on you.]]
}local an=am:Dropdown{Name='Priority',Options={'Hit Chance','Near Crosshair',
'Nearest','Threat','Most Hurt','Retaliate'},Default='Hit Chance',Multi=false,
Tooltip=
[[Hit Chance mixes near crosshair and near you with a chance roll. Near Crosshair is closest to your mouse, Nearest is closest to you. Threat: who aims at you, then who holds a gun. Most Hurt: who you have damaged most. Retaliate: who shot at you last.]]
,Flag='Combat/Selection/Target'}am:RangeSlider{Name='Hit Chance',Min=0,Max=100,
Default={20,80},Suffix='%',Tooltip=
[[Each shot's chance to be redirected is picked between these two.]],Needs=
'Hooks',Flag='Combat/Selection/Chance',DependsOn=an,DependsValue='Hit Chance'}am
:Slider{Name='Max Distance',Min=50,Max=10000,Default=800,Suffix='st',Tooltip=
'Targets further away are ignored.',Flag='Combat/Selection/Distance'}am:Slider{
Name='Prediction Strength',Min=0,Max=150,Default=100,Suffix='%',Tooltip=
[[How far moving targets are led, by silent aim, the ragebot and camera aim alike. Lower it if you overshoot them, raise it if you trail them.]]
,Flag='Combat/Silent/Strength'}end do local am=aj:Section{Name='Indicators',Icon
='layout',Side=1}am:Toggle{Name='Highlight Target',Default=false,Color=Color3.
fromRGB(255,80,80),Tooltip=
'Locks four glowing corners onto the selected target.',Flag=
'Combat/Aim/Highlight'}am:Toggle{Name='Prediction Point',Default=false,Color=
Color3.fromRGB(80,200,255),Tooltip=
'Marks where shots are aimed after prediction.',Needs='Draws',Flag=
'Combat/Aim/PredictionPoint'}am:Toggle{Name='Target Card',Default=false,Tooltip=
[[A panel on the current target: distance, what they hold and wear. Drag it while the menu is open.]]
,Flag='Combat/Card/Enabled'}ab.TargetCard=ab.Window:Card{Title='Target',Icon=
'user',Rows=14,Top=0.45,Empty='No target',Shown=function()return ab.Flags[
'Combat/Card/Enabled'].Value==true end}end do local am=aj:Section{Name='Players'
,Icon='user',Side=2}local an local aq=function()pcall(function()writefile(ae,aa:
JSONEncode(an.Value))end)end an=am:PlayerList{Name='Players',Tooltip=
[[Whitelisted players are never targeted. Targets are picked first.]],Height=154
,Actions={'Whitelist','Target'},NoSave=true,Callback=function(ar,as)local at=if
as=='Target'then'Whitelist'else'Target'local au=an.Tags[ar.UserId]if au and au[
as]and au[at]then an:SetTag(ar,at,false,true)end aq()end}am:Button{Name=
'Clear All Marks',Tooltip=
[[Removes everyone from the whitelist and the targets, including people who have left.]]
,Callback=function()an:Set({},true)aq()end}pcall(function()if isfile(ae)then an:
Set(aa:JSONDecode(readfile(ae)),true)end end)ac.Marks=an.Tags ab.OnCleanup(
function()ac.Marks={}end)end end end function a.j()local aa=a.load'd'return
function()local ab=aa.Window:Tab{Name='Aim Assist',Icon='crosshair'}do local ac=
ab:Section{Name='Aim Assist',Icon='crosshair',Side=1}ac:Toggle{Name='Enabled',
Default=false,KeybindName='Aim Assist',Tooltip='Hold right mouse to aim.',Flag=
'Aim/Enabled'}ac:Toggle{Name='Aim For Head',Default=true,Tooltip=
'Off: aims at the torso.',Flag='Aim/Head'}ac:Toggle{Name='Prediction',Default=
true,Tooltip=
[[Leads moving targets and allows for bullet drop with the held gun.]],Flag=
'Aim/Prediction'}ac:Slider{Name='Speed',Min=1,Max=30,Default=12,Tooltip=
'Higher snaps to the target faster.',Flag='Aim/Speed'}end do local ac=ab:Section
{Name='Field of View',Icon='target',Side=2}ac:Toggle{Name='Show Circle',Default=
true,Needs='Draws',Flag='Aim/ShowFOV'}ac:Slider{Name='Radius',Min=20,Max=600,
Default=120,Suffix='px',Flag='Aim/FOV'}end do local ac=ab:Section{Name='Targets'
,Icon='user',Side=2}ac:Toggle{Name='Visible Only',Default=true,Flag=
'Aim/Visible'}ac:Toggle{Name='Skip Squad',Default=true,Flag='Aim/Squad'}ac:
Slider{Name='Max Distance',Min=50,Max=2000,Default=600,Suffix='st',Flag=
'Aim/Distance'}end end end function a.k()local aa=a.load'd'return function(ab)
local ac=aa.Window:Tab{Name='Players',Icon='user'}do local ad=ac:Section{Name=
'ESP',Icon='user',Side=1}ad:Toggle{Name='Enabled',Default=false,KeybindName=
'Player ESP',Tooltip='Draws information over other players.',Needs='Draws',Flag=
'Visuals/Players/Enabled'}local ae=ad:Toggle{Name='Boxes',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip='A box fitted to the body from every angle.'
,Needs='Draws',Flag='Visuals/Players/Boxes'}ae:Settings():Segmented{Name=
'Box Style',Options={'Full','Corners'},Default='Full',Tooltip=
'The whole box or its corners.',Flag='Visuals/Players/BoxStyle'}ae:Settings():
Toggle{Name='Fill',Default=true,Tooltip=
[[A see-through wash of the box color inside it, deeper towards the feet.]],Flag
='Visuals/Players/BoxFill'}local af=ad:Toggle{Name='Names',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip="The player's name above the box.",Needs=
'Draws',Flag='Visuals/Players/Names'}af:Settings():Segmented{Name='Name Source',
Options={'Username','Display Name'},Default='Username',Tooltip=
'Which name is shown.',Flag='Visuals/Players/NameSource'}ad:Toggle{Name=
'Skeleton',Default=false,Color=Color3.fromRGB(255,255,255),Tooltip=
'Lines through the joints, following every animation.',Needs='Draws',Flag=
'Visuals/Players/Skeleton'}ad:Toggle{Name='Visible Color',Default=false,Color=
Color3.fromRGB(90,220,120),Tooltip=
[[Boxes and skeletons of enemies you have line of sight to use this color.]],
Needs='Draws',Flag='Visuals/Players/Visible'}ad:Chips{Name='Info Lines',Options=
{'Distance','Held Item','Attachments','Health Bar'},Default={},Multi=true,Needs=
'Draws',Flag='Visuals/Players/Info',Tooltip=
[[Attachments names the sight, barrel and underbarrel parts on their gun. Health Bar is exact for your squad. Others are estimated from the damage you dealt, as the server sends only squad health.]]
}ad:Divider{Text='Markers'}ad:Toggle{Name='Head Dot',Default=false,Color=Color3.
fromRGB(255,255,255),Tooltip='A circle on each head.',Needs='Draws',Flag=
'Visuals/Players/HeadDot'}ad:Toggle{Name='View Direction',Default=false,Color=
Color3.fromRGB(255,255,255),Tooltip='A line where each player is looking.',Needs
='Draws',Flag='Visuals/Players/Look'}ad:Toggle{Name='Off-screen Arrows',Default=
false,Color=Color3.fromRGB(255,255,255),Tooltip=
[[Arrows around the screen centre pointing at players you can't see.]],Needs=
'Draws',Flag='Visuals/Players/Arrows'}ad:Toggle{Name='Flags',Default=false,
Tooltip=
[[Words beside the box: reloading, aiming, crouching, running, swimming, climbing, sitting, flashlight, binoculars and inventory (they have it open, looting or not).]]
,Needs='Draws',Flag='Visuals/Players/Flags'}ad:Toggle{Name='Aim Warning',Default
=false,Color=Color3.fromRGB(255,40,40),Tooltip=
[[Marks an enemy who is zoomed in and looking at you, on their box, skeleton and arrow.]]
,Needs='Draws',Flag='Visuals/Players/AimWarning'}ad:Toggle{Name='Snaplines',
Default=false,Color=Color3.fromRGB(255,255,255),Tooltip=
'A line from the bottom of the screen to each player on it.',Needs='Draws',Flag=
'Visuals/Players/Snaplines'}ad:Toggle{Name='Mark Killer',Default=false,Color=
Color3.fromRGB(255,80,80),Tooltip=
[[Puts YOUR KILLER over whoever killed you last, when they are on your screen.]]
,Needs={'Upvalues','Drawing'},Flag='Visuals/Players/Killer'}ad:Toggle{Name=
'Players On Map',Default=false,Tooltip=
[[Every player your game has loaded gets a marker with their name on the map. The markers are the game's own.]]
,Flag='Visuals/Players/Map'}end do local ad=ac:Section{Name='Chams',Icon='smile'
,Side=1}ad:Toggle{Name='Enabled',Default=false,KeybindName='Player Chams',Color=
Color3.fromRGB(255,80,80),Tooltip=
'Colors every limb, with no limit on how many players.',Flag=
'Visuals/Chams/Enabled'}ad:Toggle{Name='Through Walls',Default=true,Tooltip=
'Drawn on top of everything.',Flag='Visuals/Chams/Walls'}ad:Slider{Name='Fill',
Min=0,Max=1,Default=0.5,Decimals=2,Tooltip='How solid the color is.',Flag=
'Visuals/Chams/Fill'}ad:Toggle{Name='Visible Color',Default=false,Color=Color3.
fromRGB(90,220,120),Tooltip='Players you have line of sight to use this color.',
Flag='Visuals/Chams/Visible'}ad:Segmented{Name='Effect',Options={'None','Pulse',
'Rainbow'},Default='None',Tooltip=
'Pulse breathes the fill, Rainbow cycles the colors.',Flag=
'Visuals/Chams/Effect'}end do local ad=ac:Section{Name='Style',Icon='file',Side=
1}local ae=ad:Toggle{Name='ScreenGui ESP',Default=false,Warning=
'ScreenGui ESP can cost a lot more FPS.',Tooltip=
[[Draws every ESP (players, zombies, loot, vehicles) with Roblox interface objects: the CS:GO look with glows, gradients and animations. It is much heavier than the normal ESP, most of all with many players or zombies.]]
,Needs='Draws',Flag='Visuals/Players/ScreenGui'}ae:Settings():Toggle{Name=
'Animations',Default=true,Tooltip=
[[The light round each box, the draining health bar, the damage numbers, the flash on a hit and the fade in.]]
,Flag='Visuals/Players/GuiAnimations'}ad:Segmented{Name='Font',Options={'UI',
'System','Plex','Mono'},Default='Plex',Tooltip='The font of every ESP label.',
Flag='Visuals/Players/Font'}ad:Segmented{Name='Font Size',Options={'Small',
'Medium','Large'},Default='Medium',Tooltip='Size of every ESP label.',Flag=
'Visuals/Players/TextSize'}ad:Toggle{Name='Outline',Default=true,Tooltip=
[[A dark edge so text, skeletons and head circles read on any background.]],Flag
='Visuals/Players/TextOutline'}ad:Toggle{Name='Glow',Default=true,Tooltip=
[[A soft halo round boxes, off screen arrows and loot marks. Off costs a little less.]]
,Flag='Visuals/Players/Glow'}ad:Toggle{Name='Distance Fade',Default=true,Tooltip
='Things far away are drawn fainter.',Flag='Visuals/Players/Fade'}end do local
ad=ac:Section{Name='Preview',Icon='user',Side=2}local ae=function(ae)return aa.
Flags['Visuals/Players/'..ae]end local af=ad:EspPreview{Flag=
'Visuals/Players/Layout',Parts={Enabled=ae'Enabled',Box=ae'Boxes',BoxStyle=ae
'BoxStyle',BoxFill=ae'BoxFill',Name=ae'Names',Info=ae'Info',Skeleton=ae
'Skeleton',HeadDot=ae'HeadDot',Look=ae'Look',Snapline=ae'Snaplines',Arrow=ae
'Arrows',Flags=ae'Flags',Warning=ae'AimWarning',Visible=ae'Visible',SquadColor=
ae'SquadColor',Font=ae'Font',TextSize=ae'TextSize',Outline=ae'TextOutline',Glow=
ae'Glow'}}ad:Chips{Name='Preview As',Options={'Enemy','Visible','Aiming','Squad'
},Default='Enemy',Multi=false,NoSave=true,Callback=function(ag)af:SetAs(ag)end}
local ag={'Box','Name','Skeleton','Health','Distance','Item','Attachments',
'Head Dot','View','Snapline','Arrow','Flags'}local ah={Box='Boxes',Name='Names',
Skeleton='Skeleton',['Head Dot']='HeadDot',View='Look',Snapline='Snaplines',
Arrow='Arrows',Flags='Flags'}local ai={Health='Health Bar',Distance='Distance',
Item='Held Item',Attachments='Attachments'}local aj=ad:Chips{Name='Elements',
Options=ag,Default={},Multi=true,NoSave=true,Callback=function(aj)local ak={}for
al,am in ag do if ah[am]then ae(ah[am]):Set(aj[am]==true)elseif aj[am]then table
.insert(ak,ai[am])end end ae'Info':Set(ak)end}af.OnDraw=function()local ak=ae
'Info'.Value or{}local al,am={},true for an,aq in ag do local ar=if ah[aq]then
ae(ah[aq]).Value==true else ak[ai[aq] ]==true if ar then table.insert(al,aq)end
am=am and(aj.Value[aq]==true)==ar end if not am then aj:Set(al,true)end end ad:
Button{Name='Reset Layout',Callback=function()af:Set(nil)end}end do local ad=ac:
Section{Name='Filters',Icon='search',Side=2}ad:Chips{Name='Show',Options={
'Squad Members','Enemies','Dead Players'},Default={'Enemies'},Multi=true,Flag=
'Visuals/Players/Show',Tooltip='Dead Players marks every corpse.'}ad:Slider{Name
='Max Distance',Min=100,Max=10000,Default=1000,Suffix='st',Tooltip=
'Players further away are not drawn.',Flag='Visuals/Players/MaxDistance'}ad:
Colorpicker{Name='Squad Color',Default=Color3.fromRGB(96,200,120),Tooltip=
'Replaces every color for squad members.',Flag='Visuals/Players/SquadColor'}end
end end function a.l()local aa=a.load'd'local ab=a.load'h'local ac=aa.Flags
local ad={'Rare','Special','Legacy','Event'}local ae={{9,'Big Boss'},{6,'Boss'},
{4,'Mini-Boss'}}local af={}af.Options={'Mini-Boss','Boss','Big Boss','Rare',
'Special','Legacy','Event'}local ag={}local ah=function(ah,ai)local aj,ak=pcall(
function()return ah[ai]end)return if aj then ak else nil end function af.Of(ai)
local aj=ag[ai]if aj then return aj end local ak,al={},{}local am,an=pcall(
function()return ab.Configs.Zombies:Get(ai)end)if am and type(an)=='table'then
for aq,ar in ad do if ah(an,ar..'Tag')then table.insert(ak,ar)al[ar]=true end
end local aq=tonumber(ah(an,'ThreatLevel'))for ar,as in ae do if aq and aq>=as[1
]then al[as[2] ]=true break end end end aj={Tags=ak,Is=al,Label=if#ak>0 then
string.format('%s [%s]',ai,table.concat(ak,', '))else ai}ag[ai]=aj return aj end
function af.Passes(ai)local aj=ac['Visuals/Zombies/Only']local ak=aj and aj.
Value if type(ak)~='table'then return true end local al=false for am,an in ak do
if an then if ai.Is[am]then return true end al=true end end return not al end
return af end function a.m()local aa=a.load'd'local ab=a.load'l'return function(
ac)local ad=aa.Window:Tab{Name='Zombies',Icon='skull'}do local ae=ad:Section{
Name='ESP',Icon='smile',Side=1}ae:Toggle{Name='Enabled',Default=false,
KeybindName='Zombie ESP',Tooltip='Draws information over zombies.',Needs='Draws'
,Flag='Visuals/Zombies/Enabled'}local af=ae:Toggle{Name='Boxes',Default=false,
Color=Color3.fromRGB(255,170,60),Tooltip=
'A box fitted to the body from every angle.',Needs='Draws',Flag=
'Visuals/Zombies/Boxes'}af:Settings():Segmented{Name='Box Style',Options={'Full'
,'Corners'},Default='Full',Tooltip='The whole box or its corners.',Flag=
'Visuals/Zombies/BoxStyle'}af:Settings():Toggle{Name='Fill',Default=true,Tooltip
=[[A see-through wash of the box color inside it, deeper towards the feet.]],
Flag='Visuals/Zombies/BoxFill'}ae:Toggle{Name='Names',Default=false,Color=Color3
.fromRGB(255,170,60),Tooltip=
[[The name you learn by inspecting a zombie, "Infected" before that.]],Needs=
'Draws',Flag='Visuals/Zombies/Names'}ae:Toggle{Name='Skeleton',Default=false,
Color=Color3.fromRGB(255,170,60),Tooltip='Lines through the joints.',Needs=
'Draws',Flag='Visuals/Zombies/Skeleton'}ae:Toggle{Name='On Map',Default=false,
Color=Color3.fromRGB(255,170,60),Tooltip=
[[A dot on the game's map for every zombie your game has loaded. Rest the pointer on one for its name.]]
,Flag='Visuals/Zombies/Map'}ae:Divider{Text='Info'}ae:Toggle{Name='Distance',
Default=false,Tooltip='Studs from you.',Needs='Draws',Flag=
'Visuals/Zombies/Distance'}ae:Toggle{Name='Type',Default=false,Tooltip=
[[What kind of zombie it is, its Rare, Special, Legacy or Event tag, and whether it is buried.]]
,Needs='Draws',Flag='Visuals/Zombies/Type'}ae:Toggle{Name='Chase Flag',Default=
false,Tooltip=
[[CHASING beside a zombie that is attacking, ALERT beside one that is investigating.]]
,Needs='Draws',Flag='Visuals/Zombies/Chase'}end do local ae=ad:Section{Name=
'Chams',Icon='cube',Side=1}ae:Toggle{Name='Enabled',Default=false,KeybindName=
'Zombie Chams',Color=Color3.fromRGB(255,170,60),Tooltip=
'Colors every limb of a zombie.',Flag='Visuals/Zombies/Highlight'}ae:Toggle{Name
='Through Walls',Default=true,Tooltip=
[[Drawn on top of everything. Off: hidden where a wall is in the way.]],Flag=
'Visuals/Zombies/ChamsWalls'}end do local ae=ad:Section{Name='Range',Icon=
'layout',Side=1}ae:Dropdown{Name='Show Only',Options=ab.Options,Default={},Multi
=true,MaxRows=8,Tooltip=
[[Shows only zombies of the kinds picked here, on the ESP, chams, map and radar. Nothing picked shows every zombie. The boss ranks are the ones the game's journal uses.]]
,Flag='Visuals/Zombies/Only'}ae:Slider{Name='Max Distance',Min=50,Max=1500,
Default=300,Suffix='st',Tooltip='Zombies further away are ignored.',Flag=
'Visuals/Zombies/MaxDistance'}ae:Slider{Name='Max Drawn',Min=5,Max=100,Default=
30,Tooltip='Only the nearest ones are drawn and highlighted.',Flag=
'Visuals/Zombies/MaxCount'}end do local ae=ad:Section{Name='Preview',Icon='user'
,Side=2}local af=function(af)return aa.Flags['Visuals/Zombies/'..af]end local ag
=function(ag)return aa.Flags['Visuals/Players/'..ag]end local ah=setmetatable({
Options={'Distance','Held Item'}},{__index=function(ah,ai)if ai=='Value'then
return{Distance=af'Distance'.Value==true,['Held Item']=af'Type'.Value==true}end
return nil end})local ai local aj=ae:EspPreview{Flag='Visuals/Zombies/Layout',
Subject=function()if ai and ai.Parent then return ai end local aj=workspace:
FindFirstChild'Zombies'for ak,al in if aj then aj:GetChildren()else{}do if al:
FindFirstChild'HumanoidRootPart'then ai=al return al end end return nil end,
Words={Name='Infected',Item='Special Infected',Flags='CHASING'},Parts={Enabled=
af'Enabled',Box=af'Boxes',BoxStyle=af'BoxStyle',BoxFill=af'BoxFill',Name=af
'Names',Skeleton=af'Skeleton',Flags=af'Chase',Info=ah,Font=ag'Font',TextSize=ag
'TextSize',Outline=ag'TextOutline'}}local ak={'Box','Name','Skeleton','Distance'
,'Type','Chase'}local al={Box='Boxes',Name='Names',Skeleton='Skeleton',Distance=
'Distance',Type='Type',Chase='Chase'}local am=ae:Chips{Name='Elements',Options=
ak,Default={},Multi=true,NoSave=true,Callback=function(am)for an,aq in ak do af(
al[aq]):Set(am[aq]==true)end end}aj.OnDraw=function()local an,aq={},true for ar,
as in ak do local at=af(al[as]).Value==true if at then table.insert(an,as)end aq
=aq and(am.Value[as]==true)==at end if not aq then am:Set(an,true)end end ae:
Button{Name='Reset Layout',Tooltip=
[[Text can be dragged to any side of the box in the preview. This puts it back.]]
,Callback=function()aj:Set(nil)end}end do local ae=ad:Section{Name='Alerts',Icon
='bomb',Side=2}local af=ae:Toggle{Name='Horde Warning',Default=false,Tooltip=
'Labels groups of zombies and notifies you when one appears.',Flag=
'Visuals/Zombies/Horde'}af:Settings():Slider{Name='Horde Size',Min=3,Max=30,
Default=8,Tooltip='How many zombies close together count as a horde.',Flag=
'Visuals/Zombies/HordeSize'}ae:Toggle{Name='Special Zombie Alert',Default=false,
Tooltip=
[[Notifies you when a Rare, Special, Legacy or Event zombie comes within Max Distance.]]
,Flag='Visuals/Zombies/Special'}end end end function a.n()local aa=a.load'd'
return function(ab)local ac=aa.Window:Tab{Name='Loot',Icon='box'}do local ad=ac:
Section{Name='Loot ESP',Icon='search',Side=1,Needs='Draws'}ad:Toggle{Name=
'Enabled',Default=false,KeybindName='Loot ESP',Tooltip=
'Marks lootable containers and items.',Flag='World/Loot/Enabled'}ad:Toggle{Name=
'Containers',Default=true,Color=Color3.fromRGB(255,220,90),Tooltip=
'Furniture you can search.',Flag='World/Loot/Containers'}ad:Toggle{Name='Items',
Default=true,Color=Color3.fromRGB(120,200,255),Tooltip=
'Items lying in the world.',Flag='World/Loot/Items'}ad:Toggle{Name=
'Category Colors',Default=true,Tooltip=
[[Items take a color from their kind, and rare ones their own. Off: every item uses the Items color.]]
,Flag='World/Loot/CategoryColors'}ad:Toggle{Name='Show Names',Default=true,
Tooltip='Off: loot shows as a dot only.',Flag='World/Loot/Names'}ad:Slider{Name=
'Max Distance',Min=25,Max=1000,Default=250,Suffix='st',Tooltip=
'Loot, corpses and deployables further away are not marked.',Flag=
'World/Loot/MaxDistance'}ad:Textbox{Name='Watchlist',Placeholder=
'Watch for: m4a1, medkit',Default='',Tooltip=
[[Item names or parts of names, split by commas. Matching items get their own color, show whatever the filters say, and head their list.]]
,Flag='World/Loot/Watchlist'}ad:Colorpicker{Name='Watchlist Color',Default=
Color3.fromRGB(255,60,220),Flag='World/Loot/WatchColor'}end do local ad=ac:
Section{Name='Item Filters',Icon='layout',Side=2}ad:Chips{Name='Rarity',Options=
{'Normal','Rare','Special','Legacy','Event'},Default={'Normal','Rare','Special',
'Legacy','Event'},Multi=true,Flag='World/Loot/Rarity',Tooltip=
'The rarity marks the game gives items.'}ad:Chips{Name='Category',Options={
'Weapons','Ammo','Attachments','Medical','Food','Clothing','Other'},Default={
'Weapons','Ammo','Attachments','Medical','Food','Clothing','Other'},Multi=true,
Flag='World/Loot/Category',Tooltip=
"The kind of item, from its type in the game's item data."}end do local ad=ac:
Section{Name='Item Alert',Icon='bomb',Side=2}ad:Toggle{Name='Item Alert',Default
=false,Tooltip=
[[Notifies you once when an item that passes the filters comes in range. Works without the ESP.]]
,Flag='World/Loot/Alert'}ad:Slider{Name='Alert Range',Min=25,Max=500,Default=100
,Suffix='st',Tooltip='How close an item must be to notify you.',Flag=
'World/Loot/AlertRange'}end end end function a.o()local aa=a.load'd'return
function(ab)local ac=aa.Window:Tab{Name='World',Icon='globe'}do local ad=ac:
Section{Name='Vehicle ESP',Icon='cube',Side=1}ad:Toggle{Name='Enabled',Default=
false,KeybindName='Vehicle ESP',Tooltip=
[[Draws information over every vehicle in range, cars and boats.]],Flag=
'Visuals/Vehicles/Enabled'}local ae=ad:Toggle{Name='Boxes',Default=false,Color=
Color3.fromRGB(180,140,255),Tooltip='A box that turns with the vehicle.',Needs=
'Draws',Flag='Visuals/Vehicles/Boxes'}ae:Settings():Segmented{Name='Box Style',
Options={'Full','Corners'},Default='Full',Tooltip=
'The whole box or its corners.',Flag='Visuals/Vehicles/BoxStyle'}ae:Settings():
Toggle{Name='Fill',Default=true,Tooltip=
[[A see-through wash of the box color inside it, deeper towards the feet.]],Flag
='Visuals/Vehicles/BoxFill'}ad:Toggle{Name='Names',Default=false,Color=Color3.
fromRGB(180,140,255),Tooltip="The vehicle's name, like Humvee or Speed Boat.",
Needs='Draws',Flag='Visuals/Vehicles/Names'}ad:Toggle{Name='Distance',Default=
false,Tooltip='Studs from you, under the box.',Needs='Draws',Flag=
'Visuals/Vehicles/Distance'}ad:Toggle{Name='Tracers',Default=false,Color=Color3.
fromRGB(180,140,255),Tooltip=
'A line from the bottom of the screen to each vehicle.',Needs='Draws',Flag=
'Visuals/Vehicles/Tracers'}ad:Toggle{Name='Highlight',Default=false,Color=Color3
.fromRGB(180,140,255),Tooltip=
[[Colors the vehicle through walls. Only the nearest 25 are highlighted: the game draws no more at once.]]
,Flag='Visuals/Vehicles/Highlight'}ad:Toggle{Name='On Map',Default=false,Color=
Color3.fromRGB(180,140,255),Tooltip=
[[A square on the game's map for every vehicle. Rest the pointer on one for its name.]]
,Flag='Visuals/Vehicles/Map'}ad:Slider{Name='Max Distance',Min=100,Max=5000,
Default=2000,Suffix=' studs',Tooltip='Vehicles farther than this are not drawn.'
,Flag='Visuals/Vehicles/MaxDistance'}end do local ad=ac:Section{Name='Radar',
Icon='target',Side=1}ad:Toggle{Name='Enabled',Default=false,KeybindName='Radar',
Tooltip=
[[A small radar of what is around you, turning with your view. Drag it while the menu is open.]]
,Flag='Visuals/Radar/Enabled'}ad:Toggle{Name='Players',Default=true,Color=Color3
.fromRGB(255,70,70),Tooltip='Players your game has loaded. Your squad is green.'
,Flag='Visuals/Radar/Players'}ad:Toggle{Name='Zombies',Default=true,Color=Color3
.fromRGB(255,170,60),Tooltip=
[[Zombies your game has loaded. Show Only on the Zombies tab applies.]],Flag=
'Visuals/Radar/Zombies'}ad:Toggle{Name='Vehicles',Default=true,Color=Color3.
fromRGB(180,140,255),Tooltip='Cars and boats.',Flag='Visuals/Radar/Vehicles'}ad:
Slider{Name='Range',Min=50,Max=1500,Default=300,Suffix=' st',Tooltip=
'How far the edge of the radar is from you.',Flag='Visuals/Radar/Range'}ad:
Slider{Name='Size',Min=120,Max=320,Default=180,Suffix=' px',Flag=
'Visuals/Radar/Size'}aa.RadarPanel=aa.Window:Panel{Name='Radar',Size=180,X=14,Y=
60}aa.MapLayer=aa.Window:Layer'Map Markers'end do local ad=ac:Section{Name=
'World Objects',Icon='cube',Side=1}ad:Toggle{Name='Deployables',Default=false,
Color=Color3.fromRGB(255,140,90),Tooltip='Tents, traps, barricades and storage.'
,Needs='Draws',Flag='World/Deployables'}ad:Toggle{Name='Corpses',Default=false,
Color=Color3.fromRGB(200,120,255),Tooltip=
'Marks bodies, within Max Distance on the Loot tab.',Needs='Draws',Flag=
'World/Corpses'}ad:Toggle{Name='Reveal Map',Default=false,Tooltip=
[[Clears the fog on the map and shows every place name. Only does something on servers where the map has fog.]]
,Flag='World/RevealMap'}end do local ad=ac:Section{Name='Events',Icon='globe',
Side=1}ad:Toggle{Name='Event Markers',Default=false,Color=Color3.fromRGB(255,205
,80),Tooltip="Each event's name and distance, where it is.",Needs='Upvalues',
Flag='World/Events/Markers'}ad:Toggle{Name='Event List',Default=false,Tooltip=
[[A panel of the events and how far off they are. Drag it while the menu is open.]]
,Needs='Upvalues',Flag='World/Events/List'}aa.EventCard=aa.Window:Card{Title=
'Events',Icon='globe',Rows=8,ValueWidth=64,Top=0.12,Empty='No events announced',
Shown=function()return aa.Flags['World/Events/List'].Value==true end}end do
local ad=ac:Section{Name='Lighting',Icon='globe',Side=2}ad:Toggle{Name=
'Fullbright',Default=false,Color=Color3.fromRGB(178,178,178),Tooltip=
[[Lights everything, night included. The box beside it picks the colour of the light.]]
,Flag='World/Fullbright'}ad:Slider{Name='Strength',Min=0,Max=100,Default=100,
Suffix='%',Tooltip=
[[How far from the game's own light toward yours. Lower keeps some of the night.]]
,Flag='World/Fullbright/Strength'}ad:Toggle{Name='No Shadows',Default=false,
Tooltip='Turns off shadows everywhere.',Flag='World/NoShadows'}ad:Toggle{Name=
'Custom Time',Default=false,Tooltip=
'Lights the world as it would be at this hour.',Needs='Upvalues',Flag=
'World/CustomTime'}ad:Slider{Name='Time of Day',Min=0,Max=24,Default=12,Decimals
=1,Suffix='h',Tooltip='0 and 24 are midnight, 12 is noon.',Needs='Upvalues',Flag
='World/TimeOfDay'}end do local ad=ac:Section{Name='Sky and Fog',Icon='globe',
Side=2}ad:Toggle{Name='No Fog',Default=false,Tooltip=
'Clears the haze and distance fog.',Flag='World/NoFog'}ad:Toggle{Name=
'Custom Fog',Default=false,Tooltip='Sets how thick the air is yourself.',Flag=
'World/Fog/Custom',LockedWhen='World/NoFog',LockedReason='Turn off No Fog first'
}ad:Slider{Name='Fog Thickness',Min=0,Max=100,Default=30,Suffix='%',Tooltip=
'Higher hides things sooner.',Flag='World/Fog/Density',LockedWhen='World/NoFog',
LockedReason='Turn off No Fog first'}ad:Slider{Name='Haze',Min=0,Max=10,Default=
1,Decimals=1,Tooltip='Glow along the horizon.',Flag='World/Fog/Haze',LockedWhen=
'World/NoFog',LockedReason='Turn off No Fog first'}ad:Toggle{Name='Sky Tint',
Default=false,Color=Color3.fromRGB(120,170,255),Tooltip=
'Tints the sky and haze.',Flag='World/SkyColor',LockedWhen='World/NoFog',
LockedReason='Needs fog: turn off No Fog first'}ad:Toggle{Name='No Clouds',
Default=false,Tooltip='Removes the clouds from the sky.',Flag='World/NoClouds'}
ad:Toggle{Name='Custom Clouds',Default=false,Color=Color3.fromRGB(255,255,255),
Tooltip='Sets the clouds yourself, in the colour beside it.',Flag=
'World/Clouds/Custom',LockedWhen='World/NoClouds',LockedReason=
'Turn off No Clouds first'}ad:Slider{Name='Cloud Cover',Min=0,Max=100,Default=50
,Suffix='%',Tooltip='How much of the sky they fill.',Flag='World/Clouds/Cover',
LockedWhen='World/NoClouds',LockedReason='Turn off No Clouds first'}ad:Slider{
Name='Cloud Thickness',Min=0,Max=100,Default=50,Suffix='%',Tooltip=
'How solid they look.',Flag='World/Clouds/Density',LockedWhen='World/NoClouds',
LockedReason='Turn off No Clouds first'}ad:Toggle{Name='No Sun or Moon',Default=
false,Tooltip='Hides the sun and the moon.',Flag='World/NoSunMoon'}end do local
ad=ac:Section{Name='Color',Icon='smile',Side=2}ad:Toggle{Name='Color Tint',
Default=false,Color=Color3.fromRGB(255,224,196),Tooltip=
'Washes the whole screen in the colour beside it.',Flag='World/ColorTint'}ad:
Slider{Name='Exposure',Min=-2,Max=2,Default=0,Decimals=2,Tooltip=
[[Brightens or darkens what the camera sees. 0 is the game's own.]],Flag=
'World/Exposure'}ad:Slider{Name='Brightness',Min=-0.5,Max=0.5,Default=0,Decimals
=2,Tooltip="Added to the game's own brightness.",Flag='World/Brightness'}ad:
Slider{Name='Contrast',Min=-1,Max=1,Default=0,Decimals=2,Tooltip=
[[Added to the game's own contrast. Higher makes people stand out.]],Flag=
'World/Contrast'}ad:Slider{Name='Saturation',Min=-1,Max=1,Default=0,Decimals=2,
Tooltip="Added to the game's own saturation. -1 is grey, 1 is vivid.",Flag=
'World/Saturation'}end end end function a.p()local aa=a.load'd'return function(
ab)local ac=aa.Window:Tab{Name='View',Icon='eye'}local ad={'SmoothPlastic',
'Plastic','Neon','ForceField','Glass','Metal','DiamondPlate','Foil','Ice',
'Marble','Granite','Slate','Pebble','Wood','Concrete','Brick'}do local ae=ac:
Section{Name='Camera',Icon='target',Side=1}ae:Toggle{Name='Field of View',
Default=false,Tooltip=
[[Replaces the game's FoV setting, aiming still zooms from it.]],Flag=
'World/FOV/Enabled'}ae:Slider{Name='FoV',Min=60,Max=120,Default=90,Suffix=
'\u{b0}',Tooltip='Your field of view when not aiming.',Flag='World/FOV/Amount'}
ae:Toggle{Name='Zoom',Default=false,KeybindMode='Hold',KeybindName='Zoom',
Tooltip=
[[Zooms the view in. Click the box beside it to give it a key: it zooms while you hold the key. Right click the box to make the key switch it on and off instead.]]
,Needs='Hooks',Flag='World/Zoom/Enabled'}ae:Slider{Name='Zoom Level',Min=1.5,Max
=10,Default=3,Decimals=1,Suffix='x',Tooltip=
[[How much closer things look. 3x shows a third as much of the view.]],Needs=
'Hooks',Flag='World/Zoom/Amount'}ae:Segmented{Name='Zoom Transition',Options={
'Smooth','Instant'},Default='Smooth',Tooltip=
[[Smooth eases in and out over about half a second. Instant jumps straight there.]]
,Needs='Hooks',Flag='World/Zoom/Transition'}ae:Toggle{Name='Third Person Lock',
Default=false,KeybindName='Third Person',Tooltip=
[[Keeps the camera out of first person, aiming included. Scopes still zoom in. The game still reports that you are out of first person, which Hardcore servers may notice.]]
,Needs='Upvalues',Flag='Misc/ThirdPerson'}end do local ae=ac:Section{Name=
'Removals',Icon='layout',Side=1}ae:Toggle{Name='No Camera Shake',Default=false,
Tooltip=[[Removes the flinch from nearby shots and the jump and landing bob.]],
Needs='Upvalues',Flag='World/NoShake'}ae:Toggle{Name='No Flinch',Default=false,
Tooltip=[[Your view and arms no longer jolt from hits and nearby shots.]],Needs=
'Hooks',Flag='Misc/Actions/NoFlinch'}ae:Toggle{Name='No Blur',Default=false,
Tooltip='Removes the damage, menu and radial menu blur.',Flag='World/NoBlur'}ae:
Toggle{Name='No Bloom',Default=false,Tooltip=
'Removes the glow around bright lights.',Flag='World/NoBloom'}ae:Toggle{Name=
'No Sun Rays',Default=false,Tooltip='Removes the rays from the sun.',Flag=
'World/NoSunRays'}ae:Toggle{Name='No Damage Flash',Default=false,Tooltip=
'Removes the washed out colour and blur when you are hit.',Flag=
'World/NoDamageFlash'}ae:Toggle{Name='No Water Blur',Default=false,Tooltip=
'Removes the blur and tint when your camera is under water.',Flag=
'World/NoWater'}end do local ae=ac:Section{Name='Free Cam',Icon='globe',Side=1}
ae:Toggle{Name='Free Cam',Default=false,KeybindName='Free Cam',Tooltip=
[[Fly the camera with W A S D, Space and Left Control while your character stays where it is. Shift is faster.]]
,Flag='Misc/FreeCam/Enabled'}ae:Slider{Name='Speed',Min=10,Max=200,Default=50,
Suffix='st/s',Flag='Misc/FreeCam/Speed'}ae:Slider{Name='Shift Multiplier',Min=
1.5,Max=20,Default=3,Decimals=1,Suffix='x',Flag='Misc/FreeCam/Boost'}ae:Slider{
Name='Smoothing',Min=0,Max=1,Default=0.3,Decimals=2,Flag=
'Misc/FreeCam/Smoothing'}end do local ae=ac:Section{Name='Character',Icon=
'smile',Side=2}ae:Toggle{Name='Recolor Body',Default=false,Color=Color3.fromRGB(
255,120,200),Tooltip=
[[Paints your character one color. A costume takes over from this.]],Flag=
'Cosmetics/Body/Enabled'}ae:Toggle{Name='Rainbow',Default=false,Tooltip=
'Cycles the color through the rainbow.',Flag='Cosmetics/Body/Rainbow'}ae:Toggle{
Name='Clothes And Hair',Default=true,Tooltip=
'Paints your clothes, gear and hair too, not only the skin.',Flag=
'Cosmetics/Body/Clothes'}ae:Dropdown{Name='Material',Options=ad,Default=
'SmoothPlastic',Multi=false,MaxRows=8,Tooltip=
'Neon glows, ForceField shimmers, Glass is see-through.',Flag=
'Cosmetics/Body/Material'}ae:Slider{Name='Transparency',Min=0,Max=0.95,Default=0
,Decimals=2,Tooltip='How see-through your body is.',Flag=
'Cosmetics/Body/Transparency'}end do local ae=ac:Section{Name='Costume',Icon=
'smile',Side=2}ae:Toggle{Name='Steve',Default=false,Tooltip=
[[Hides your body and puts a Steve model over it. Your hitbox and what other players see do not change.]]
,Flag='Cosmetics/Steve'}ae:Slider{Name='Size',Min=0.5,Max=2,Default=1,Decimals=2
,Suffix='x',Tooltip=
[[The model is fitted to your height first. This is on top of that.]],Flag=
'Cosmetics/Steve/Size'}ae:Slider{Name='Height',Min=-3,Max=3,Default=0,Decimals=1
,Suffix=' st',Tooltip='Moves the model up or down.',Flag=
'Cosmetics/Steve/Height'}end do local ae=ac:Section{Name='Weapon',Icon='target',
Side=2}ae:Toggle{Name='Recolor Weapon',Default=false,Color=Color3.fromRGB(80,200
,255),Tooltip='Paints the weapon you are holding, guns and melee alike.',Flag=
'Cosmetics/Gun/Enabled'}ae:Toggle{Name='Rainbow',Default=false,Tooltip=
'Cycles the color through the rainbow.',Flag='Cosmetics/Gun/Rainbow'}ae:Toggle{
Name='Plain Color',Default=true,Tooltip=
[[Takes the weapon's textures off while this is on, so the color is the only thing you see. With it off the color only tints the textures.]]
,Flag='Cosmetics/Gun/Plain'}ae:Dropdown{Name='Material',Options=ad,Default=
'Neon',Multi=false,MaxRows=8,Tooltip=
'Neon glows, ForceField shimmers, Glass is see-through.',Flag=
'Cosmetics/Gun/Material'}ae:Slider{Name='Transparency',Min=0,Max=0.95,Default=0,
Decimals=2,Tooltip='How see-through the weapon is.',Flag=
'Cosmetics/Gun/Transparency'}end end end function a.q()local aa=a.load'd'local
ab=a.load'h'return function(ac)local ad=aa.Window:Tab{Name='Effects',Icon=
'burst'}local ae do local af=ad:Section{Name='Bullet Tracers',Icon='bullet',Side
=2,Needs='Drawing'}local ag=af:Toggle{Name='Enabled',Default=false,Color=Color3.
fromRGB(255,255,255),KeybindName='Bullet Tracers',Tooltip=
'A beam from your gun to where each bullet lands.',Flag='Combat/Tracers/Enabled'
}local ah=ag:Settings()ah:Segmented{Name='Origin',Options={'Gun','Camera'},
Default='Gun',Tooltip='Where the tracer starts.',Flag='Combat/Tracers/Origin'}ah
:Toggle{Name='Hit Only',Default=false,Tooltip='Only shots that hit someone.',
Flag='Combat/Tracers/HitOnly'}ah:Toggle{Name='Hit Color',Default=false,Color=
Color3.fromRGB(255,70,70),Tooltip='Hits use this color instead.',Flag=
'Combat/Tracers/HitColor'}local ai=af:Dropdown{Name='Style',Options={'Plasma',
'DNA','Chain','Arrow Stream','Hearts','Stars','Skulls','Frost','Matrix',
'Equalizer','Flame','Galaxy','Solid','Beam','Rainbow','Pulse','Lightning',
'Dashed','Comet','Helix','Arc','Rings'},Default='Beam',Multi=false,MaxRows=10,
Tooltip=
[[Plasma through Galaxy are pictures that scroll toward the target (Flame and Galaxy keep their own colors). Solid is a plain line seen through walls. Beam, Rainbow and Pulse are glowing beams, Lightning crackles, Helix and Arc bend, Dashed and Rings march, Comet flies.]]
,Flag='Combat/Tracers/Style'}local aj=function(aj,ak)return function()if ak then
return table.find(ak,aj.Value)~=nil end return aj.Value==true end end af:Toggle{
Name='Taper',Default=true,Tooltip='The beam gets thinner toward the gun.',Flag=
'Combat/Tracers/Taper',DependsOn=aj(ai,{'Beam'})}af:Slider{Name='Comet Speed',
Min=50,Max=1500,Default=500,Suffix=' st/s',Tooltip='How fast the comet flies.',
Flag='Combat/Tracers/Speed',DependsOn=aj(ai,{'Comet'})}af:Slider{Name=
'Motion Speed',Min=50,Max=1500,Default=500,Suffix=' st/s',Tooltip=
'How fast the pattern moves or spins.',Flag='Combat/Tracers/DashSpeed',DependsOn
=aj(ai,{'Plasma','DNA','Chain','Arrow Stream','Hearts','Stars','Skulls','Frost',
'Matrix','Equalizer','Flame','Galaxy','Dashed','Pulse','Helix','Rings'})}af:
Slider{Name='Thickness',Min=1,Max=5,Default=2,Suffix='px',Tooltip=
'How thick the tracer is.',Flag='Combat/Tracers/Thickness'}af:Slider{Name=
'Lifetime',Min=0.1,Max=5,Default=1.5,Decimals=1,Suffix='s',Tooltip=
'How long a tracer stays.',Flag='Combat/Tracers/Lifetime'}af:Slider{Name='Fade',
Min=0,Max=2,Default=0.5,Decimals=1,Suffix='s',Tooltip=
'How long it takes to fade out at the end.',Flag='Combat/Tracers/Fade'}af:Toggle
{Name='Impact Marker',Default=false,Tooltip=
'Marks the spot where the bullet landed.',Flag='Combat/Tracers/Impact'}af:Slider
{Name='Marker Size',Min=2,Max=20,Default=6,Suffix='px',Tooltip=
'Size of the impact mark.',Flag='Combat/Tracers/ImpactSize'}end do local af=ad:
Section{Name='Kill Feed Preview',Icon='target',Side=1}local ag af:PlayerList{
Name='Players',Actions={},Height=124,Empty='No one else is here',NoSave=true,
OnSelect=function(ah)if ah then ag:Set(ab.ShownName(ah))end end}ag=af:Textbox{
Name='Name',Placeholder='Player',Tooltip='The other player in the line.',Flag=
'Visuals/KillFeed/Name'}local ah=af:Textbox{Name='Distance',Placeholder='100',
Tooltip='In studs. Left blank or not a number, it is 100.',Flag=
'Visuals/KillFeed/Distance'}af:Segmented{Name='Line',Options={'You Killed',
'Killed You'},Default='You Killed',Tooltip=
'Whether you got them or they got you.',Flag='Visuals/KillFeed/Line'}af:Button{
Name='Show Kill',Callback=function()if ab.ShowFakeKill then ab.ShowFakeKill(ag.
Instance.Text,ah.Instance.Text)end end}end do local af=ad:Section{Name='Hits',
Icon='check',Side=2}af:Toggle{Name='Hit Notifications',Default=false,Tooltip=
[[Who you hit, the damage, their estimated health left and the distance.]],Needs
='Upvalues',Flag='Combat/Visuals/HitNotify'}af:Toggle{Name='Rejected Shots',
Default=true,Tooltip=
[[Tells you when a hit on a player got no answer from the server, so you know it did not count.]]
,Needs={'Hooks','Upvalues'},Flag='Combat/Visuals/RejectNotify'}af:Toggle{Name=
'Shot Log',Default=false,Tooltip=
[[A panel of your last hits and rejected shots. Drag it while the menu is open.]]
,Needs='Upvalues',Flag='Combat/Visuals/ShotLog'}aa.ShotFeed=aa.Window:Feed{Title
='Shot Log',Icon='target',Empty='No shots yet',Shown=function()return aa.Flags[
'Combat/Visuals/ShotLog'].Value==true end}end do local af=ad:Section{Name=
'Hit Sounds',Icon='target',Side=2}af:Toggle{Name='Enabled',Default=false,
KeybindName='Hit Sounds',Tooltip=
[[A sound whenever one of your bullets hits a player or a zombie.]],Flag=
'Combat/HitSound/Enabled'}af:Toggle{Name='Instant',Default=true,Tooltip=
[[Plays the moment your bullet lands, as soon as the game's own hit sound would. Off waits for the server to confirm the hit, which is later by your ping, but a hit the server rejects stays silent.]]
,Needs='Upvalues',Flag='Combat/HitSound/Instant'}af:Toggle{Name=
'Replace Game Sound',Default=true,Tooltip=
"Silences the game's own hit sound so only yours plays.",Needs='Hooks',Flag=
'Combat/HitSound/Replace'}local ag={table.unpack(ab.HitSounds.Names)}table.
insert(ag,'Custom')local ah={'Same As Body',table.unpack(ag)}af:Dropdown{Name=
'Sound',Options=ag,Default='Neverlose',Multi=false,MaxRows=10,Tooltip=
[[The sound for a normal hit. Custom plays the asset id below.]],Flag=
'Combat/HitSound/Body'}af:Dropdown{Name='Head Sound',Options=ah,Default=
'Same As Body',Multi=false,MaxRows=10,Tooltip='A different sound for headshots.'
,Flag='Combat/HitSound/Head'}af:Dropdown{Name='Limb Sound',Options=ah,Default=
'Same As Body',Multi=false,MaxRows=10,Tooltip=
'A different sound for hits on arms and legs.',Flag='Combat/HitSound/Limb'}af:
Textbox{Name='Custom Asset',Placeholder='Roblox sound asset id',Default='',
Tooltip='Used by every slot set to Custom.',Flag='Combat/HitSound/Custom'}af:
Slider{Name='Volume',Min=0.1,Max=5,Default=1,Decimals=1,Tooltip=
'How loud it is.',Flag='Combat/HitSound/Volume'}af:Slider{Name='Pitch',Min=0.5,
Max=2,Default=1,Decimals=2,Suffix='x',Tooltip=
'Speeds the sound up or slows it down.',Flag='Combat/HitSound/Pitch'}af:Button{
Name='Preview',Tooltip='Plays the body sound once.',Callback=function()if ab.
HitSoundPreview then ab.HitSoundPreview'Body'end end}end do local af=ad:Section{
Name='Crosshair',Icon='target',Side=1,Needs='Draws'}ae=af:Toggle{Name='Enabled',
Default=false,Color=Color3.fromRGB(255,255,255),KeybindName='Crosshair',Tooltip=
'Draws your own crosshair on the screen.',Flag='Visuals/Crosshair/Enabled'}local
ag=ae:Settings()ag:Segmented{Name='Position',Options={'Center','Mouse'},Default=
'Center',Tooltip='Screen centre or your mouse.',Flag=
'Visuals/Crosshair/Position'}ag:Toggle{Name='Hide Game Crosshair',Default=true,
Tooltip="Hides the game's own crosshair while yours is on.",Needs='Hooks',Flag=
'Visuals/Crosshair/HideGame'}ag:Toggle{Name='Outline',Default=true,Tooltip=
'A dark border for any background.',Flag='Visuals/Crosshair/Outline'}ag:Toggle{
Name='Rainbow',Default=false,Tooltip='Cycles colors instead of the swatch.',Flag
='Visuals/Crosshair/Rainbow'}local ah=af:Segmented{Name='Style',Options={'Cross'
,'Star','Triangle','Circle'},Default='Cross',Tooltip=
'The shape of the crosshair.',Flag='Visuals/Crosshair/Style'}af:Slider{Name=
'Length',Min=2,Max=40,Default=8,Suffix='px',Tooltip='How long each line is.',
Flag='Visuals/Crosshair/Length'}af:Slider{Name='Gap',Min=0,Max=40,Default=4,
Suffix='px',Tooltip='Space between the centre and the lines.',Flag=
'Visuals/Crosshair/Gap'}af:Slider{Name='Thickness',Min=1,Max=6,Default=2,Suffix=
'px',Tooltip='How thick the lines are.',Flag='Visuals/Crosshair/Thickness'}af:
Toggle{Name='Center Dot',Default=true,Tooltip='A dot in the middle.',Flag=
'Visuals/Crosshair/Dot'}af:Toggle{Name='T Style',Default=false,Tooltip=
'Leaves out the top line.',Flag='Visuals/Crosshair/TStyle',DependsOn=ah,
DependsValue='Cross'}end do local af=ad:Section{Name='Crosshair Motion',Icon=
'reset',Side=1,Needs='Draws'}local ag=af:Dropdown{Name='Rotation',Options={'Off'
,'Constant','On Shoot','Swing'},Default='Off',Multi=false,Tooltip=
[[Spins all the time, while you shoot, or swings back and forth.]],Flag=
'Visuals/Crosshair/Rotation'}af:Slider{Name='Rotation Speed',Min=10,Max=720,
Default=120,Suffix='\u{b0}/s',Tooltip='How fast it turns.',Flag=
'Visuals/Crosshair/Speed',DependsOn=ag,DependsValue={'Constant','On Shoot',
'Swing'}}af:Toggle{Name='Pulse',Default=false,Tooltip=
'The gap breathes in and out.',Flag='Visuals/Crosshair/Pulse'}af:Divider{Text=
'Dynamic'}af:Toggle{Name='Follow Spread',Default=true,Tooltip=
"The gap grows with your gun's real spread.",Flag='Visuals/Crosshair/Spread'}af:
Toggle{Name='Kick When Firing',Default=true,Tooltip=
'Opens up for a moment while you shoot.',Flag='Visuals/Crosshair/Kick'}end do
local af=ad:Section{Name='Hit Marker',Icon='check',Side=1,Needs='Draws'}af:
Toggle{Name='Hit Marker',Default=true,Color=Color3.fromRGB(255,70,70),Tooltip=
'Four glowing marks snap out when a bullet hits someone.',Flag=
'Visuals/Crosshair/HitMarker'}af:Toggle{Name='Flash On Hit',Default=true,Tooltip
='The crosshair takes the hit color for a moment.',Flag=
'Visuals/Crosshair/Flash'}af:Slider{Name='Duration',Min=0.1,Max=1,Default=0.35,
Decimals=2,Suffix='s',Tooltip='How long the hit effects last.',Flag=
'Visuals/Crosshair/HitTime'}end end end function a.r()local aa=a.load'd'local ab
=a.load'h'local ac=aa.Window local ad='Skins/Choices'local ae='Skin Texture'
local af={List={},ById={},Packs={},Weapons={},ByName={},Bared={}}local ag=
function(ag)local ah task.spawn(function()ah=table.pack(pcall(ag))end)if ah and
ah[1]then return table.unpack(ah,2,ah.n)end return nil end local ah={}local ai={
Value={},ResetTo={Value={}}}function ai:Set(aj)self.Value=if type(aj)=='table'
then table.clone(aj)else{}for ak,al in ah do task.spawn(al)end end ac.Flags[ad]=
ai if ac.UnclaimedValues and ac.UnclaimedValues[ad]~=nil then ai:Set(ac.
UnclaimedValues[ad])ac.UnclaimedValues[ad]=nil end af.Slots={'Hat','Accessory',
'Vest','Backpack','Belt','Top','Bottom'}local aj='Skins/Outfit'local ak={}local
al={Value={},ResetTo={Value={}}}function al:Set(am)self.Value=if type(am)==
'table'then table.clone(am)else{}for an,aq in ak do task.spawn(aq)end end ac.
Flags[aj]=al if ac.UnclaimedValues and ac.UnclaimedValues[aj]~=nil then al:Set(
ac.UnclaimedValues[aj])ac.UnclaimedValues[aj]=nil end function af.Outfit()return
al.Value end function af.Wear(am,an)local aq=table.clone(al.Value)aq[am]=an al:
Set(aq)end function af.Undress()al:Set{}end function af.OnOutfit(am)table.
insert(ak,am)end local am function af.Wearables()if am then return am end local
an,aq=ag(function()return ab.Libraries.Resources:Find
'ReplicatedStorage.Assets.Items',ab.Configs.ItemData end)if not(an and aq)then
return nil end local ar,as,at={},{},{}for au,av in af.Slots do ar[av]={}end for
au,av in aq do if av.HidesHair or av.HidesFaceDecal then at[au]={Hair=av.
HidesHair and true,Face=av.HidesFaceDecal and true}end local aw=av.EquipSlot
local ax=aw and ar[aw]if not ax or((aw=='Top'or aw=='Bottom')and not av.
Is3DClothing)then continue end local ay=av.RealName or av.DisplayName local az=(
ay and an:FindFirstChild(ay))or an:FindFirstChild(au)if az then local aA=av.
DisplayName or au if as[aA]then aA=`{aA} ({au})`end as[aA]=true table.insert(ax,
{Name=au,Model=ay,Label=aA,Template=az,Clothing=av.Is3DClothing==true})end end
for au,av in ar do table.sort(av,function(aw,ax)return aw.Label<ax.Label end)end
ar.Hides=at am=ar return am end function af.OnChanged(an)table.insert(ah,an)end
function af.Get(an)return ai.Value[an]end function af.Set(an,aq)local ar=table.
clone(ai.Value)ar[an]=aq ai:Set(ar)end function af.SetAll(an)local aq={}if an
then for ar,as in af.Weapons do aq[as.Name]=an end end ai:Set(aq)end local an=
function()local an=game:GetService'ReplicatedStorage':FindFirstChild'ShopConfig'
if not an then return end local aq={}for ar,as in{'Skins','ItemPacks','Products'
,'Passes'}do local at=an:FindFirstChild(as)for au,av in if at then at:
GetDescendants()else{}do if not av:IsA'ModuleScript'or string.sub(av.Name,1,1)==
'.'then continue end local aw=ag(function()return require(av)end)if type(aw)~=
'table'then continue end local ax=aw.DisplayName or av.Name local ay=function(ay
)local az=af.ById[ay]if az then az.Packs[ax]=true aq[ax]=true end return az end
if type(aw.RollsSkins)=='table'then local az=0 for aA,aB in aw.RollsSkins do az
+=aB end for aA,aB in aw.RollsSkins do local aC=ay(aA)local aD=az>0 and aB/az if
aC and aD and(not aC.Chance or aD>aC.Chance)then aC.Chance=aD end end end for az
,aA in if type(aw.GivesSkins)=='table'then aw.GivesSkins else{}do ay(aA)end end
end table.clear(af.Packs)for ar in aq do table.insert(af.Packs,ar)end table.
sort(af.Packs)end function af.Rarity(aq)if not aq then return'No Drop Chance'
elseif aq>=0.25 then return'Common'elseif aq>=0.1 then return'Uncommon'elseif aq
>=0.03 then return'Rare'end return'Very Rare'end function af.Load()if#af.List>0
then return true end local aq,ar,as=ag(function()local aq=ab.Libraries.Resources
return aq:Find'ReplicatedStorage.WeaponSkins',aq:Find
'ReplicatedStorage.Assets.Items',ab.Configs.ItemData end)if not(aq and ar and as
)then return false end local at={}for au,av in aq:GetDescendants()do if av:IsA
'ModuleScript'then local aw=ag(function()return require(av)end)local ax=type(aw)
=='table'and type(aw.Patterns)=='table'and aw.Patterns['1']if ax and ax.Channel1
and ax.Channel2 then local ay={Id=av.Name,Name=aw.DisplayName or av.Name,Data=aw
,Color=Color3.new(ax.Channel1[2],ax.Channel1[3],ax.Channel1[4]),Packs={}}table.
insert(at,ay)af.ById[ay.Id]=ay end end end table.sort(at,function(au,av)return
au.Name<av.Name end)local au={}local av={}for aw,ax in as do local ay=ax.
CanTakeCosmeticSkins and ar:FindFirstChild(aw)if ay then local az=ax.DisplayName
or aw if av[az]then az=`{az} ({aw})`end av[az]=true local aA={Name=aw,Label=az,
Template=ay}table.insert(au,aA)af.ByName[aw]=aA end end table.sort(au,function(
aw,ax)return aw.Label<ax.Label end)an()af.List,af.Weapons=at,au return#at>0 end
function af.Strip(aq)for ar,as in aq:GetDescendants()do if as:IsA'Texture'and as
.Name==ae then as:Destroy()elseif as:IsA'SpecialMesh'then local at=as:
GetAttribute'OriginalVertexColor'local au=as:GetAttribute'OriginalTextureId'if
at then as.VertexColor=at end if au then as.TextureId=au af.Bared[as]=nil end
end end end local aq=function(aq)return Color3.new(aq[2],aq[3],aq[4])end local
ar=function(ar,as,at,au,av)local aw=Instance.new'Texture'aw.Name=ae aw.Texture=
as aw.Color3=at aw.Transparency=ar.Transparency aw.ZIndex=au if av then aw.Face=
av end aw.Parent=ar return aw end function af.Paint(as,at)af.Strip(as)local au={
Textures={},Meshes={},Patterned=0}for av,aw in as:GetDescendants()do local ax=aw
:GetAttribute'SkinPattern'if ax then au.Patterned+=1 end if ax and not at.
Patterns[ax]then ax=aw:GetAttribute'BackupPattern'end local ay=ax and at.
Patterns[ax]if not ay then continue end local az,aA=ay.Channel1,ay.Channel2 if
aw:IsA'MeshPart'then for aB,aC in Enum.NormalId:GetEnumItems()do ar(aw,az[1],aq(
az),1,aC)ar(aw,aA[1],aq(aA),2,aC)end table.insert(au.Textures,aw:FindFirstChild(
ae))else local aB=aw:FindFirstChildOfClass'SpecialMesh'if aB then if not aB:
GetAttribute'OriginalVertexColor'then aB:SetAttribute('OriginalVertexColor',aB.
VertexColor)end if not aB:GetAttribute'OriginalTextureId'then aB:SetAttribute(
'OriginalTextureId',aB.TextureId)end local aC=aq(az)aB.VertexColor=Vector3.new(
aC.R,aC.G,aC.B)aB.TextureId=az[1]table.insert(au.Meshes,{Mesh=aB,TextureId=aB.
TextureId})local aD=aw:FindFirstChildOfClass'Texture'if aD then aD.Texture=aA[1]
aD.Color3=aq(aA)aD.Transparency=aw.Transparency table.insert(au.Textures,aD)else
table.insert(au.Textures,ar(aw,aA[1],aq(aA),1))end end end end au.Count=#as:
GetDescendants()return au end local as=function(as,at)local au=as:
GetDescendants()if#au~=at.Count then local av=0 for aw,ax in au do if ax:
GetAttribute'SkinPattern'then av+=1 end end if av~=at.Patterned then return true
end at.Count=#au end for av,aw in at.Textures do if not aw.Parent then return
true end end for av,aw in at.Meshes do if(af.Bared[aw.Mesh]or aw.Mesh.TextureId)
~=aw.TextureId then return true end end return false end local at={}local au=
function()return ag(function()local au=ab.Classes.Players.get()return au and au.
Character end)end function af.Held()local av=au()local aw=av and av.EquippedItem
return aw and aw.Name end local av=function(av,aw)local ax=av.EquippedItem if ax
and ax.Name==aw then return af.ById[ax.SkinId]end local ay=av.Inventory and av.
Inventory.Equipment for az,aA in{'Primary','Secondary'}do local aB=ay and ay[aA]
if aB and aB.Name==aw then return af.ById[aB.SkinId]end end return nil end
function af.Apply()if not next(ai.Value)and not next(at)then return end local aw
=au()local ax=aw and aw.Instance if not ax then return end for ay,az in{
'Equipped','Equipment'}do local aA=ax:FindFirstChild(az)for aB,aC in if aA then
aA:GetChildren()else{}do local aD=af.ById[ai.Value[aC.Name] ]local aE=at[aC]if
aD then if not aE or aE.Id~=aD.Id or as(aC,aE)then aE=af.Paint(aC,aD.Data)aE.Id=
aD.Id at[aC]=aE end elseif aE then af.Strip(aC)local aF=av(aw,aC.Name)if aF then
af.Paint(aC,aF.Data)end at[aC]=nil end end end for ay in at do if not ay.Parent
then at[ay]=nil end end end function af.Favorite(aw)return ag(function()return
ab.Libraries.Purchases:IsSkinFavorited(aw)end)==true end function af.Owned(aw)
return ag(function()return ab.Libraries.Purchases:HasSkin(aw)end)==true end
function af.PaintReal(aw,ax)if not af.Owned(ax)then return 0 end local ay=au()
local az=ay and ay.Inventory if not az then return 0 end local aA={}local aB=
function(aB)if aB and aB.Name==aw and aB.SkinId~=ax then table.insert(aA,aB)end
end for aC,aD in az.Equipment or{}do aB(aD)end for aC,aD in az.Containers or{}do
if aD.IsCarried then for aE,aF in aD.Occupants do aB(aF)end end end for aC,aD in
aA do task.spawn(function()az:Request('Paint',aD.Id,ax)end)end return#aA end
local aw=task.spawn(function()local aw while true do if#af.List==0 then if next(
ai.Value)then af.Load()end else local ax,ay=pcall(af.Apply)if not ax and ay~=aw
then aw=ay warn('[Onyx] skins:',ay)end end task.wait(0.1)end end)aa.OnCleanup(
function()task.cancel(aw)for ax in at do pcall(af.Strip,ax)local ay=au()local az
=ay and av(ay,ax.Name)if az then pcall(af.Paint,ax,az.Data)end end table.clear(
at)end)return af end function a.s()local aa=a.load'd'local ab=a.load'r'local ac=
aa.Flags local ad={['Very Rare']=Color3.fromRGB(235,75,75),Rare=Color3.fromRGB(
170,85,240),Uncommon=Color3.fromRGB(75,140,255),Common=Color3.fromRGB(150,165,
185),['No Drop Chance']=Color3.fromRGB(230,185,60)}local ae=function(ae)local af
=ae*100 return if af>=10 then`{math.round(af)}%`else`{math.round(af*10)/10}%`end
local af=function(af,ag)return af.Name<ag.Name end local ag=function(ag,ah,ai)if
(ag.Chance==nil)~=(ah.Chance==nil)then return ag.Chance~=nil end if ag.Chance~=
ah.Chance then if ai then return ag.Chance<ah.Chance end return ag.Chance>ah.
Chance end return af(ag,ah)end local ah={['Rarest First']=function(ah,ai)return
ag(ah,ai,true)end,['Most Common First']=function(ah,ai)return ag(ah,ai,false)end
,['Name A to Z']=af,['Name Z to A']=function(ah,ai)return af(ai,ah)end,Color=
function(ah,ai)local aj,ak=ah.Color:ToHSV()local al,am=ai.Color:ToHSV()local an,
aq=ak<0.15,am<0.15 if an~=aq then return aq end if not an and aj~=al then return
aj<al end return af(ah,ai)end,['Owned First']=function(ah,ai)if ah.Owned~=ai.
Owned then return ah.Owned end return af(ah,ai)end}return function(ai)local aj=
aa.Window:Tab{Name='Skins',Icon='brush',Wide=true}local ak=aj:Section{Name=
'Weapon Skins',Icon='cube'}local al=ak:Row()local am=al:Dropdown{Name='Weapon',
Options={},Multi=false,MaxRows=8,Tooltip='The gun the cards below are for.',Flag
='Skins/Weapon'}local an=al:Dropdown{Name='Sort By',Options={'Rarest First',
'Most Common First','Name A to Z','Name Z to A','Color','Owned First'},Default=
'Rarest First',Multi=false,Flag='Skins/Sort'}local aq=ak:Row()local ar=aq:
Dropdown{Name='Rarity',Options={'All','Very Rare','Rare','Uncommon','Common',
'No Drop Chance'},Default='All',Multi=false,Tooltip=
[[By the skin's chance in its shop pack. No Drop Chance: not rolled by any pack.]]
,Flag='Skins/Rarity'}local as=aq:Dropdown{Name='Pack',Options={'All Packs'},
Default='All Packs',Multi=false,MaxRows=8,Flag='Skins/Pack'}local at=ak:Row()
local au=at:Dropdown{Name='Show',Options={'Everything','Owned','Not Owned',
'Favorites'},Default='Everything',Multi=false,Flag='Skins/Show'}local av=at:
Textbox{Name='Search',Placeholder='Search skins',NoSave=true}local aw local ax
local ay={}local az=function(az)local aA=ay[az.Name]if aA then return aA end aA=
az.Template:Clone()local aB=aA:FindFirstChild'AmmoAnimation'for aC,aD in if aB
then aB:GetDescendants()else{}do if aD:IsA'BasePart'then aD.Transparency=1 end
end if aA.PrimaryPart then aA.PrimaryPart.Transparency=1 end ay[az.Name]=aA
return aA end local aA=function(aA,aB)local aC,aD=aB:GetBoundingBox()local aE=if
aD.X<=aD.Z then aC.RightVector else aC.LookVector local aF,aG=math.max(aD.X,aD.Z
),math.min(aD.X,aD.Z)local aH=Instance.new'Camera'aH.FieldOfView=30 local aI=
math.tan(math.rad(aH.FieldOfView/2))local aJ=1.6 local aK=math.max(aF/2/(aI*aJ),
aD.Y/2/aI)*1.08+aG/2 aH.CFrame=CFrame.lookAt(aC.Position+aE*aK,aC.Position)aH.
Parent=aA aA.CurrentCamera=aH end local aB=function(aB,aC)return function(aD)
local aE=az(aB):Clone()if aC then ab.Paint(aE,aC.Data)end aD.Ambient=Color3.
fromRGB(200,200,200)aD.LightColor=Color3.fromRGB(255,255,255)aD.LightDirection=
Vector3.new(-1,-2,-1)aE.Parent=aD aA(aD,aE)end end local aC,aD=false,false local
aE=function()return aa.Window.Visible and aa.Window.CurrentTab==aj end local aF=
function()aC=not aE()if aC then return end local aF=ax and ab.ByName[ax]if not
aF then aw:SetItems{}return end local aG=string.lower(av.Value or'')local aH,aI,
aJ=au.Value,ar.Value,as.Value local aK={}for aL,aM in ab.List do local aN=ab.
Owned(aM.Id)if aG~=''and not string.find(string.lower(aM.Name),aG,1,true)then
continue end if aI~='All'and ab.Rarity(aM.Chance)~=aI then continue end if aJ~=
'All Packs'and not aM.Packs[aJ]then continue end if(aH=='Owned'and not aN)or(aH
=='Not Owned'and aN)then continue end if aH=='Favorites'and not ab.Favorite(aM.
Id)then continue end table.insert(aK,{Skin=aM,Name=aM.Name,Chance=aM.Chance,
Color=aM.Color,Owned=aN})end table.sort(aK,ah[an.Value]or ah['Rarest First'])
local aL={}if aG==''then table.insert(aL,{Key=false,Name='Default',Draw=aB(aF,
nil)})end for aM,aN in aK do local aO=aN.Skin table.insert(aL,{Key=aO.Id,Name=aO
.Name,Color=ad[ab.Rarity(aO.Chance)],Tag=if aN.Owned then'OWNED'else nil,Note=aO
.Chance and ae(aO.Chance),Draw=aB(aF,aO)})end aw:SetItems(aL)aw:SetSelected(ab.
Get(ax)or false)end aw=ak:Gallery{Name='Skin Cards',Columns=4,CellHeight=78,
Height=246,Empty='Waiting for the game to load its skins',Callback=function(aG)
if not ax then return end ab.Set(ax,aG or nil)if aG and ac['Skins/Real'].Value
then ab.PaintReal(ax,aG)end end}local aG=aj:Section{Name='Character Skins',Icon=
'smile'}local aH=aG:Row()local aI=aH:Dropdown{Name='Slot',Options=table.clone(ab
.Slots),Default='Hat',Multi=false,MaxRows=8,Tooltip=
[[Where it is worn. Top and Bottom list the 3D pieces: plain shirts and trousers cannot be shown.]]
,Flag='Skins/Slot'}local aJ=aH:Textbox{Name='Search',Placeholder='Search items',
NoSave=true}local aK local aL local aM=function(aM)return function(aN)local aO=
aM:Clone()aN.Ambient=Color3.fromRGB(200,200,200)aN.LightColor=Color3.fromRGB(255
,255,255)aN.LightDirection=Vector3.new(-1,-2,1)aO.Parent=aN for aP,aQ in aO:
GetDescendants()do if aQ:IsA'BasePart'and aQ.Parent:IsA'Model'and aQ.Parent.
PrimaryPart==aQ then aQ.Transparency=1 end end local aP,aQ=aO:GetBoundingBox()
local aR=Instance.new'Camera'aR.FieldOfView=30 local aS=math.tan(math.rad(aR.
FieldOfView/2))local aT=math.max(aQ.X/2/(aS*1.6),aQ.Y/2/aS)*1.15+aQ.Z/2 aR.
CFrame=CFrame.lookAt(aP.Position+Vector3.new(0.35,0.15,-1).Unit*aT,aP.Position)
aR.Parent=aN aN.CurrentCamera=aR end end local aN=function()aD=aL~=nil and not
aE()if not aL or aD then return end local aN=string.lower(aJ.Value or'')local aO
={}if aN==''then table.insert(aO,{Key=false,Name='Your Own'})end for aP,aQ in aL
[aI.Value]or{}do if aN==''or string.find(string.lower(aQ.Label),aN,1,true)then
table.insert(aO,{Key=aQ.Name,Name=aQ.Label,Draw=aM(aQ.Template)})end end aK:
SetItems(aO)aK:SetSelected(ab.Outfit()[aI.Value]or false)end aK=aG:Gallery{Name=
'Outfit Cards',Columns=4,CellHeight=78,Height=246,Empty=
'Waiting for the game to load its items',Callback=function(aO)ab.Wear(aI.Value,
aO or nil)end}aG:Button{Name='Take Everything Off',Tooltip=
[[Back to what you really wear. Character skins only change what you see.]],
Callback=function()ab.Undress()end}aI:OnChanged(aN)aJ:OnChanged(aN)ab.OnOutfit(
function()aK:SetSelected(ab.Outfit()[aI.Value]or false)end)local aO=task.spawn(
function()repeat aL=ab.Wearables()if not aL then task.wait(1)end until aL aN()
end)local aP=aj:Section{Name='Options',Icon='gear'}aP:Toggle{Name=
'Follow Held Weapon',Default=true,Tooltip=
'Picks the gun you are holding in the list above.',Flag='Skins/Follow'}aP:Toggle
{Name='Real Skin When Owned',Default=true,Tooltip=
[[For skins marked OWNED the game is asked to paint your gun, so everyone sees it. Any other skin shows on your screen only.]]
,Flag='Skins/Real'}aP:Button{Name='Use This Skin On Every Gun',Callback=function
()local aQ=ax and ab.Get(ax)if not aQ then aa.Notify{Text='Pick a skin first.',
Icon='cube'}return end ab.SetAll(aQ)end}aP:Button{Name='Clear All Skins',Confirm
=true,Callback=function()ab.SetAll(nil)end}local aQ={}local aR=function(aR)if aR
==ax or not ab.ByName[aR]then return end ax=aR aF()end am:OnChanged(function(aS)
if aQ[aS]then aR(aQ[aS])end end)for aS,aT in{av,an,ar,as,au}do aT:OnChanged(aF)
end ab.OnChanged(function()if ax then aw:SetSelected(ab.Get(ax)or false)end end)
local aS=task.spawn(function()while not ab.Load()do task.wait(1)end local aS={}
for aT,aV in ab.Weapons do table.insert(aS,aV.Label)aQ[aV.Label]=aV.Name end am:
SetOptions(aS)local aT=table.clone(ab.Packs)table.insert(aT,1,'All Packs')as:
SetOptions(aT)local aV local aW=aQ[am.Value]or(ab.Weapons[1]and ab.Weapons[1].
Name)if aW then aR(aW)am:Set(ab.ByName[aW].Label)end while true do local aX=ab.
Held()if ac['Skins/Follow'].Value and aX~=aV and ab.ByName[aX]then am:Set(ab.
ByName[aX].Label)aR(aX)end aV=aX task.wait(0.25)end end)local aT=task.spawn(
function()while true do task.wait(0.1)if(aC or aD)and aE()then if aC then aF()
end if aD then aN()end end end end)aa.OnCleanup(function()task.cancel(aS)task.
cancel(aO)task.cancel(aT)end)end end function a.t()local aa=a.load'd'return
function()local ab=aa.Window:Tab{Name='Extras',Icon='plus'}do local ac=ab:
Section{Name='Aspect Ratio',Icon='layout',Side=1}ac:Toggle{Name='Enabled',
Default=false,KeybindName='Aspect Ratio',Tooltip='Stretches the picture.',Flag=
'Extras/Aspect/Enabled'}ac:Slider{Name='Width',Min=50,Max=150,Default=100,Suffix
='%',Flag='Extras/Aspect/Width'}ac:Slider{Name='Height',Min=50,Max=150,Default=
75,Suffix='%',Flag='Extras/Aspect/Height'}end do local ac=ab:Section{Name=
'Server',Icon='user',Side=2}ac:Toggle{Name='Join/Leave Logs',Default=false,
Tooltip='Says when a player joins or leaves.',Flag='Extras/JoinLeave'}end end
end function a.u()local aa=a.load'd'local ab=a.load'h'return function(ac)local
ad=aa.Window:Tab{Name='Movement',Icon='forward'}do local ae=ad:Section{Name=
'Sprint and Aim',Icon='target',Side=1}ae:Toggle{Name='Always Sprint',Default=
false,KeybindName='Always Sprint',Tooltip=
[[Sprints whenever you move, unless you are crouching or aiming.]],Warning=true,
Flag='Misc/Actions/AlwaysSprint'}ae:Toggle{Name='Shoot While Sprinting',Default=
false,Tooltip='Using a weapon no longer stops your sprint.',Warning=true,Flag=
'Misc/Actions/ShootSprint'}ae:Toggle{Name='Aim While Sprinting',Default=false,
Tooltip=
[[Aiming keeps sprint speed, if you were sprinting or hold the sprint key. The server may check the speed.]]
,Warning=true,Needs='Hooks',Flag='Misc/Actions/AimSprint'}ae:Toggle{Name=
'Aim While Jumping',Default=false,Tooltip=
[[Jumping and falling no longer take you out of aim. The server may notice aiming in the air.]]
,Warning=true,Flag='Misc/Actions/JumpAim'}ae:Toggle{Name='Instant Aim',Default=
false,Tooltip=
[[The gun and the view snap into aim. Applies to a weapon from the moment you hold it with this on.]]
,Needs='Readonly',Flag='Misc/Actions/InstantAim'}end do local ae=ad:Section{Name
='No Limits',Icon='gear',Side=1}ae:Toggle{Name='No Stagger',Default=false,
Tooltip='Being staggered no longer stops you.',Warning=true,Needs='Hooks',Flag=
'Misc/Actions/NoStagger'}ae:Toggle{Name='No Fall Stun',Default=false,Tooltip=
[[No landing animation, so no stop after a long drop. Fall damage is unchanged.]]
,Warning=true,Needs='Hooks',Flag='Misc/Actions/NoFallStun'}ae:Toggle{Name=
'Bunny Hop',Default=false,KeybindName='Bunny Hop',Tooltip=
[[Hold jump to keep jumping, with no pause between jumps. The server may count them.]]
,Warning=true,Flag='Misc/Actions/BunnyHop'}ae:Toggle{Name='Air Jump',Default=
false,KeybindName='Air Jump',Tooltip=
[[Press jump again while you are in the air for a second jump. Once until you land. The server may put you back, and counts a fall as it always does.]]
,Warning=true,Flag='Misc/Actions/AirJump'}ae:Toggle{Name='No Jump Cooldown',
Default=false,Tooltip=
[[No pause between jumps, also not the longer one in a fight. The server may count them.]]
,Warning=true,Flag='Misc/Actions/NoJumpCooldown'}ae:Toggle{Name='Inventory Move'
,Default=false,Tooltip=
[[Walk, sprint and jump with the inventory open. The server may notice movement while a menu is up.]]
,Warning=true,Flag='Misc/Actions/InventoryMove'}ae:Toggle{Name='Instant Vault',
Default=false,Tooltip='Vaults and ledge climbs finish much faster.',Warning=true
,Flag='Misc/Actions/InstantVault'}ae:Toggle{Name='Ladder And Seat Equip',Default
=false,Tooltip=
[[Keeps what you hold when you get on a ladder or into a vehicle, and lets you take out, use, aim and reload there. The server may refuse what you take out or reload there; a gun already in your hands is the safest.]]
,Warning=true,Flag='Misc/Actions/LadderEquip'}ae:Toggle{Name='Use While Falling'
,Default=false,Tooltip='Falling no longer cancels reloads and consumables.',Flag
='Misc/Actions/UseFalling'}ae:Toggle{Name='No Swim Limits',Default=false,Tooltip
=
[[Water is treated as ground: shoot, aim and use items in it. Others see you walk, and the server may refuse.]]
,Warning=true,Flag='Misc/Actions/NoSwim'}local af=ae:Toggle{Name='Walk On Water'
,Default=false,KeybindName='Walk On Water',Tooltip=
[[Puts a floor only you have on the water, so you walk, shoot and use items on it. The server has no floor there and may put you back: it then stops until you have been on land.]]
,Warning=true,Flag='Misc/WaterWalk/Enabled'}af:Settings():Slider{Name='Sink',Min
=0,Max=5,Default=0,Decimals=1,Suffix=' st',Tooltip=
[[How far under the surface you walk. 0 is on top. The server judges your height over the floor under the water, so sink more if it puts you back.]]
,Flag='Misc/WaterWalk/Sink'}end do local ae=ad:Section{Name='Fly',Icon='globe',
Side=2}ae:Toggle{Name='Fly',Default=false,KeybindName='Fly',Tooltip=
[[Move where you look. Jump goes up, Left Ctrl goes down, Shift is faster. Turning it off in the air sets you down slowly.]]
,Warning=true,Flag='Misc/Fly/Enabled'}ae:Toggle{Name='Safe Takeoff',Default=true
,Tooltip=
[[Taking off from the ground, vaults and holds your flight to Takeoff Speed until you have been 50 studs up, falling, for Takeoff Wait. Switched on in the air it is full speed at once. A fall of 2 seconds starts fly by itself. Off: no takeoff, which can get you put back, and that fall kills.]]
,Flag='Misc/Fly/SafeTakeoff'}ae:Slider{Name='Takeoff Speed',Min=16,Max=24,
Default=24,Suffix=' st/s',Tooltip='The fastest you can fly while taking off.',
Flag='Misc/Fly/TakeoffSpeed'}ae:Slider{Name='Takeoff Wait',Min=1,Max=20,Default=
3,Suffix=' s',Tooltip=
'How long you have to be up before the takeoff limit ends.',Flag=
'Misc/Fly/TakeoffWait'}ae:Slider{Name='Speed',Min=10,Max=2000,Default=16,Suffix=
' st/s',Flag='Misc/Fly/Speed'}ae:Slider{Name='Shift Multiplier',Min=1.5,Max=20,
Default=3,Decimals=1,Suffix='x',Flag='Misc/Fly/Boost'}ae:Toggle{Name='Spider',
Default=false,KeybindName='Spider',Tooltip=
'Hold forwards against a wall to climb it.',Warning=true,Flag=
'Misc/Spider/Enabled'}ae:Slider{Name='Climb Speed',Min=6,Max=30,Default=14,
Suffix='st/s',Flag='Misc/Spider/Speed'}end do local ae=ad:Section{Name=
'Spin Bot',Icon='reset',Side=2,Needs='Hooks'}ae:Toggle{Name='Spin Bot',Default=
false,KeybindName='Spin Bot',Tooltip=
[[Spins your character on the spot, and turns the look direction your client reports. Whether the server shows it to others is its call, and it may notice.]]
,Warning=true,Flag='Misc/Spin/Enabled'}ae:Slider{Name='Spin Speed',Min=60,Max=
3600,Default=720,Suffix=' deg/s',Tooltip=
'How fast it turns. 360 is one turn a second.',Flag='Misc/Spin/Speed'}end local
ae=aa.Window:Tab{Name='Teleport',Icon='pin'}do local af=ae:Section{Name=
'To Player',Icon='globe',Side=1,Needs='Upvalues'}af:PlayerList{Name=
'Teleport Players',NoSave=true,Actions={'Teleport'},Momentary={'Teleport'},
Callback=function(ag)aa.Window:Dialog{Title='Teleport',Text=
[[To get you there, this kills you first (it keeps trying until the fall counts), and you lose what you carry. Once you have respawned you are taken to where the player is. Respawn yourself if you are not on Instant Respawn.]]
,Confirm='Kill And Teleport',Cancel='Cancel',Callback=function(ah)if ah and ab.
Teleport then ab.Teleport.Visit(ag)end end}end}end do local af=ae:Section{Name=
'To Map Spot',Icon='globe',Side=1,Needs='Upvalues'}af:Toggle{Name=
'Click Map Teleport',Default=false,Tooltip=
[[Right click a spot or an event on the game's map (with this menu closed) to go there. It asks first, then kills you, and you lose what you carry. If your ping key is the right mouse button, hold Left Ctrl too.]]
,Warning=true,Flag='Misc/MapTeleport'}end do local af=ae:Section{Name=
'To Vehicle',Icon='globe',Side=2,Needs='Upvalues'}local ag={}for ah,ai in(if ab.
Teleport then ab.Teleport.Vehicles()else{})do table.insert(ag,ai.Label)end local
ah=af:Dropdown{Name='Vehicle',Options=ag,Default=ag[1],Empty='No vehicles found'
,Multi=false,NoSave=true,MaxRows=8,Tooltip=
[[Every vehicle in the world. The list refreshes while the menu is open.]]}ab.
VehicleDropdown=ah local ai=function()if not ab.Teleport then return nil end for
ai,aj in ab.Teleport.Vehicles()do if aj.Label==ah.Value then return aj.Model end
end aa.Notify('Pick a vehicle first.','info')return nil end af:Button{Name=
'Kill And Teleport To Vehicle',Tooltip=
[[Kills you first, then you spawn at the vehicle. A jump right after a spawn is the one the server does not fight. You lose what you carry.]]
,Callback=function()local aj=ai()if not aj then return end aa.Window:Dialog{
Title='Teleport To Vehicle',Text=
[[This kills you first (it keeps trying until the fall counts), and you lose what you carry. Once you have respawned you are taken to the vehicle.]]
,Confirm='Kill And Teleport',Cancel='Cancel',Callback=function(ak)if ak and ab.
Teleport then ab.Teleport.VisitVehicle(aj)end end}end}aa.OnCleanup(function()ab.
VehicleDropdown=nil end)end do local af=ae:Section{Name='Respawn',Icon='reset',
Side=2}local ag=af:Toggle{Name='Instant Respawn',Default=false,Description=
[[Replaces the death screen: you respawn as soon as you die, looking at your body until you are back. You do not see who killed you, and how soon you return is up to the server.]]
,Flag='Misc/FastRespawn'}ag:Settings():Slider{Name='Death Camera',Min=0.5,Max=5,
Default=0.5,Decimals=1,Suffix=' s',Tooltip=
[[How long you stay on your body before the respawn is asked for.]],Flag=
'Misc/FastRespawn/Delay'}af:Toggle{Name='Auto Fix Loading Screen',Default=true,
Description=
[[If the loading screen stays up after you spawn, clears it. With no character for a while it opens the Play menu.]]
,Flag='Misc/AutoFixLoading'}af:Button{Name='Fix Respawn Screen',Tooltip=
[[For when you are stuck on the loading screen after dying. Clears it, and if you have no character, opens the Play menu so you can spawn again.]]
,Callback=function()if ab.FixRespawn then ab.FixRespawn()end end}af:Toggle{Name=
'Respawn Teleport',Default=false,Tooltip=
[[After you die and respawn, moves you back to where you died. The server may refuse a jump that far.]]
,Warning=true,Needs='Upvalues',Flag='Misc/Respawn/Enabled'}af:Slider{Name=
'Fall Height',Min=100,Max=1500,Default=300,Suffix=' st',Tooltip=
[[How high you are thrown. A smaller jump is less likely to be rubberbanded, a bigger fall hurts more.]]
,Flag='Misc/Kill/Height'}af:Slider{Name='Fall Speed',Min=100,Max=800,Default=400
,Suffix=' st/s',Tooltip=
[[How fast you are thrown down, and the least speed you keep until you land. Faster kills sooner and in fewer tries, a speed the server will not accept is rubberbanded.]]
,Flag='Misc/Kill/Speed'}af:Button{Name='Force Kill',Tooltip=
[[Throws you far up and lets you fall, trying again when the server puts you back. The game has no way to die on request.]]
,Callback=function()aa.Window:Dialog{Title='Force Kill',Text=
[[You will be thrown into the air and fall, again and again (up to 10 times) until it counts and you die. You lose what you carry. Get out of any vehicle first.]]
,Confirm='Kill Me',Cancel='Cancel',Callback=function(ah)if ah and ab.Teleport
then ab.Teleport.Kill()end end}end}end end end function a.v()local aa=a.load'd'
local ab=a.load'h'return function(ac)local ad=aa.Window:Tab{Name='Vehicle',Icon=
'car'}do local ae=ad:Section{Name='Vehicle Fly',Icon='globe',Side=1}ae:Toggle{
Name='Vehicle Fly',Default=false,KeybindName='Vehicle Fly',Tooltip=
[[W and S fly where you look, A and D sideways, Space up, Left Control down. The server may notice a flying vehicle.]]
,Warning=true,Flag='Misc/Vehicle/Fly/Enabled'}ae:Slider{Name='Fly Speed',Min=10,
Max=1000,Default=80,Suffix=' st/s',Tooltip='How fast the vehicle flies.',Flag=
'Misc/Vehicle/Fly/Speed'}ae:Slider{Name='Ramp Time',Min=0.1,Max=5,Default=1.5,
Decimals=1,Suffix=' s',Tooltip=
[[How long going from standing still to full speed takes, and the same to stop. Applies with Safe Flight off too. The server hurt the engine when the vehicle stopped dead from a very high speed, so a longer time is gentler.]]
,Flag='Misc/Vehicle/Fly/Ramp'}ae:Toggle{Name='Height Limit',Default=true,Tooltip
=
[[Keeps the vehicle from rising more than this far above the ground, and brings it back down if it is higher. In case the server cannot take a vehicle that high.]]
,Flag='Misc/Vehicle/Fly/Limit'}ae:Slider{Name='Max Height',Min=5,Max=300,Default
=20,Suffix=' st',Tooltip='How far above the ground the vehicle may go.',Flag=
'Misc/Vehicle/Fly/Height'}ae:Toggle{Name='Lower On Damage',Default=true,Tooltip=
[[When the vehicle is hurt while flying, lowers Max Height by a third (down to 5), at most every few seconds, and brings it down to that height. Keeps lowering until the hits stop.]]
,Flag='Misc/Vehicle/Fly/LowerOnHit'}ae:Toggle{Name='Safe Flight',Default=false,
Tooltip=
[[Stops in front of walls and the ground instead of hitting them, turns gently and lands softly when you turn fly off. Hard impacts and sudden stops are what wreck a vehicle.]]
,Flag='Misc/Vehicle/Fly/Safe'}ae:Toggle{Name='Suppress Vehicle Step',Default=
false,Tooltip=
[[Stops the game's own driving step while you fly. The game moves the wheels, steers and adds drag to your vehicle every frame. Off for the length of the flight, the wheels stand still and nothing drags on it. It is switched back on when you land or leave the seat.]]
,Flag='Misc/Vehicle/Fly/NoStep'}end do local ae=ad:Section{Name='Handling',Icon=
'gear',Side=2}ae:Slider{Name='Top Speed',Min=0.5,Max=5,Default=1,Decimals=1,
Suffix='x',Tooltip=
[[Multiplies the top speed, forwards and in reverse. The server may notice speeds the vehicle cannot reach.]]
,Warning=true,Flag='Misc/Vehicle/Speed'}ae:Slider{Name='Acceleration',Min=0.5,
Max=5,Default=1,Decimals=1,Suffix='x',Tooltip=
[[Motor strength: how fast it gets up to speed and climbs hills.]],Warning=true,
Flag='Misc/Vehicle/Torque'}ae:Slider{Name='Grip',Min=0.5,Max=3,Default=1,
Decimals=1,Suffix='x',Tooltip='Tyre friction. Higher slides less in turns.',
Warning=true,Flag='Misc/Vehicle/Grip'}ae:Toggle{Name='All Terrain',Default=false
,Tooltip='Sand, mud and grass drive like a road.',Warning=true,Flag=
'Misc/Vehicle/AllTerrain'}ae:Toggle{Name='Full Steering',Default=false,Tooltip=
'Keeps the full turning angle at high speed.',Warning=true,Flag=
'Misc/Vehicle/FullSteering'}end do local ae=ad:Section{Name='Driving Aids',Icon=
'reset',Side=2}ae:Toggle{Name='Keep Upright',Default=false,Tooltip=
'Turns the vehicle back onto its wheels when it tips over.',Warning=true,Flag=
'Misc/Vehicle/Upright'}ae:Toggle{Name='Always Drivable',Default=false,Tooltip=
[[Keeps the throttle working when the server says the vehicle can't drive, most likely no fuel or a broken engine. The server may notice.]]
,Warning=true,Flag='Misc/Vehicle/AlwaysDrivable'}ae:Toggle{Name=
'Ignore Tire Damage',Default=false,Tooltip=
[[Damaged wheels drive at full speed. Only the slowdown your own game applies is removed.]]
,Warning=true,Needs={'Hooks','Upvalues'},Flag='Misc/Vehicle/NoTireDamage'}ae:
Button{Name='Flip Upright',Callback=function()if ab.Vehicle then ab.Vehicle.
FlipUpright()end end}end end end function a.w()local aa=a.load'd'local ab=a.load
'h'return function(ac)local ad=aa.Window:Tab{Name='Inventory',Icon='bag'}do
local ae=ad:Section{Name='Auto Loot',Icon='cube',Side=1}ae:Toggle{Name='Enabled'
,Default=false,KeybindName='Auto Loot',Tooltip=
[[Takes what you are short of from the ground and from searched containers in the inventory's list. Turn on Auto Search and Instant Interact to have them searched for you. The server decides what you get.]]
,Flag='Misc/Loot/Enabled'}ae:Toggle{Name='Floor Loot',Default=true,Tooltip=
'Also takes what lies on the ground nearby.',Flag='Misc/Loot/Ground'}ae:Toggle{
Name='Upgrade Weapons',Default=true,Tooltip=
'Swaps a held gun for one that scores at least 10% higher.',Flag=
'Misc/Loot/Upgrade'}ae:Dropdown{Name='Rank By',Options={'Damage Per Second',
'Damage Per Shot','Muzzle Velocity'},Default='Damage Per Second',Flag=
'Misc/Loot/RankBy'}ae:Toggle{Name='Gear And Clothing',Default=true,Tooltip=
[[Fills empty clothing and bag slots, and takes perk gear you don't have.]],Flag
='Misc/Loot/Gear'}ae:Slider{Name='Magazines Per Gun',Min=0,Max=10,Default=3,Flag
='Misc/Loot/Mags'}ae:Slider{Name='Loose Rounds',Min=0,Max=500,Default=90,Flag=
'Misc/Loot/Rounds'}ae:Slider{Name='Medical Items',Min=0,Max=20,Default=3,Flag=
'Misc/Loot/Meds'}ae:Slider{Name='Food',Min=0,Max=10,Default=2,Flag=
'Misc/Loot/Food'}ae:Slider{Name='Drinks',Min=0,Max=10,Default=2,Flag=
'Misc/Loot/Drinks'}ae:Slider{Name='Spare Guns',Min=0,Max=5,Default=0,Tooltip=
'Extra guns to carry in your bags, to sell or hand out.',Flag=
'Misc/Loot/SpareGuns'}ae:Slider{Name='Grab Delay',Min=0.2,Max=3,Default=0.6,
Decimals=1,Suffix='s',Flag='Misc/Loot/Delay'}end do local ae=ad:Section{Name=
'Interact',Icon='key',Side=1}ae:Toggle{Name='Instant Interact',Default=false,
Tooltip=
[[No hold time on interaction prompts. Containers in the inventory's list start searching with a click, with no need to hold, and keep searching if you let go. The server times the search itself, so it can still take a moment.]]
,Needs='Hooks',Flag='Misc/InstantUse'}ae:Toggle{Name='Auto Search',Default=false
,Tooltip=
[[Starts searching each container in the inventory's list by itself while the inventory is open, one after another. Needs Instant Interact on.]]
,Needs={'Hooks','Modules'},Flag='Misc/Interact/AutoSearch'}ae:Toggle{Name=
'Interact Through Walls',Default=false,Tooltip=
'Prompts stay available behind walls.',Flag='Misc/Interact/Walls'}ae:Toggle{Name
='No Inventory Blur',Default=false,Tooltip=
'Keeps the world sharp behind the inventory.',Flag='Misc/Interact/NoBlur'}ae:
Button{Name='Organize Inventory',Callback=function()ab.Inventory.Organize()end}
ae:Button{Name='Drop Everything',Confirm='Drop all items?',Callback=function()ab
.Inventory.DumpAll()end}end do local ae=ad:Section{Name='Auto Consume',Icon=
'check',Side=2}local af=ae:Toggle{Name='Enabled',Default=false,KeybindName=
'Auto Consume',Tooltip=
'Eats, drinks and heals for you when a bar drops low enough.',Flag=
'Misc/Consume/Enabled'}af:Settings():Toggle{Name='Notify On Use',Default=true,
Tooltip='A notification each time something is used.',Flag='Misc/Consume/Notify'
}ae:Slider{Name='Drink Below',Min=5,Max=95,Default=40,Suffix='%',Tooltip=
'Drinks when hydration drops under this.',Flag='Misc/Consume/Drink'}ae:Slider{
Name='Eat Below',Min=5,Max=95,Default=40,Suffix='%',Tooltip=
'Eats when energy drops under this.',Flag='Misc/Consume/Eat'}ae:Slider{Name=
'Heal Below',Min=5,Max=95,Default=50,Suffix='%',Tooltip=
'Heals when health drops under this.',Flag='Misc/Consume/Heal'}ae:Toggle{Name=
'Use Medical Too',Default=false,Tooltip=
[[Heals with bandages and medical items, not only food and drink.]],Flag=
'Misc/Consume/Medical'}end end end function a.x()local aa=a.load'd'local ab=a.
load'h'return function(ac)local ad=aa.Window:Tab{Name='Utility',Icon='sliders'}
do local ae=ad:Section{Name='Alerts',Icon='gear',Side=1}ae:Toggle{Name=
'Shot At Warning',Default=false,Color=Color3.fromRGB(255,90,60),Tooltip=
[[An arrow and a notice when someone's shot passes close to your head. Squad mates and whitelisted players are left out.]]
,Needs={'Upvalues','Drawing'},Flag='Misc/ShotWarning'}ae:Toggle{Name=
'Join Alerts',Default=false,Tooltip=
'A notification when someone joins or leaves.',Flag='Misc/JoinAlerts'}local af=
ae:Toggle{Name='Staff Alert',Default=true,Tooltip=
[[A notification when a moderator, administrator, developer or tester is in your server, with their rank.]]
,Flag='Misc/Staff/Alert',Callback=function(af)if af and ab.StaffCheck then ab.
StaffCheck()end end}local ag=af:Settings()ag:Toggle{Name='Leave Server',Default=
false,Tooltip='Leaves the game as soon as one is found. Testers count too.',Flag
='Misc/Staff/Leave'}ag:Toggle{Name='Unload On Detection',Default=false,Tooltip=
[[Unloads the script when one is found or already here. Testers count too.]],
Flag='Misc/Staff/Unload'}local ah=ae:Toggle{Name='Nearby Player Alert',Default=
true,Tooltip=
[[A notification when a player comes within range. Squad mates are left out.]],
Flag='Misc/NearbyPlayer'}ah:Settings():Slider{Name='Range',Min=20,Max=500,
Default=120,Suffix=' st',Tooltip='How close a player has to get.',Flag=
'Misc/NearbyPlayer/Range'}local ai=ae:Toggle{Name='Low Health Alert',Default=
true,Tooltip='A notification when your health drops under the set share.',Flag=
'Misc/LowHealth'}ai:Settings():Slider{Name='Threshold',Min=5,Max=80,Default=35,
Suffix='%',Tooltip='The share of full health.',Flag='Misc/LowHealth/Threshold'}
end do local ae=ad:Section{Name='Auto Ping',Icon='search',Side=1}ae:Toggle{Name=
'Enabled',Default=false,KeybindName='Auto Ping',Tooltip=
[[Pings silent aim's target for your squad when you can see them, with the ping type you last used.]]
,Flag='Combat/Ping/Enabled'}ae:Slider{Name='Max Distance',Min=50,Max=1000,
Default=300,Suffix='st',Flag='Combat/Ping/Distance'}ae:Slider{Name='Interval',
Min=1,Max=15,Default=4,Suffix='s',Flag='Combat/Ping/Interval'}end do local ae=ad
:Section{Name='Privacy',Icon='user',Side=1}local af=ae:Toggle{Name='Hide Name',
Default=false,Tooltip=
[[Swaps your name in the game's and Roblox's menus, chat and player list. Only on your screen: everyone else still sees the real one.]]
,Flag='Misc/Privacy'}af:Settings():Toggle{Name='Hide Avatar',Default=true,
Tooltip=
[[Blanks your profile picture in the menus too. Your character looks the same.]]
,Flag='Misc/Privacy/Avatar'}ae:Textbox{Name='Shown As',Placeholder='Player',
Default='Player',Tooltip='The name shown in place of yours.',Flag=
'Misc/Privacy/Name'}local ag=ae:Toggle{Name='Hide Other Names',Default=false,
Tooltip=
[[Everyone else shows as Player 1, Player 2 and so on, on your screen only. ESP and this menu too.]]
,Flag='Misc/Privacy/Others'}ag:Settings():Toggle{Name='Hide Their Avatars',
Default=true,Tooltip='Blanks their profile pictures in the menus too.',Flag=
'Misc/Privacy/Faces'}ae:Toggle{Name='Hide Server Name',Default=false,Tooltip=
[[Hides this server's name, ID and location on your screen, so a video or stream does not give it away.]]
,Flag='Misc/Privacy/Server'}ae:Toggle{Name='Invite Blocker',Default=false,
Tooltip=
[[Declines squad invites as they arrive: no invite card, no sound, and the squad list stays closed.]]
,Needs='Upvalues',Flag='Misc/InviteBlocker'}end do local ae=ad:Section{Name=
'Staff',Icon='user',Side=1}ab.StaffList=ae:PlayerList{Name='Staff',Actions={},
Search=false,Height=124,Empty='No staff in the server',NoSave=true,Filter=
function(af)return ab.StaffRanks~=nil and ab.StaffRanks[af]~=nil end,TagColors={
Contractor=Color3.fromRGB(120,170,220),Tester=Color3.fromRGB(120,170,220),
Moderator=Color3.fromRGB(240,170,80),['Senior Moderator']=Color3.fromRGB(240,170
,80),Administrator=Color3.fromRGB(230,88,88),['Chief Administrator']=Color3.
fromRGB(230,88,88),Developer=Color3.fromRGB(230,88,88)}}end do local ae=ad:
Section{Name='Spectate',Icon='user',Side=2,Needs='Hooks'}ae:PlayerList{Name=
'Players',Actions={'Spectate'},Momentary={'Spectate'},Callback=function(af)if ab
.SpectateTarget then ab.SpectateTarget=af return end aa.Window:Dialog{Title=
'Spectate',Text=
[[Spectating loads the map around the other player while your own character stays where it is. This can cause lag, missing or late rendering and brief frame drops, especially when they are far away. Press Stop Spectating to bring your view back.]]
,Confirm='Continue',Cancel='Cancel',Callback=function(ag)if ag then ab.
SpectateTarget=af end end}end}ae:Segmented{Name='View',Options={'Third Person',
'First Person'},Default='Third Person',Tooltip=
'Watch from behind them or through their eyes.',Flag='Misc/Spectate/View'}ae:
Slider{Name='Distance',Min=4,Max=40,Default=12,Suffix='st',Tooltip=
'How far behind them the camera sits.',Flag='Misc/Spectate/Distance',DependsOn=
'Misc/Spectate/View',DependsValue='Third Person'}ae:Toggle{Name='Info Panel',
Default=true,Tooltip=
[[Everything the server sends about them, on screen while you watch. Their inventory is not asked for.]]
,Flag='Misc/Spectate/Info'}aa.SpectateCard=aa.Window:Card{Title='Spectating',
Icon='user',Width=260,Rows=48,LabelWidth=104,Top=0.08,Empty=
'Not spectating anyone',Shown=function()return aa.Flags['Misc/Spectate/Info'].
Value==true end}ae:Button{Name='Stop Spectating',Callback=function()ab.
SpectateTarget=nil end}end end end function a.y()local aa={Threads={},Drawings={
},Connections={}}local ab=a.load'd'function aa.NewThread(ac,...)local ad=task.
spawn(ac,...)table.insert(aa.Threads,ad)return ad end function aa.Drawing(ac,ad)
local ae=Drawing.new(ac)for af,ag in ad do ae[af]=ag end table.insert(aa.
Drawings,ae)return ae end function aa.Connection(ac)table.insert(aa.Connections,
ac)return ac end function aa.Cleanup()for ac,ad in aa.Threads do if coroutine.
status(ad)~='dead'then pcall(task.cancel,ad)end end for ac,ad in aa.Connections
do pcall(ad.Disconnect,ad)end for ac,ad in aa.Drawings do pcall(function()ad:
Remove()end)end table.clear(aa.Threads)table.clear(aa.Drawings)table.clear(aa.
Connections)end ab.OnCleanup(function()aa.Cleanup()end)return aa end function a.
z()local aa=a.load'b'if aa.Immediate then return DrawingImmediate end if not aa.
Drawing then return nil end local ab=game:GetService'RunService'local ac=a.load
'd'local ad={Fonts=Drawing.Fonts}local ae={}local af={}local ag,ah=0 local ai=
function(ai)local aj=ae[ai]if not aj then aj={Number=ai,Work={},Pools={},Used={}
}ae[ai]=aj table.insert(af,aj)table.sort(af,function(ak,al)return ak.Number<al.
Number end)end return aj end local aj=function(aj,ak,al)if aj.Last[ak]~=al then
aj.Last[ak]=al aj.Object[ak]=al end end local ak=function(ak)local al=ah.Pools[
ak]if not al then al={}ah.Pools[ak]=al end local am=(ah.Used[ak]or 0)+1 ah.Used[
ak]=am local an=al[am]if not an then an={Object=Drawing.new(ak),Last={}}al[am]=
an end ag+=1 aj(an,'ZIndex',ah.Number*100000+ag)return an end local al=function(
al,am,an)aj(al,'Color',am)aj(al,'Transparency',an)aj(al,'Visible',true)end
function ad.Line(am,an,aq,ar,as)local at=ak'Line'aj(at,'From',am)aj(at,'To',an)
aj(at,'Thickness',as)al(at,aq,ar)end local am=function(am,an,aq,ar,as,at,au)
local av=ak'Circle'aj(av,'Position',am)aj(av,'Radius',an)aj(av,'NumSides',as)aj(
av,'Filled',au)aj(av,'Thickness',at)al(av,aq,ar)end function ad.Circle(an,aq,ar,
as,at,au)am(an,aq,ar,as,at,au,false)end function ad.FilledCircle(an,aq,ar,as,at)
am(an,aq,ar,as,at,1,true)end local an=function(an,aq,ar,as,at,au,av)local aw=ak
'Triangle'aj(aw,'PointA',an)aj(aw,'PointB',aq)aj(aw,'PointC',ar)aj(aw,'Filled',
av)aj(aw,'Thickness',au)al(aw,as,at)end function ad.Triangle(aq,ar,as,at,au,av)
an(aq,ar,as,at,au,av,false)end function ad.FilledTriangle(aq,ar,as,at,au)an(aq,
ar,as,at,au,1,true)end local aq=function(aq,ar,as,at,au,av)local aw=ak'Square'
aj(aw,'Position',aq)aj(aw,'Size',ar)aj(aw,'Filled',av)aj(aw,'Thickness',au)al(aw
,as,at)end function ad.Rectangle(ar,as,at,au,av,aw)aq(ar,as,at,au,aw,false)end
function ad.FilledRectangle(ar,as,at,au)aq(ar,as,at,au,1,true)end local ar=
function(ar,as,at,au,av,aw,ax,ay,az)local aA=ak'Text'aj(aA,'Position',ar)aj(aA,
'Font',as)aj(aA,'Size',at)aj(aA,'Text',aw)aj(aA,'Center',ax==true)aj(aA,
'Outline',ay)if ay then aj(aA,'OutlineColor',az)end al(aA,au,av)end function ad.
Text(as,at,au,av,aw,ax,ay)ar(as,at,au,av,aw,ax,ay,false)end function ad.
OutlinedText(as,at,au,av,aw,ax,ay,az,aA)ar(as,at,au,av,aw,az,aA,true,ax)end
function ad.GetPaint(as)local at=ai(as)return{Connect=function(au,av)table.
insert(at.Work,av)return{Disconnect=function()local aw=table.find(at.Work,av)if
aw then table.remove(at.Work,aw)end end}end}end local as=function()for as,at in
af do ah,ag=at,0 table.clear(at.Used)for au,av in at.Work do local aw,ax=pcall(
av)if not aw then warn('[Onyx] drawing:',ax)end end for au,av in at.Pools do for
aw=(at.Used[au]or 0)+1,#av do aj(av[aw],'Visible',false)end end end ah=nil end
local at=false local au=ab.RenderStepped:Connect(function()task.defer(function()
if not at then as()end end)end)ac.OnCleanup(function()at=true au:Disconnect()for
av,aw in af do for ax,ay in aw.Pools do for az,aA in ay do pcall(function()aA.
Object:Remove()end)end table.clear(ay)end end end)return ad end function a.A()
local aa=game:GetService'Players'local ab=game:GetService'RunService'local ac=
game:GetService'GuiService'local ad=a.load'd'local ae=a.load'b'local af=a.load
'y'local ag=a.load'e'local ah=a.load'g'local ai=a.load'h'local aj=ad.Flags local
ak=aa.LocalPlayer local al=Color3.new(0,0,0)local am=math.rad(80)local an=9
local aq=a.load'z'local ar=3 return function(as)local at=ai.Libraries.Cameras
local au,av local aw=function()local aw=at:GetCamera'Character'if not aw or at:
GetCurrent()~=aw then return nil,nil end local ax=aw.Step if ax~=av then av,au=
ax,nil for ay,az in ae.GetUpvalues(ax)do if type(az)=='table'and type(rawget(az,
'Pitch'))=='number'and type(rawget(az,'Yaw'))=='number'then au=az break end end
if not au then warn'[Onyx] camera aim: could not find the camera angles'end end
return aw,au end local ax=function()local ax=ai.Classes.Players.get()return ax
and ax.Character end local ay=function(ay)local az=ay:FindFirstChildOfClass
'Humanoid'return ay.Parent~=nil and(not az or az.Health>0)end local az={}local
aA=0.04 local aB local aC=function(aC)local aD=aC or false local aE=az[aD]local
aF=os.clock()if aE and aF-aE.At<aA then return aE.Target,aE.Part end local aG,aH
=aB(aC)if not aE then aE={}az[aD]=aE end aE.At,aE.Target,aE.Part=aF,aG,aH return
aG,aH end function aB(aD)local aE=aj['Combat/Selection/Checks'].Value local aF=
aj['Combat/Selection/Target'].Value local aG=ai.HitParts[aj['Combat/Silent/Part'
].Value]or ai.HitParts.Head local aH=workspace:FindFirstChild'Zombies'return ag.
GetClosest{Radius=aj['Combat/Selection/Distance'].Value,Filters=ag.BuildFilters(
ai.Checks,aE),FOV=aD or aj['Combat/Aim/FOV'].Value,Extra=if aE['Include Zombies'
]and aH then aH:GetChildren()else nil,Mode=if aF=='Near Crosshair'then'Mouse'
elseif aF=='Nearest'then'Player'else'Both',Score=ai.PriorityScore(aF),Parts=aG.
Parts,ClosestPart=aG.ClosestPart}end local aD=function(aD,aE)if not aD or not aE
or aE.Parent~=aD or not ay(aD)then return false end local aF=aa:
GetPlayerFromCharacter(aD)if aF and aF.Character~=aD then return false end local
aG=ak.Character and ak.Character:FindFirstChild'HumanoidRootPart'if not aG or(aE
.Position-aG.Position).Magnitude>aj['Combat/Selection/Distance'].Value then
return false end local aH,aI=workspace.CurrentCamera:WorldToViewportPoint(aE.
Position)if not aI then return false end for aJ,aK in ag.BuildFilters(ai.Checks,
aj['Combat/Selection/Checks'].Value)do if not aK(aF,aD,aE)then return false end
end return true end local aE=function(aE,aF,aG,aH)local aI=aH.Position local aJ=
aE and aE.EquippedItem if not aJ or aJ.Type~='Firearm'or not aJ.FireConfig then
return aI end local aK=aj['Combat/Silent/Prediction'].Value local aL=aj[
'Combat/Silent/Drop'].Value if not aK and not aL then return aI end local aM if
aF and aF.FirstPerson then aM=aF.Instance.CFrame.Position else local aN=aE.
Animator and aE.Animator.BodyParts and aE.Animator.BodyParts.Head if not aN then
return aI end aM=aN.CFrame*Vector3.new(0,0,0.45)end local aN=ai.Configs.Globals
local aO=ai.MuzzleSpeed(aJ)local aP=ai.InstantHitActive and ai.InstantHitActive(
)local aQ=if aK and not aP then ai.GetLead(aG,aE.Instance)else nil local aR=if
aL then Vector3.new(0,aN.ProjectileGravity,0)else Vector3.zero local aS,aT,aV=ah
.Solve(aM,aI,aQ,aO,aR)return aV or aI end local aF,aG ab:BindToRenderStep(
'Onyx Aim',an,function(aH)if not aj['Combat/Aim/Enabled'].Value then aF,aG=nil,
nil return end local aI=ax()local aJ,aK=aw()if not aI or not aJ or not aK or not
aJ.Enabled or ai.SpectateTarget or ac.MenuIsOpen then aF,aG=nil,nil return end
if not(aj['Combat/Aim/Sticky'].Value and aD(aF,aG))then aF,aG=aC()end if not aF
then return end local aL=aJ.Instance.CFrame local aM=aE(aI,aJ,aF,aG)-aL.Position
if aM.Magnitude<0.5 then return end aM=aM.Unit local aN=aL.LookVector local aO=(
math.atan2(-aM.X,-aM.Z)-math.atan2(-aN.X,-aN.Z)+math.pi)%(math.pi*2)-math.pi
local aP=math.asin(math.clamp(aM.Y,-1,1))-math.asin(math.clamp(aN.Y,-1,1))local
aQ=math.clamp((1-aj['Combat/Aim/Smoothness'].Value/100)^2,0.005,1)local aR=1-(1-
aQ)^(math.max(aH,0)*60)aK.Yaw+=aO*aR aK.Pitch=math.clamp(aK.Pitch+aP*aR,-am,am)
end)ad.OnCleanup(function()pcall(ab.UnbindFromRenderStep,ab,'Onyx Aim')end)local
aH,aI local aJ,aK=false local aL=0 local aM=function(aM)if aJ then aJ=false if
aM and aM.Actions then task.spawn(pcall,aM.Actions.UseItem,aM,'End')end end end
local aN=function(aN)local aO=workspace.CurrentCamera.CFrame local aP=aj[
'Combat/Selection/Distance'].Value local aQ=aj['Combat/Selection/Checks'].Value
local aR=workspace:FindFirstChild'Characters'local aT=aQ['Include Zombies']and
workspace:FindFirstChild'Zombies'or nil local aV=RaycastParams.new()local aW={}
if aj['Combat/Trigger/Visible'].Value then aV.FilterType=Enum.RaycastFilterType.
Exclude table.insert(aW,aN.Instance)table.insert(aW,workspace:FindFirstChild
'Effects')table.insert(aW,ag.Vehicle)else aV.FilterType=Enum.RaycastFilterType.
Include table.insert(aW,aR)table.insert(aW,aT)end aV.FilterDescendantsInstances=
aW local aX=workspace:Raycast(aO.Position,aO.LookVector*aP,aV)if not aX then
return nil end local aY=aX.Instance while aY and aY.Parent~=aR and(not aT or aY.
Parent~=aT)do aY=aY.Parent end if not aY or aY==aN.Instance or not aY:IsA'Model'
or not ay(aY)then return nil end local aZ=aa:GetPlayerFromCharacter(aY)if aY.
Parent==aR and(not aZ or aZ==ak)then return nil end if ag.IsSpared(aZ,aY)then
return nil end local a_=aX.Instance for a0,a1 in ai.Checks do if aQ[a0]and a0~=
'Visible Only'and not a1(aZ,aY,a_)then return nil end end return aY end local aO
=function()local aO=ax()local aP=aO and aO.EquippedItem local aQ,aR=aj[
'Combat/Trigger/Enabled'].Value,aj['Combat/Auto/Enabled'].Value if not(aQ or aR)
or not aO or not aO.Actions or not aP or aP.Type~='Firearm'or aP.Reloading or ai
.SpectateTarget or ac.MenuIsOpen then aH,aI=nil,nil aM(aO)return end if aK~=aP
then aM(aO)aK=aP end local aT=os.clock()local aV=false if aQ and aN(aO)then aH=
aH or aT aV=aT-aH>=aj['Combat/Trigger/Delay'].Value/1000 else aH=nil end if aR
and(not aj['Combat/Auto/NeedsAim'].Value or aj['Combat/Silent/Enabled'].Value or
aj['Combat/Aim/Enabled'].Value)and aC(aj['Combat/Auto/FOV'].Value)then aI=aI or
aT aV=aV or aT-aI>=aj['Combat/Auto/Delay'].Value/1000 else aI=nil end if not aV
then if not aH and not aI then aM(aO)end return end if aJ then if aP.FireMode~=
'Automatic'then aM(aO)elseif not aO.UsingItem or not aO.UseItemInput then aM(aO)
aL=os.clock()+0.15 end return end if aO.UseItemInput or os.clock()<aL or
workspace:GetServerTimeNow()<(aP.NextShotValid or 0)then return end aJ=true task
.spawn(pcall,aO.Actions.UseItem,aO,'Begin')end ad.OnCleanup(function()aM(ax())
end)local aP,aQ={},0 local aR=function(aR,aT,aV,aW,aX,aY,aZ,a_,a0,a1)aQ+=1 local
a2=aP[aQ]if not a2 then a2={}aP[aQ]=a2 end a2[1],a2[2],a2[3],a2[4],a2[5]=aR,aT,
aV,aW,aX a2[6],a2[7],a2[8],a2[9],a2[10]=aY,aZ,a_,a0,a1 end local aT={Line=5,
Circle=6,FilledCircle=5,OutlinedText=9}if aq then local aV=aq.GetPaint(ar):
Connect(function()for aV=1,aQ do local aW=aP[aV]local aX=aW[1]aq[aX](table.
unpack(aW,2,aT[aX]+1))end end)ad.OnCleanup(function()aQ=0 pcall(function()aV:
Disconnect()end)end)else warn
[[[Onyx] aim: this executor cannot draw, the target indicators will not show]]
end local aV=function(aV,aW,aX,aY)local aZ={}local a_=ai.HitboxRealSizes if a_
and next(a_)then for a0,a1 in ai.HitParts.Closest.Parts do local a2=aW:
FindFirstChild(a1)if a2 then table.insert(aZ,{a2.CFrame,(a_[a2]or a2.Size)/2})
end end else local a0,a1=aW:GetBoundingBox()table.insert(aZ,{a0,a1/2})end local
a0,a1,a2,a3=math.huge,math.huge,-math.huge,-math.huge for a4,a5 in aZ do for a6=
-1,1,2 do for a7=-1,1,2 do for a8=-1,1,2 do local a9=aV:WorldToViewportPoint(a5[
1]*(a5[2]*Vector3.new(a6,a7,a8)))if a9.Z<=0 then return end a0,a1=math.min(a0,a9
.X),math.min(a1,a9.Y)a2,a3=math.max(a2,a9.X),math.max(a3,a9.Y)end end end end
local a4=1.5+math.sin(os.clock()*5)local a5,a6=a0-a4,a1-a4 local a7,a8=a2+a4,a3+
a4 local a9=math.clamp(math.min(a7-a5,a8-a6)*0.28,4,40)for b=1,3 do local ba,bb,
bc=aX,0.3,5 if b==2 then ba,bb,bc=al,0.8,4 elseif b==3 then ba,bb,bc=aX,1,2 end
for bd=1,4 do local be,bf=a5,a9 local bg,bh=a6,a9 if bd%2==0 then be,bf=a7,-a9
end if bd>2 then bg,bh=a8,-a9 end local bi=Vector2.new(be,bg)aR('Line',bi,
Vector2.new(be+bf,bg),ba,aY*bb,bc)aR('Line',bi,Vector2.new(be,bg+bh),ba,aY*bb,bc
)end end end af.Connection(ab.RenderStepped:Connect(function()aO()end))ab:
BindToRenderStep('Onyx Aim Draw',Enum.RenderPriority.Last.Value,function()aQ=0
local aW=aj['Combat/Aim/Highlight']local aX=aj['Combat/Aim/PredictionPoint']if
not aW.Value and not aX.Value then return end local aY=ax()local aZ=aw()local a_
=workspace.CurrentCamera if not aY or not a_ or ai.SpectateTarget then return
end local a0,a1=aF,aG if not a0 or not a1 or a1.Parent~=a0 then a0,a1=aC()end if
not a0 or not a1 then return end if aW.Value then aV(a_,a0,aW.Color.Value,1-aW.
Color.Alpha)end if aX.Value then local a2=a_:WorldToViewportPoint(aE(aY,aZ,a0,a1
))if a2.Z>0 then local a3=Vector2.new(a2.X,a2.Y)local a4=1-aX.Color.Alpha aR(
'FilledCircle',a3,9+math.sin(os.clock()*5)*2,aX.Color.Value,a4*0.2,4)aR(
'FilledCircle',a3,6,al,a4*0.8,4)aR('FilledCircle',a3,4,aX.Color.Value,a4,4)end
end end)ad.OnCleanup(function()pcall(ab.UnbindFromRenderStep,ab,'Onyx Aim Draw')
end)do local aW,aX pcall(function()aW,aX=ai.Classes.Animators,ai.Configs.
ItemData end)local aY={'Sight','Barrel','Underbarrel'}local aZ={'Hat',
'Accessory','Vest','Backpack','Belt','Top','Bottom'}local a_=1.5 local a0,a1=0
local a2=function(a2)local a3=aX and aX[a2]return if type(a3)=='table'and a3.
DisplayName then a3.DisplayName else a2 end local a3=function()if aj[
'Combat/Rage/Enabled'].Value and ai.Rage then return(ai.Rage.Select())end if aF
and aF.Parent then return aF end return(ai.GetTarget())end local a4=function(a4,
a5)local a6,a7=pcall(function()return aW.find(a4)end)local a8=a6 and a7 and a7.
States and a7.States.EquippedItem local a9=type(a8)=='table'and a8.ItemName or
nil if not a9 or a9==''then local b=a4:FindFirstChild'Equipped'local ba=b and b:
FindFirstChildWhichIsA'Model'a9=ba and ba.Name end table.insert(a5,{'Holding',if
a9 then a2(a9)else'Nothing'})local b=a9 and type(a8)=='table'and a8.Attachments
if type(b)=='table'then for ba,bb in aY do local bc=b[bb]if type(bc)=='string'
and bc~=''then table.insert(a5,{bb,a2(bc)})end end end end local a5=function(a5,
a6)local a7=a5:FindFirstChild'Equipment'if not a7 then return end local a8={}for
a9,b in a7:GetChildren()do local ba=b:GetAttribute'EquipSlot'if type(ba)==
'string'then table.insert(a8,{ba,a2(b:GetAttribute'ItemName'or b.Name),table.
find(aZ,ba)or#aZ+1})end end table.sort(a8,function(a9,b)if a9[3]~=b[3]then
return a9[3]<b[3]end return a9[1]<b[1]end)for a9,b in a8 do table.insert(a6,{b[1
],b[2]})end end local a6=function(a6)local a7=a6:FindFirstChild
'HumanoidRootPart'local a8=ak.Character and ak.Character:FindFirstChild
'HumanoidRootPart'local a9=if a7 and a8 then`{math.round((a7.Position-a8.
Position).Magnitude)} st`else'?'local b=aa:GetPlayerFromCharacter(a6)if not b
then return{Name=a6.Name,Sub='Zombie',Rows={{'Distance',a9}}}end local ba={{
'Distance',a9}}local bb=ai.EstimateHealth and ai.EstimateHealth(b)if bb and bb<1
then table.insert(ba,{'Health',`about {math.round(bb*100)}%`})end a4(a6,ba)a5(a6
,ba)local bc=ag.IsPreferred(b)return{UserId=b.UserId,Name=b.DisplayName,Sub='@'
..b.Name,Tag=if bc then'Target'else nil,TagColor=if bc then Color3.fromRGB(230,
88,88)else nil,Rows=ba}end af.NewThread(function()while true do task.wait(0.15)
if not aj['Combat/Card/Enabled'].Value or not ad.TargetCard then a1=nil continue
end local a7,a8=pcall(function()local a7=os.clock()local a8=a3()if a8 then a1,a0
=a8,a7 elseif a1 and(a7-a0>a_ or not a1.Parent)then a1=nil end ad.TargetCard:
Set(if a1 then a6(a1)else nil)end)if not a7 then warn('[Onyx] target card: '..
tostring(a8))task.wait(5)end end end)end end end function a.B()local aa=game:
GetService'RunService'local ab=game:GetService'UserInputService'local ac=a.load
'd'local ad=a.load'b'local ae=a.load'y'local af=a.load'h'local ag=a.load'e'local
ah=ac.Flags return function(ai)local aj=function(aj,ak,al,am)if ak[al]~=am then
ak[al]=am aj[al]=am end end do local ak=0 local al=function()local al=os.clock()
if al-ak<ah['Combat/Ping/Interval'].Value then return end local am=af.Classes.
Players.get()local an=am and am.Character if not an or an.Destroyed then return
end local aq,ar=af.GetTarget()local as=workspace:FindFirstChild'Zombies'if not
ar or not ar.Parent or(as and ar:IsDescendantOf(as))then return end local at=ar:
FindFirstAncestorOfClass'Model'local au=at and at:FindFirstChild
'HumanoidRootPart'if not au or(au.Position-an.RootPart.Position).Magnitude>ah[
'Combat/Ping/Distance'].Value then return end if not ag.IsVisible(aq,at,ar)then
return end local av=an.LastPingIndex or an.DefaultPingIndex if not av then
return end ak=al local aw=af.Libraries.Network pcall(aw.Send,aw,'Set World Ping'
,av,au.Position)end ae.NewThread(function()while true do task.wait(0.2)if ah[
'Combat/Ping/Enabled'].Value then local am,an=pcall(al)if not am then warn(
'[Onyx] auto ping: '..tostring(an))task.wait(5)end end end end)end if ad.Drawing
then local ak=ae.Drawing('Line',{Visible=false,Thickness=1,Color=ah[
'Combat/Silent/Line/Visible'].Color.Value,Transparency=1-ah[
'Combat/Silent/Line/Visible'].Color.Alpha})local al={Visible=false}ae.
Connection(aa.RenderStepped:Connect(function()local am=ah[
'Combat/Silent/Line/Visible']local an,aq if am.Value and ah[
'Combat/Silent/Enabled'].Value then an,aq=af.GetTarget()end if not aq then aj(ak
,al,'Visible',false)return end local ar=workspace.CurrentCamera local as=ar.
ViewportSize local at=ah['Combat/Silent/Line/Origin'].Value local au=if at==
'Mouse'then ab:GetMouseLocation()elseif at=='Center'then as/2 else Vector2.new(
as.X/2,as.Y)local av,aw=ar:WorldToViewportPoint(aq.Position)aj(ak,al,'From',au)
aj(ak,al,'To',Vector2.new(av.X,av.Y))aj(ak,al,'Color',am.Color.Value)aj(ak,al,
'Transparency',1-am.Color.Alpha)aj(ak,al,'Visible',aw)end))end if ad.Drawing
then local ak=(ae.Drawing('Circle',{Visible=ah['Combat/Silent/FOV/Visible'].
Value and ah['Combat/Silent/FOV/Enabled'].Value,Radius=ah[
'Combat/Silent/FOV/Radius'].Value,Thickness=1,NumSides=64,Color=ah[
'Combat/Silent/FOV/Visible'].Color.Value,Transparency=1-ah[
'Combat/Silent/FOV/Visible'].Color.Alpha,Filled=false}))local al={}ae.
Connection(aa.RenderStepped:Connect(function()local am=ah[
'Combat/Silent/FOV/Visible'].Value and ah['Combat/Silent/FOV/Enabled'].Value aj(
ak,al,'Visible',am)if not am then return end aj(ak,al,'Position',ab:
GetMouseLocation())aj(ak,al,'Radius',ah['Combat/Silent/FOV/Radius'].Value)aj(ak,
al,'Color',ah['Combat/Silent/FOV/Visible'].Color.Value)aj(ak,al,'Transparency',1
-ah['Combat/Silent/FOV/Visible'].Color.Alpha)end))end end end function a.C()
local aa=game:GetService'RunService'local ab=game:GetService'UserInputService'
local ac=a.load'd'local ad=a.load'h'local ae=a.load'e'local af=a.load'f'local ag
=a.load'g'local ah=ac.Flags return function()if typeof(mousemoverel)~='function'
then ac.Notify([[Aimbot needs mousemoverel, which your executor does not have.]]
,'info')return end local ai='Onyx Aim'local aj local ak=true local al=Vector2.
zero local am=false local an if typeof(Drawing)=='table'then an=Drawing.new
'Circle'an.Thickness=1 an.NumSides=64 an.Filled=false an.Color=Color3.fromRGB(
255,255,255)an.Visible=false end local aq=function()local aq={ae.Allowed}if ah[
'Aim/Squad'].Value then table.insert(aq,ad.Checks['Team Check'])end if ah[
'Aim/Visible'].Value then table.insert(aq,ad.Checks['Visible Only'])end local ar
={Radius=ah['Aim/Distance'].Value,FOV=ah['Aim/FOV'].Value,Filters=aq,Mode=
'Mouse',Parts=if ah['Aim/Head'].Value then{'Head'}else{'UpperTorso','Torso'}}if
aj then local as=table.clone(ar)as.Filters=table.clone(aq)table.insert(as.
Filters,1,function(at,au)return au==aj end)local at,au=ae.GetClosest(as)if at
then return at,au end end return ae.GetClosest(ar)end local ar=function(ar,as)
local at=ar:FindFirstChild'HumanoidRootPart'if not at or ad.Missing or not ah[
'Aim/Prediction'].Value then return as.Position end af.Record(ar,at.Position)
local au=ad.Classes.Players.get()local av=ad.ActiveGun(au and au.Character)if
not av or not av.FireConfig then return as.Position end local aw=af.GetVelocity(
ar)local ax=Vector3.new(aw.X,0,aw.Z)local ay,az,aA=ag.Solve(workspace.
CurrentCamera.CFrame.Position,as.Position,function(ay)return ax*ay end,ad.
MuzzleSpeed(av),Vector3.new(0,ad.Configs.Globals.ProjectileGravity,0))return aA
or as.Position end local as=function(as)local at=workspace.CurrentCamera local
au=ab:GetMouseLocation()local av=ah['Aim/Enabled'].Value if an then an.Visible=
av and ah['Aim/ShowFOV'].Value an.Position=au an.Radius=ah['Aim/FOV'].Value end
if not av or not at or not ak or ab:GetFocusedTextBox()or not ab:
IsMouseButtonPressed(Enum.UserInputType.MouseButton2)then aj,al=nil,Vector2.zero
return end local aw,ax=aq()aj=aw if not aw or not ax then al=Vector2.zero return
end local az,aA=at:WorldToViewportPoint(ar(aw,ax))if not aA then return end
local aB=1-math.exp(-ah['Aim/Speed'].Value*as)local aC=(Vector2.new(az.X,az.Y)-
au)*aB+al if aC.X~=aC.X or aC.Y~=aC.Y then return end local aD,aE=math.round(aC.
X),math.round(aC.Y)al=aC-Vector2.new(aD,aE)if aD~=0 or aE~=0 then mousemoverel(
aD,aE)end end aa:BindToRenderStep(ai,Enum.RenderPriority.Camera.Value+1,function
(at)local au,av=pcall(as,at)if not au and not am then am=true warn(`[Onyx] aimbot: {
av}`)end end)local at=ab.WindowFocused:Connect(function()ak=true end)local au=ab
.WindowFocusReleased:Connect(function()ak=false end)ac.OnCleanup(function()aa:
UnbindFromRenderStep(ai)at:Disconnect()au:Disconnect()if an then an:Remove()end
end)end end function a.D()local aa=game:GetService'RunService'local ab=a.load'd'
local ac=a.load'y'local ad=a.load'e'local ae=a.load'g'local af=a.load'f'local ag
=a.load'h'local ah=ab.Flags local ai='Onyx Throw Aim'local aj=function()local aj
=ag.Classes.Players.get()return aj and aj.Character end local ak=function()local
ak=ah['Combat/Selection/Checks'].Value local al=ah['Combat/Selection/Target'].
Value local am=workspace:FindFirstChild'Zombies'return ad.GetClosest{Radius=ah[
'Combat/Grenades/Range'].Value,Filters=ad.BuildFilters(ag.Checks,ak),FOV=ah[
'Combat/Silent/FOV/Enabled'].Value and ah['Combat/Silent/FOV/Radius'].Value or
nil,Extra=if ak['Include Zombies']and am then am:GetChildren()else nil,Mode=if
al=='Near Crosshair'then'Mouse'elseif al=='Nearest'then'Player'else'Both',Score=
ag.PriorityScore(al),Parts={'HumanoidRootPart'}}end local al=function(al)local
am=RaycastParams.new()am.FilterType=Enum.RaycastFilterType.Exclude am.
FilterDescendantsInstances={workspace:FindFirstChild'Characters',workspace:
FindFirstChild'Zombies',workspace:FindFirstChild'Effects',workspace:
FindFirstChild'Corpses'}local an=workspace:Raycast(al.Position,Vector3.new(0,-15
,0),am)local aq=ag.Libraries.Throwables.Radius or 0.3 return if an then an.
Position+Vector3.new(0,aq,0)else al.Position-Vector3.new(0,3,0)end local am=
function(am,an)local aq=ag.Libraries.Throwables local ar=am.RootPart local as,at
=ak()if not ar or not as or not at or type(an.Speed)~='number'then return nil
end local au=am.Instance and am.Instance:FindFirstChild'Head'local av=aq:
GetThrowOrigin(if au then au.Position else ar.Position+Vector3.new(0,1.5,0),ar.
CFrame)local aw=af.GetVelocity(as)local ax=Vector3.new(aw.X,0,aw.Z)local az=
function(az)return ax*az end local aA=al(at)local aB=Vector3.new(0,-workspace.
Gravity/2,0)local aC,aD=ae.Solve(av,aA,az,an.Speed,aB,6)if not aC then return
nil end local aE=aC local aF=math.rad(an.UpwardAngle or 0)local aG=aC:Cross(
Vector3.yAxis)if aF~=0 and aG.Magnitude>0.01 then aE=CFrame.fromAxisAngle(aG.
Unit,-aF):VectorToWorldSpace(aC)end local aH,aI=aq:PredictImpact(av,aq:
GetLaunchVelocity(aE,an),aq:BuildParams(),6,3.333333333333333E-2)local aJ=aA+az(
aD or 0)if not aI or(aI-aJ).Magnitude>ah['Combat/Grenades/Tolerance'].Value then
return nil end return aE end return function(an)local aq local ar=0 local as aa:
BindToRenderStep(ai,Enum.RenderPriority.First.Value,function()if as then local
at=workspace.CurrentCamera if at then at.CFrame=as end as=nil end end)ab.
OnCleanup(function()pcall(aa.UnbindFromRenderStep,aa,ai)if as and workspace.
CurrentCamera then workspace.CurrentCamera.CFrame=as as=nil end end)ac.
Connection(aa.Stepped:Connect(function()if as or not ah[
'Combat/Grenades/ThrowAim'].Value then return end if ag.RealView or ag.
SpectateTarget or ag.FreeCamActive then return end local at=aj()local au=at and
at.EquippedItem if au and au.Type=='Explosive'and au.ThrowConfig then aq=au end
if not at or not aq or aq.Destroyed then aq=nil return end if aq.Holding then ar
=os.clock()elseif os.clock()-ar>ah['Combat/Grenades/HoldTail'].Value then return
end local av,aw=pcall(am,at,aq.ThrowConfig)local ax=workspace.CurrentCamera if
av and aw and ax then as=ax.CFrame ax.CFrame=CFrame.lookAt(as.Position,as.
Position+aw)end end))end end function a.E()game:GetService'Players'local aa=game
:GetService'RunService'local ab=game:GetService'UserInputService'local ac=game:
GetService'GuiService'local ad=a.load'd'local ae=a.load'b'local af=a.load'y'
local ag=a.load'h'local ah=ad.Flags local ai={'Semiautomatic','Burst',
'Automatic'}local aj=1.5 local ak=0.15 local al=function()local al=ag.Classes.
Players.get()local am=al and al.Character local an=am and am.EquippedItem if an
and an.Type=='Firearm'then return am,an end return am,nil end return function(am
)local an=setmetatable({},{__mode='k'})local aq=function(aq,ar)aq.FireModes=ar.
Modes local as=ar.Modes if as and as[1]and not table.find(as,aq.FireMode)then aq
.FireMode=as[1]pcall(function()ag.Libraries.Network:Send('Change Firemode',aq.Id
,aq.FireMode)end)end end af.Connection(aa.Heartbeat:Connect(function()if not ah[
'Combat/Guns/AllFireModes'].Value and next(an)==nil then return end local ar,as=
al()if not as then return end if ah['Combat/Guns/AllFireModes'].Value then if
not an[as]then an[as]={Modes=as.FireModes}as.FireModes=table.clone(ai)end elseif
an[as]then aq(as,an[as])an[as]=nil end end))local ar=function(ar)local as=ar.
Attachments and ar.Attachments.Ammo if as then return(as.WorkingAmount or 0)<=0
end if ar.FireConfig and ar.FireConfig.InternalMag then return(ar.WorkingAmount
or 0)<=0 end return false end local as=0 local at,au=0 local av local aw local
ax local az,aA=false af.Connection(aa.Heartbeat:Connect(function()local aB,aC=
al()local aD=aC~=nil and not ar(aC)local aE=aC~=nil and aC==aA and az and not aD
aA,az=aC,aD if aE and ah['Combat/Guns/AutoSwitch'].Value and not aC.Reloading
and ax then local aF=ax(aB,aC)if aF then as=os.clock()+ak task.spawn(pcall,aB.
Equip,aB,aF)return end end if os.clock()<as or not(ah['Combat/Guns/AutoReload'].
Value or(ah['Combat/Rage/Enabled'].Value and ah['Combat/Rage/Reload'].Value))
then return end if not(aC and not aC.Reloading and aC.OnReload and ar(aC))then
aw=nil if aC and not ar(aC)then at,av=0,nil end return end local aF=os.clock()
local aG=aC.Attachments and aC.Attachments.Ammo if av and av.Item==aC and av.
Magazine==aG and aF-av.At<2 then return end if aC.FireConfig and aC.FireConfig.
InternalMag and(aC.Amount or 0)>(aC.WorkingAmount or 0)then aw=aw or aF if aF-aw
<1 then return end end aw=nil if aC~=au then at,au=0,aC end local aH,aI=pcall(aC
.OnReload,aC,aB)if aH and aI then at,av=0,{Item=aC,Magazine=aG,At=aF}as=aF+ak
else at+=1 as=aF+math.min(aj*2^(at-1),30)end end))local aB={'WobblePos',
'WobbleRot','RotationVelocity','MoveVelocity','StanceBounce'}local aC local aD=
function()return Vector3.zero end local aE={}local aF=function()for aF,aG in aE
do rawset(aF,'GetPosition',aG)end table.clear(aE)aC=nil end local aG=function(aG
)for aH,aI in aB do local aJ=aG.Springs[aI]if aJ then aE[aJ]=rawget(aJ,
'GetPosition')rawset(aJ,'GetPosition',aD)end end end af.Connection(aa.Heartbeat:
Connect(function()if not ah['Combat/Guns/NoSway'].Value then aF()return end
local aH=ag.Classes.Players.get()local aI=aH and aH.Character and aH.Character.
Animator if aI~=aC then aF()if aI and aI.Springs then aG(aI)aC=aI end end end))
ad.OnCleanup(aF)local aH=ag.Configs.Keybinds local aI=false local aJ=0 local aK=
function()local aK=aH.Character and aH.Character.UseItem local aL=aK and aK.Key
if not aL or ab:GetFocusedTextBox()~=nil or ac.MenuIsOpen then return false end
if aL.EnumType==Enum.KeyCode then return ab:IsKeyDown(aL)elseif aL.EnumType==
Enum.UserInputType then return ab:IsMouseButtonPressed(aL)end return false end
af.Connection(aa.RenderStepped:Connect(function()if not ah[
'Combat/Guns/KeepFiring'].Value then aI=false return end local aL,aM=al()if not
aM or aM.FireMode~='Automatic'or not aK()then aI=false return end if aL.
UsingItem then aI=true return end if not aI or aM.Reloading or ar(aM)or os.
clock()-aJ<0.1 then return end local aN=aL.Actions if aN and aN.UseItem then aJ=
os.clock()local aO=aM.LastShot pcall(aN.UseItem,aL,'Begin')if aM.LastShot==aO
then aI=false end end end))local aL={Semiautomatic='SemiFireRate',Automatic=
'AutoFireRate',Burst='BurstFireRate'}local aM=1.5 local aN local aO=false local
aP=-math.huge local aQ=0.5 local aR local aT=-math.huge local aV={}local aW={}
local aX=0 local aY=function(aY)if aY.FireConfig.InternalMag and(aY.
WorkingAmount or 0)>=1 then return aY,aY.WorkingAmount end local aZ=aY.
Attachments and aY.Attachments.Ammo if aZ and(aZ.WorkingAmount or 0)>=1 then
return aZ,aZ.WorkingAmount end return nil,0 end local aZ={}local a_,a0 local a1
local a2=function(a2,a3)if ah['Combat/Guns/AllFireModes'].Value then return true
end local a4=an and an[a2]local a5=if a4 then a4.Modes else a2.FireModes return
a5==nil or table.find(a5,a3)~=nil end local a3=function(a3)local a4=aZ[a3.Id]
return if a4 and a2(a3,a4)then a4 else a3.FireMode end af.Connection(aa.
Heartbeat:Connect(function()local a4=ag.Classes.Players.get()local a5=a4 and a4.
Character local a6=a5 and a5.EquippedItem if not(a6 and a6.Type=='Firearm')then
a_=nil return end if a6~=a_ then a_,a0=a6,a6.Id local a7=aZ[a6.Id]if a7 and a6.
FireMode~=a7 and a2(a6,a7)then a6.FireMode=a7 ag.Libraries.Network:Send(
'Change Firemode',a6.Id,a7)end end if aZ[a6.Id]==nil or a6.FireMode~=a6.
DefaultFireMode then aZ[a6.Id]=a6.FireMode end end))af.Connection(ab.InputBegan:
Connect(function(a4,a5)local a6=aH.Character and aH.Character.FireMode local a7=
a6 and a6.Key if a5 or not a7 or(a4.UserInputType~=a7 and a4.KeyCode~=a7)then
return end task.defer(function()if a_ then aZ[a_.Id]=a_.FireMode end end)end))
local a4=function(a4)return a4~=nil and a4.Type=='Firearm'and a4.CanEquipInHands
~=false and a4.FireConfig~=nil end local a5=function(a5)return a4(a5)and aY(a5)
~=nil end local a6=function(a6)local a7={}local a8=a6.Inventory if not a8 then
return a7 end local a9=a8.Equipment or{}for b,ba in{'Primary','Secondary'}do if
a4(a9[ba])then table.insert(a7,a9[ba])end end for b,ba in{a9,a8.Utilities or{}}
do for bb,bc in ba do if a4(bc)and not table.find(a7,bc)then table.insert(a7,bc)
end end end return a7 end local a7=function(a7)local a8=a6(a7)for a9,b in{a1 or
false,a0 or false}do for ba,bb in a8 do if bb.Id==b and aY(bb)then return bb end
end end for a9,b in a8 do if aY(b)then return b end end return nil end ax=
function(a8,a9)local b=a8.Inventory and a8.Inventory.Equipment or{}for ba,bb in{
'Primary','Secondary'}do local bc=b[bb]if bc and bc~=a9 and a5(bc)then return bc
end end return nil end local a8=function(a8)if not ah[
'Combat/Guns/FromInventory'].Value or ac.MenuIsOpen or(not a8 and(ad.Window.
Visible or ab:GetFocusedTextBox()))then return nil end local a9=ag.Classes.
Players.get()local b=a9 and a9.Character if not b or b.Destroyed or not(b.
Animator and b.Animator.BodyParts)then return nil end local ba=b.EquippedItem if
ba and ba.Type~='Melee'then return nil end if b.MoveState=='Swimming'or b.
MoveState=='SprintSwimming'then return nil end local bb=ag.Libraries.Interface
if bb:IsVisible'MainMenu'or bb:IsVisible'Map'then return nil end return b end
local a9=function(a9)local b=a8(a9)if not b then return nil end local ba=a7(b)
return if ba then b else nil,ba end local b=function()local b=aN if not b then
return end aN=nil local ba=b.Character if ba.Destroyed then return end local bb=
ba.EquippedItem if bb==nil then ag.Libraries.Network:Send(
'Character Unequip Item',b.Gun.Id)elseif bb==b.Held then ag.Libraries.Network:
Send('Character Equip Item',bb.Id)end end local ba=function(ba,bb)if not aN or
aN.Gun~=bb or aN.Character~=ba or aN.Held~=ba.EquippedItem then ag.Libraries.
Network:Send('Character Equip Item',bb.Id)end aN={Character=ba,Gun=bb,Held=ba.
EquippedItem,Until=os.clock()+aM}end local bb=function()return ah[
'Combat/Guns/AutoReload'].Value or(ah['Combat/Rage/Enabled'].Value and ah[
'Combat/Rage/Reload'].Value)end local bc=function(bc)if _P and _P.cfg=='Debug'
then print(`[Onyx] inventory reload: {bc}`)end end local bd=function(bd,be)local
bf for bg,bh in bd.Inventory.Containers do if not bh.IsCarried then continue end
for bi,bj in bh.Occupants do local bk=bj.Caliber==be.Caliber and(bj.Amount or 0)
>0 if be.FireConfig.InternalMag then bk=bk and bj.Type=='Ammo'and bj.SubType~=
'Magazine'else bk=bk and bj.SubType=='Magazine'and table.find(be.MagazineTypes
or{},bj.Name)~=nil end if bk and(not bf or bj.Amount>bf.Amount or(bj.Amount==bf.
Amount and bj.GridPosition[2]+bj.GridPosition[1]/10<bf.GridPosition[2]+bf.
GridPosition[1]/10))then bf=bj end end end return bf end local be=function(be)
local bf=aR if not bf then return end aR=nil aT=os.clock()pcall(bf.Callback,
'Stopped','Manual')bc(`{bf.Gun.Name} {if be then'done'else'cancelled'}`)if be
then aX=os.clock()+math.min(2^((aW[bf.Gun]or 1)-1),30)else aW[bf.Gun]=nil aX=os.
clock()+0.2 end if aN then aN.Until=os.clock()+aM end end local bf=function(bf,
bg)local bh=bg.FireConfig if aR or bg.Reloading or not bg.OnReload or bf.Sitting
then return nil end if bh.InternalMag and((bh.InternalMagSize-(bg.Amount or 0)<=
0)or((bg.Amount or 0)>(bg.WorkingAmount or 0)and os.clock()-aP<1))then return
nil end if not bd(bf,bg)then bc(`{bg.Name} has nothing to load`)return false end
ba(bf,bg)local bi,bj ag.CaptureReload=function(bk,bl)bi,bj=bk,bl end local bk=bf
.EquippedItem bf.EquippedItem=setmetatable({},{__index=bg})local bl,bm=pcall(bg.
OnReload,bg,bf)bf.EquippedItem=bk ag.CaptureReload=nil if not bl then warn(
'[Onyx] inventory reload: '..tostring(bm))return false end if not bm or not bj
then bc(`{bg.Name} refused by the game`)return nil end local bn=type(bi)==
'table'and bi.LoopCount or 0 if ah['Combat/Guns/InstantReload'].Value then for
bo=1,bn+1 do bj('Commit','Load')end bj('Commit','End')bj('Stopped','Natrually')
aT=os.clock()aX=os.clock()+math.min(2^(aW[bg]or 0),30)bc(`{bg.Name} done at once`
)return true end local bo=ag.Configs.ItemData[bg.Name]local bp=bo and bo.
ReloadData and bo.ReloadData[type(bi)=='table'and bi.ReloadCase or'Default']
local bq=bp and bp.ThirdPerson if not bq or not bq[1]then pcall(bj,'Stopped',
'Manual')bc(`{bg.Name} has no reload timing`)return false end local br=0 for bs,
bt in bq do br=math.max(br,bt.Time)end aR={Gun=bg,Callback=bj,Frames=bq,Length=
br,Time=0,Index=0,Loops=bn}bc(`{bg.Name} started, {string.format('%.1f',br)} s`)
return true end local bg=function(bg)local bh=aR if aN then aN.Until=os.clock()+
aM end bh.Time+=bg while aR==bh do local bi=bh.Frames[bh.Index+1]if not bi or bi
.Time>bh.Time then break end bh.Index+=1 for bj,bk in bi.Events or{}do if bk.
Name=='Commit'then bh.Callback('Commit',bk.Value)elseif bk.Name=='Loop'and bh.
Loops>0 then if bk.Value=='Start'then bh.LoopStart,bh.LoopIndex=bi.Time,bh.Index
elseif bk.Value=='End'and bh.LoopStart then bh.Loops-=1 bh.Time,bh.Index=bh.
LoopStart,bh.LoopIndex-1 end end end end if aR==bh and bh.Time>=bh.Length then
be(true)end end ag.StopSilentReload=function()be()end local bh=function(bh)for
bi,bj in a6(bh)do if not aY(bj)then aV[bj]=true end end end af.Connection(aa.
Heartbeat:Connect(function(bi)if aR then local bj,bk=pcall(bg,bi)if not bj then
warn('[Onyx] inventory reload: '..tostring(bk))be()end return end if next(aV)==
nil or os.clock()<aX or not bb()then return end local bj=a8(true)if not bj then
return end if a7(bj)and(aO or os.clock()-aP<aQ)then return end for bk,bl in a6(
bj)do if not aV[bl]then continue end if aY(bl)then aV[bl],aW[bl]=nil,nil
continue end local bm=bf(bj,bl)if bm==false then aV[bl]=nil continue end if bm
then aW[bl]=(aW[bl]or 0)+1 else aX=os.clock()+0.2 end return end end))af.
Connection(ab.InputBegan:Connect(function(bi,bj)local bk=aH.Character and aH.
Character.Reload local bl=bk and bk.Key if bj or not bl or(bi.UserInputType~=bl
and bi.KeyCode~=bl)then return end local bm=a8()if not bm then return end local
bn=a6(bm)local bo=bn[1]for bp,bq in bn do if bq.Id==a0 then bo=bq end end if bo
then bf(bm,bo)end end))local bi=function(bi,bj)local bk=aY(bj)if not bk then
return end be()ba(bi,bj)local bl=bi.Animator.BodyParts.Head local bm=bl.CFrame:
PointToWorldSpace(Vector3.new(0.6,-0.6,-1.5))local bn={Muzzle={CFrame=CFrame.
lookAt(bm,bm+workspace.CurrentCamera.CFrame.LookVector)}}local bo=ag.Libraries.
Cameras:GetCamera'Character'local bp,bq=ag.Interface.Reticle:
GetFirearmTargetInfo(bi,bo,bn)aW[bj],aX=nil,0 bk.WorkingAmount-=1 aP=os.clock()
bj.LastShot=ag.Libraries.Bullets:Fire(bi,bo,bj,bp,bq)if not aY(bj)then aV[bj]=
true end end local bj=function(bj)local bk=bj.FireConfig return 60/(bk[aL[a3(bj)
] ]or bk.FireRate or 100)end local bk=function(bk,bl)return workspace:
GetServerTimeNow()-(bk.LastShot or 0)>=bl end local bl=function(bl)local bm=bj(
bl)return bk(bl,if a3(bl)=='Burst'then bm*(bl.FireConfig.BurstCount or 1)else bm
)end local bm=function(bm,bn,bo)if not bl(bn)then return end if a3(bn)~='Burst'
then bi(bm,bn)return end local bp=math.min(select(2,aY(bn)),bn.FireConfig.
BurstCount or 1)local bq=bj(bn)*(bn.FireConfig.BurstFireRateModifier or 0.6)for
br=1,bp do bi(bm,bn)while br<bp and not bk(bn,bq)do aa.RenderStepped:Wait()end
if br<bp and a9(bo)~=bm then return end end end local bn=function()local bn,bo=
a9()if not bn then local bp=a8()if bp then bh(bp)end return end if _P and _P.cfg
=='Debug'then print(`[Onyx] inventory shot: {bo.Name}, fires {a3(bo)}, gun says {
bo.FireMode}, you chose {aZ[bo.Id]}`)end bm(bn,bo)while a3(bo)=='Automatic'and
aK()do aa.RenderStepped:Wait()local bp,bq=a9()if not bp then local br=a8()if not
br then return end bh(br)if not(ah['Combat/Guns/KeepFiring'].Value and bb()and(
aR or next(aV)~=nil or os.clock()-aT<1.5))then return end continue end if a3(bq)
=='Automatic'and bk(bq,bj(bq))then bi(bp,bq)bo=bq end end end local bo=function(
bo,...)aO=true local bp,bq=pcall(bo,...)aO=false if not bp then warn(
'[Onyx] shoot from inventory: '..tostring(bq))end end af.Connection(ab.
InputBegan:Connect(function(bp,bq)local br=aH.Character and aH.Character.UseItem
local bs=br and br.Key if bq or aO or not bs or(bp.UserInputType~=bs and bp.
KeyCode~=bs)then return end bo(bn)end))ag.Holster={Gun=function(bp)return if a8(
true)==bp then a7(bp)else nil end,Guns=function(bp)local bq={}for br,bs in a6(bp
)do if aY(bs)then table.insert(bq,bs)end end return bq end,Prefer=function(bp)a1
=bp end,Fire=function(bp,bq)if not aO and bl(bq)then task.spawn(bo,bm,bp,bq,true
)end end,Reload=bh}af.Connection(aa.Heartbeat:Connect(function()if aN and not aO
and not aR and os.clock()>=aN.Until then b()end end))ad.OnCleanup(function()ag.
Holster=nil ag.StopSilentReload=nil pcall(be)pcall(b)end)local bp={}local bq={}
af.NewThread(function()while true do task.wait(1)if not ah[
'Combat/Guns/AutoFillMags'].Value then continue end local br=ag.Classes.Players.
get()local bs=br and br.Character local bt=bs and bs.Inventory if not bt or not
bt.Containers then continue end if ag.Flying and ag.Flying()then for bu,bv in bt
.Items or{}do local bw=bv.Type=='Firearm'and bv.Attachments and bv.Attachments.
Ammo if bw and bw.Id then bq[bw.Id]=true end end end local bu,bv,bw={},{},{}for
bx,by in bt.Containers do if by.IsCarried then for bz,bA in by.Occupants do if
bA.Type=='Ammo'then if bA.SubType=='Magazine'then if bq[bA.Id]or(bA.
WorkingAmount and bA.WorkingAmount<bA.Amount)then table.insert(bw,bA)elseif bA.
Capacity and bA.Amount<bA.Capacity then table.insert(bv,bA)end elseif bA.Amount>
0 then bu[bA.Caliber]=(bu[bA.Caliber]or 0)+bA.Amount end end end end end for bx,
by in bw do if os.clock()-(bp[by.Id]or 0)>4 then bp[by.Id]=os.clock()bq[by.Id]=
nil pcall(bt.RequestAndWait,bt,'UnloadAmmo',by.Id)pcall(bt.Request,bt,'FillAmmo'
,by.Id)task.wait(0.3)end end for bx,by in bv do local bz=by.Capacity-by.Amount
local bA=bu[by.Caliber]or 0 local bB=math.min(bz,bA)if bB>=ah[
'Combat/Guns/MinFillRounds'].Value and os.clock()-(bp[by.Id]or 0)>4 then bp[by.
Id]=os.clock()bu[by.Caliber]=bA-bB pcall(bt.Request,bt,'FillAmmo',by.Id)task.
wait(0.3)end end end end)local br=9 local bs={}local bt=function()for bt,bu in
ae.GetUpvalues(ag.Libraries.Entities.Find)do if type(bu)=='table'then return bu
end end return nil end af.NewThread(function()local bu while true do task.wait(
0.35)if not ah['Combat/Guns/GrabAmmo'].Value then continue end local bv=ag.
Classes.Players.get()local bw=bv and bv.Character local bx=bw and bw.Inventory
local by=bw and bw.RootPart if not bx or not by or(bw.Health and bw.Health:Get()
<=0)then continue end bu=bu or bt()if not bu then continue end local bz=ag.
Configs.ItemData local bA=os.clock()local bB for bC,bD in bu do if type(bD)~=
'table'or bD.Type~='Loot Node'or type(bD.Interactables)~='table'then continue
end if typeof(bD.Position)=='Vector3'and(bD.Position-by.Position).Magnitude>br+6
then continue end local bE=bD:GetState'DrawItems'if type(bE)~='table'then
continue end for bF,bG in bD.Interactables do local bH=bE[bF]local bI=bH and bz[
bH.Name]if not bI or bI.Type~='Ammo'or bH.BagEmpty~=nil or type(bG.
InteractAction)~='function'then continue end if bA-(bs[bG.Id]or 0)<3 then
continue end local bJ,bK=pcall(bG.GetPosition,bG)if not bJ or typeof(bK)~=
'Vector3'or(bK-by.Position).Magnitude>br then continue end local bL,bM=pcall(bx.
ItemPickupCheck,bx,bx:FindItem(bF)or bI)if bL and bM then bB=bG break end end if
bB then break end end if bB then bs[bB.Id]=bA local bC=table.pack(pcall(bB.
InteractAction,bw,false))if bC[1]then local bD=ag.Libraries.Network pcall(bD.
Send,bD,'Client Interacted',bB.Id,false,nil,table.unpack(bC,2,bC.n))end end end
end)ad.OnCleanup(function()for bu,bv in an do aq(bu,bv)end table.clear(an)end)
end end function a.F()local aa=a.load'd'local ab=a.load'b'local ac={Live={}}ac.
__index=ac function ac.new(ad,ae)assert(typeof(ad)=='function',
'function_to_hook must be a function.')assert(typeof(ae)=='function',
'hook must be a function.')local af=setmetatable({Function=ad,Hook=ae,Reference=
nil},ac)if not ab.Hooks then af.Reference=ad return af end af:Enable()return af
end function ac:IsActive()return ac.Live[self.Function]==self end function ac:
Enable()if self:IsActive()or not ab.Hooks then return end if typeof(
isfunctionhooked)=='function'and isfunctionhooked(self.Function)then
restorefunction(self.Function)end self.Reference=hookfunction(self.Function,self
.Hook)ac.Live[self.Function]=self end function ac:Disable()if not self:IsActive(
)then return end ac.Live[self.Function]=nil if typeof(restorefunction)==
'function'then restorefunction(self.Function)else hookfunction(self.Function,
self.Reference)end end function ac.Cleanup()local ad={}for ae,af in pairs(ac.
Live)do table.insert(ad,af)end local ae,af=0,{}for ag,ah in ipairs(ad)do local
ai,aj=pcall(ah.Disable,ah)if ai then ae+=1 else table.insert(af,string.format(
'%s: %s',tostring(ah.Function),tostring(aj)))end end if#af>0 then warn(string.
format('Hooks.Cleanup: %d hook(s) failed to restore:\n%s',#af,table.concat(af,
'\n')))end return ae,af end function ac.FetchUpvalue(ad,ae)if not ab.Upvalues
then return nil end for af,ag in debug.getupvalues(ad)do if typeof(ag)==
'function'and debug.getinfo(ag).name==ae then return af end end return nil end
aa.OnCleanup(function()ac.Cleanup()end)return ac end function a.G()local aa=game
:GetService'Players'local ab=a.load'd'local ac=a.load'b'local ad=a.load'y'local
ae=a.load'F'local af=a.load'h'local ag=ab.Flags local ah=aa.LocalPlayer local ai
=game:GetService'Stats'local aj=game:GetService'SoundService'local ak=100 local
al=30 local am=10 return function(an)local aq={}local ar=0 local as=function()
return ag['Combat/HitSound/Instant'].Value or not ac.Upvalues end local at=
function(at)local au=at.Name if au=='Head'then return'Head'elseif au:find'Arm'or
au:find'Leg'or au:find'Hand'or au:find'Foot'then return'Limb'end return'Body'end
local au=function(au)local av=ag['Combat/HitSound/Body'].Value if au~='Body'then
local aw=ag['Combat/HitSound/'..au].Value if aw and aw~='Same As Body'then av=aw
end end if av=='Custom'then return tostring(ag['Combat/HitSound/Custom'].Value
or''):match'%d+'end return af.HitSounds.Ids[av]end local av=function(av)local aw
=au(av)if not aw then return end local ax=Instance.new'Sound'ax.SoundId=
'rbxassetid://'..aw ax.Volume=ag['Combat/HitSound/Volume'].Value ax.
PlaybackSpeed=ag['Combat/HitSound/Pitch'].Value ax.Parent=aj ax.Ended:Connect(
function()ax:Destroy()end)ax:Play()task.delay(10,function()ax:Destroy()end)end
af.HitSoundPreview=function(aw)av(aw or'Body')end local aw={}local ax=function()
for ax,az in aw do if os.clock()-az[2]<0.05 then az[1].Volume=0 end end table.
clear(aw)end do local az=af.Libraries.Resources local aA aA=ae.new(az.Get,
function(aB,aC,...)local aD=aA(aB,aC,...)if type(aC)=='string'and aC:find
'^ReplicatedStorage%.Assets%.Sounds%.Impact%.'and typeof(aD)=='Instance'and aD:
IsA'Sound'and ag['Combat/HitSound/Enabled']and ag['Combat/HitSound/Enabled'].
Value and ag['Combat/HitSound/Replace']and ag['Combat/HitSound/Replace'].Value
then if#aw>=24 then table.remove(aw,1)end table.insert(aw,{aD,os.clock()})end
return aD end).Reference end local az=function(az)local aA=os.clock()if aA-ar<
0.04 then return end ar=aA av(az)end ad.Connection(af.Libraries.Bullets.LocalHit
:Connect(function(aA,aB,aC,aD)local aE=af.Libraries.Raycasting ax()if typeof(aA)
~='Instance'or not aA:IsA'BasePart'then return end if not(aE:IsHitCharacter(aA)
or aE:IsHitZombie(aA))then return end local aF=at(aA)if ag[
'Combat/HitSound/Enabled'].Value and as()then az(aF)end table.insert(aq,{Time=os
.clock(),Position=if typeof(aD)=='Vector3'then aD else aA.Position,Kind=aF})if#
aq>16 then table.remove(aq,1)end end))local aA=function(aA,aC)if not ag[
'Combat/HitSound/Enabled'].Value or as()or type(aC)~='number'or aC<=0 then
return end local aD=os.clock()if aD-ar<0.04 then return end ar=aD local aE,aF=
'Body',25 if typeof(aA)=='Vector3'then for aG,aH in aq do local aI=(aH.Position-
aA).Magnitude if aD-aH.Time<2 and aI<aF then aE,aF=aH.Kind,aI end end end av(aE)
end local aC for aD,aE in ac.GetUpvalues(af.Libraries.Network.Add)do if type(aE)
=='table'and rawget(aE,'Bullet Damage')then aC=aE break end end if not aC then
warn[[[Onyx] hit notifications: could not find the network handlers]]return end
local aD={}local aE=function(aE)local aF,aG=am for aH,aI in aa:GetPlayers()do
local aJ=aI~=ah and aI.Character and aI.Character:FindFirstChild
'HumanoidRootPart'if aJ then local aK=(aJ.Position-aE).Magnitude if aK<aF then
aG,aF=aI,aK end end end local aH=aG and workspace:FindFirstChild'Zombies'for aI,
aJ in if aH then aH:GetChildren()else{}do local aK=aJ:FindFirstChild
'HumanoidRootPart'if aK and(aK.Position-aE).Magnitude<aF then return nil end end
return aG end local aF=function()local aF=af.Classes.Players.get()local aG=aF
and aF.Character and aF.Character.Health return aG and aG.Max or ak end local aG
=function(aG)local aH=aD[aG]if aH and(os.clock()-aH.Time>al or aH.Character~=aG.
Character)then aD[aG]=nil return nil end return aH end af.EstimateHealth=
function(aH)local aI=aG(aH)return math.clamp(1-(if aI then aI.Damage else 0)/aF(
),0,1)end local aH=function(aH,aI)if type(aI)~='number'or aI<=0 then return end
local aJ=aE(aH)if not aJ then return end local aK=aG(aJ)if not aK then aK={
Damage=0,Time=os.clock(),Character=aJ.Character}aD[aJ]=aK end aK.Damage+=aI aK.
Time=os.clock()local aL=ah.Character and ah.Character:FindFirstChild
'HumanoidRootPart'local aM=aJ.Character and aJ.Character:FindFirstChild
'HumanoidRootPart'local aN=aL and aM and(aL.Position-aM.Position).Magnitude or 0
af.ShotLog(aJ.Name,aI,aN)if not ag['Combat/Visuals/HitNotify'].Value then return
end ab.Notify{Text=string.format('Hit %s for %d  |  %d left  |  %d studs',aJ.
Name,math.round(aI),math.max(math.round(aF()-aK.Damage),0),math.round(aN)),Icon=
'target'}end local aI=Color3.fromRGB(140,230,140)local aJ=Color3.fromRGB(240,120
,110)local aK=function(aK,aL,aM,aN)if ab.ShotFeed and ag[
'Combat/Visuals/ShotLog'].Value then ab.ShotFeed:Add{Tag=aK,Color=aL,Text=aM,
Detail=`{math.round(aN)} st`}end end af.ShotLog=function(aL,aM,aN)aK('HIT',aI,`{
aL}  {math.round(aM)} dmg`,aN)end local aL={}local aM={}local aN={}local aO=15
local aP=7 local aQ=2 af.ShotSent=function(aR)if typeof(aR)~='Vector3'or not(ag[
'Combat/Visuals/RejectNotify'].Value or ag['Combat/Visuals/ShotLog'].Value)then
return end local aT,aV=aP for aW,aX in aa:GetPlayers()do local aY=aX~=ah and aX.
Character and aX.Character:FindFirstChild'HumanoidRootPart'local aZ=aY and(aY.
Position-aR).Magnitude if aZ and aZ<aT then aV,aT=aX,aZ end end if not aV then
return end local aW=false pcall(function()aW=af.Interface.PlayerList:
IsSquadCharacter(aV.Character)end)if aW then return end local aX=ah.Character
and ah.Character:FindFirstChild'HumanoidRootPart'table.insert(aL,{Time=os.clock(
),Position=aR,Player=aV,Distance=aX and(aX.Position-aR).Magnitude or 0})if#aL>60
then table.remove(aL,1)end end local aR=function(aR)local aT,aV=aO for aW,aX in
aL do local aY=(aX.Position-aR).Magnitude if aY<aT then aV,aT=aW,aY end end if
aV then table.remove(aL,aV)end end ad.NewThread(function()while true do task.
wait(0.25)local aT,aV=pcall(function()return ai.Network.ServerStatsItem[
'Data Ping']:GetValue()end)local aW=1+(aT and aV or 100)*2/1000 local aX=os.
clock()for aY=#aL,1,-1 do local aZ=aL[aY]if aX-aZ.Time>aW then table.remove(aL,
aY)local a_=aM[aZ.Player]if not a_ then a_={Count=0,Distance=0}aM[aZ.Player]=a_
end a_.Count+=1 a_.Distance=aZ.Distance aK('REJECT',aJ,aZ.Player.Name,aZ.
Distance)end end for aY,aZ in aM do if not aY.Parent then aM[aY]=nil elseif aX>=
(aN[aY]or 0)then aN[aY]=aX+aQ aM[aY]=nil if ag['Combat/Visuals/RejectNotify'].
Value then ab.Notify{Text=string.format('Server rejected %s on %s  |  %d studs',
if aZ.Count>1 then`{aZ.Count} hits`else'your hit',aY.Name,math.round(aZ.Distance
)),Icon='bullet'}end end end end end)local aT=aC['Bullet Damage']local aV=
function(aV,aW,aX,aY)local aZ=table.pack(aT(aV,aW,aX,aY))if typeof(aW)==
'Vector3'then pcall(aR,aW)end pcall(aA,aW,aX)pcall(aH,aW,aX)return table.unpack(
aZ,1,aZ.n)end aC['Bullet Damage']=aV ad.Connection(aa.PlayerRemoving:Connect(
function(aW)aD[aW]=nil aN[aW]=nil end))ab.OnCleanup(function()af.ShotSent=nil af
.ShotLog=nil af.EstimateHealth=nil af.HitSoundPreview=nil if aC['Bullet Damage']
==aV then aC['Bullet Damage']=aT end end)end end function a.H()local aa=game:
GetService'Players'local ab=game:GetService'RunService'local ac=a.load'd'local
ad=a.load'b'local ae=a.load'y'local af=a.load'h'local ag=a.load'e'local ah=ac.
Flags local ai=aa.LocalPlayer local aj={Neon=Enum.Material.Neon,Glass=Enum.
Material.Glass,Flat=Enum.Material.SmoothPlastic}return function(ak)local al=af.
Classes.Animators local am={}local an={}local aq=setmetatable({},{__mode='k'})
local ar=false local as=setmetatable({},{__mode='k'})af.HitboxRealSizes=as local
at=function(at,au)local av=aq[at]if av~=nil then return av end local aw=al.find(
at)local ax=aw and rawget(aw,'Maid')local az=ax and rawget(ax,'Items')if type(az
)~='table'then return nil end for aA,aC in az do local aD=type(aC)=='table'and
rawget(aC,'Action')if type(aD)=='function'then for aE,aF in ad.GetUpvalues(aD)do
if type(aF)=='table'and type(rawget(aF,au))=='number'then aq[at]=aF return aF
end end end end aq[at]=false return false end local au=function(au)local av=an[
au]if not av then return end an[au]=nil local aw=av.Head as[aw]=nil if av.Visual
then av.Visual:Destroy()end pcall(function()if av.Baseline then av.Baseline[aw]=
av.BaselineValue end aw.Size=av.Size aw.CanCollide=av.CanCollide aw.Massless=av.
Massless aw.LocalTransparencyModifier=av.LocalTransparency if av.Mesh then av.
Mesh.Scale=av.MeshScale end end)end local av=function(av,aw)local ax=ah[
'Combat/Hitbox/Enabled']if not ah['Combat/Hitbox/Visualize'].Value then if av.
Visual then av.Visual:Destroy()av.Visual=nil end return end local az=av.Visual
if not az or not az.Parent then az=Instance.new'Part'az.Name='Hitbox'az.Anchored
=false az.CanCollide=false az.CanQuery=false az.CanTouch=false az.Massless=true
az.CastShadow=false az.CFrame=av.Head.CFrame az.Size=aw local aA=Instance.new
'WeldConstraint'aA.Part0=az aA.Part1=av.Head aA.Parent=az az.Parent=av.Head av.
Visual=az end local aA=aj[ah['Combat/Hitbox/Material'].Value]or Enum.Material.
Glass local aC,aD=ax.Color.Value,ax.Color.Alpha if az.Size~=aw then az.Size=aw
end if az.Material~=aA then az.Material=aA end if az.Color~=aC then az.Color=aC
end if az.Transparency~=aD then az.Transparency=aD end end local aw=function(aw,
ax,az,aA)local aC=an[aw]if aC and aC.Head~=ax then au(aw)aC=nil end if not aC
then local aD=ax:FindFirstChildOfClass'SpecialMesh'aC={Head=ax,Size=ax.Size,
CanCollide=ax.CanCollide,Massless=ax.Massless,LocalTransparency=ax.
LocalTransparencyModifier,Mesh=aD,MeshScale=aD and aD.Scale,Baseline=aA or nil,
BaselineValue=aA and aA[ax]}an[aw]=aC as[ax]=aC.Size end local aD=aC.Size local
aE=Vector3.new(math.max(az,aD.X),math.max(az,aD.Y),math.max(az,aD.Z))if ax.Size
~=aE then if aC.Baseline then aC.Baseline[ax]=aE.Magnitude end ax.Size=aE end if
ax.CanCollide then ax.CanCollide=false end if not ax.Massless then ax.Massless=
true end if aC.Mesh then if aC.Mesh.MeshType~=Enum.MeshType.FileMesh then local
aF=aC.MeshScale*aD/aE if aC.Mesh.Scale~=aF then aC.Mesh.Scale=aF end end elseif
ax:IsA'MeshPart'and ax.LocalTransparencyModifier~=1 then ax.
LocalTransparencyModifier=1 end av(aC,aE)end local ax=function(ax,az,aA,aC,aD,aE
)if az=='Zombie'then if not aA.Zombies then return nil end elseif ax==ai.
Character then return nil end local aF=ax:FindFirstChild'Head'if not aF or not
aF:IsA'BasePart'or aF.Transparency>=1 then return nil end local aG=an[ax]and an[
ax].Size or aF.Size if aE<=math.max(aG.X,aG.Y,aG.Z)then return nil end if(aF.
Position-aC).Magnitude>aD then return nil end if az=='Zombie'then return aA.
Zombies and aF or nil end if ax==ai.Character then return nil end local aH=ax:
FindFirstChildOfClass'Humanoid'if aH and aH.Health<=0 then return nil end if ag.
IsSpared(nil,ax)then return nil end local aI,aJ=pcall(af.Interface.PlayerList.
IsSquadCharacter,af.Interface.PlayerList,ax)if aI and aJ then return aA.
Teammates and aF or nil end return aA.Players and aF or nil end local az=
function()local az=ah['Combat/Hitbox/Multiplier'].Value if not ah[
'Combat/Hitbox/Enabled'].Value or az<=0 then for aA in an do au(aA)end return
end local aA=ah['Combat/Hitbox/Targets'].Value local aC=ah['Combat/Hitbox/Range'
].Value local aD=ai.Character and ai.Character:FindFirstChild'HumanoidRootPart'
local aE=if aD then aD.Position else workspace.CurrentCamera.CFrame.Position for
aF,aG in am do local aH=ax(aF,aG,aA,aE,aC,az)local aI if aH and aG=='Player'then
aI=at(aF,aH)if aI==false and not ar then ar=true warn
[[[Onyx] hitbox expander: could not find the body part size check, players are left alone]]
end if not aI then aH=nil end end if aH then aw(aF,aH,az,aI)elseif an[aF]then
au(aF)end end end local aA=function(aA,aC)local aD=function(aD)if aD:IsA'Model'
then am[aD]=aC end end ae.Connection(aA.ChildAdded:Connect(aD))ae.Connection(aA.
ChildRemoved:Connect(function(aE)am[aE]=nil aq[aE]=nil au(aE)end))for aE,aF in
aA:GetChildren()do aD(aF)end end ae.Connection(ab.RenderStepped:Connect(function
()local aC=workspace.CurrentCamera if not aC then return end local aD=aC.CFrame.
Position local aE=ah['Combat/Hitbox/Enabled'].Color.Alpha for aF,aG in an do
local aH=aG.Visual if aH and aH.Parent then local aI=aH.CFrame:
PointToObjectSpace(aD)local aJ=aH.Size/2+Vector3.new(2,2,2)local aK=math.abs(aI.
X)<=aJ.X and math.abs(aI.Y)<=aJ.Y and math.abs(aI.Z)<=aJ.Z local aL=if aK then 1
else aE if aH.Transparency~=aL then aH.Transparency=aL end end end end))ae.
NewThread(function()aA(workspace:WaitForChild'Characters','Player')aA(workspace:
WaitForChild'Zombies','Zombie')while true do task.wait(math.max(ah[
'Combat/Hitbox/Rate'].Value,0)/1000)local aC,aD=pcall(az)if not aC then warn(
'[Onyx] hitbox expander: '..tostring(aD))end end end)ac.OnCleanup(function()for
aC in an do au(aC)end if af.HitboxRealSizes==as then af.HitboxRealSizes=nil end
end)end end function a.I()local aa=game:GetService'Players'local ab=game:
GetService'RunService'local ac=game:GetService'GuiService'local ad=a.load'd'
local ae=a.load'y'local af=a.load'e'local ag=a.load'h'local ah=ad.Flags local ai
=aa.LocalPlayer local aj={Head={'Head'},Torso={'UpperTorso','LowerTorso'},Arms={
'LeftUpperArm','RightUpperArm','LeftLowerArm','RightLowerArm','LeftHand',
'RightHand'},Legs={'LeftUpperLeg','RightUpperLeg','LeftLowerLeg','RightLowerLeg'
,'LeftFoot','RightFoot'}}local ak={'Head','UpperTorso','LowerTorso',
'LeftUpperArm','RightUpperArm','LeftUpperLeg','RightUpperLeg','LeftLowerArm',
'RightLowerArm','LeftLowerLeg','RightLowerLeg','LeftHand','RightHand','LeftFoot'
,'RightFoot'}local al={Head=true,UpperTorso=true,LowerTorso=true}local am=76
local an=0.03 local aq=150 local ar=0.1 local as=0.5 local at=1.2 return
function(au)local av=function()local av=ag.Classes.Players.get()return av and av
.Character end local aw=function(aw)local ax=aw:FindFirstChildOfClass'Humanoid'
return aw.Parent~=nil and(not ax or ax.Health>0)end local ax=0.6 local az=15
local aA=function()local aA=ah['Combat/Rage/Bones'].Value local aC,aD={},false
for aE,aF in aj do if type(aA)=='table'and aA[aE]then aD=true for aG,aH in aF do
aC[aH]=true end end end local aE={}for aF,aG in ak do if not aD or aC[aG]then
table.insert(aE,aG)end end if ah['Combat/Rage/ForceBody'].Value and#aE>1 and aE[
1]=='Head'then table.remove(aE,1)end return aE end local aC=function(aC,aD)local
aE=ah['Combat/Rage/BodyFirst'].Value local aF=aE=='Always'or aE=='When Hurt'and
aD~=nil and ag.EstimateHealth~=nil and ag.EstimateHealth(aD)<=as if not aF then
return aC end local aG,aH={},{}for aI,aJ in aC do table.insert(if aJ==
'UpperTorso'or aJ=='LowerTorso'then aG else aH,aJ)end return table.move(aH,1,#aH
,#aG+1,aG)end local aD=function(aD,aE)local aF,aG=pcall(function()return ag.
Spread(aD,aE)end)return if aF and type(aG)=='number'then aG else 0 end local aE=
function(aE,aF,aG,aH,aI)if aH<=0 then return 1 end local aJ=ag.HitboxRealSizes
and ag.HitboxRealSizes[aF]or aF.Size local aK=math.min(aJ.X,aJ.Y)/2*aG local aL=
math.max((aF.Position-aE).Magnitude,0.1)local aM=math.min(math.atan(aK/aL)/aH,1)
return 1-(1-aM)^aI end local aF local aG=function(aG,aH,aI)if not aF then aF=
RaycastParams.new()aF.FilterType=Enum.RaycastFilterType.Include end if not aG.
Listed then aG.Listed=true aF.FilterDescendantsInstances={workspace:
FindFirstChild'Characters',workspace:FindFirstChild'Zombies'}end local aJ=aG.
From local aK=(aH-aJ).Unit for aL=1,4 do local aM=workspace:Raycast(aJ,aH-aJ,aF)
if not aM or aM.Instance:IsDescendantOf(aI)then return false end if not aM.
Instance:IsDescendantOf(aG.Own)then return true end aJ=aM.Position+aK*0.05 end
return false end local aH=function(aH,aI,aJ)local aK,aL,aM local aN for aO,aP in
aJ do local aQ=aI:FindFirstChild(aP)if not aQ or not aQ:IsA'BasePart'then
continue end local aR local aT=1 local aV=0 while aV<aT do aV+=1 local aW=aQ.
Position if aV==1 then if al[aP]and aH.Multipoint>0 then aT=2 end else if not aR
then aR=ag.Edges(aQ,aH.From)aT=#aR+1 if#aR==0 then break end end aW+=(aR[aV-1]-
aQ.Position)*(aH.Multipoint/am)end if aH.Traces>=aq then return aK,aL,aM end aH.
Traces+=1 if not ag.Arrives(aH.From,aW,nil,aH.Speed,0)or aG(aH,aW,aI)then
continue end if not aH.Instant then aN=aN or ag.GetLead(aI,aH.Own)if not ag.
Arrives(aH.From,aW,aN,aH.Speed,0)then continue end end local aX=if aV==1 then 1
else math.max(1-aH.Multipoint/100,0.05)local aY=aE(aH.From,aQ,aX,aH.Cone,aH.
Pellets)if aY>=aH.Need then return aQ,aW-aQ.Position,aY end if not aM or aY>aM
then aK,aL,aM=aQ,aW-aQ.Position,aY end break end end return aK,aL,aM end local
aI={At=-math.huge}local aJ={}local aK=function()local aK=av()local aL=aK and aK.
Instance and aK.Instance:FindFirstChild'HumanoidRootPart'if not aL then return
nil end local aM=workspace.CurrentCamera local aN=ah['Combat/Selection/Distance'
].Value local aO=ah['Combat/Selection/Checks'].Value local aP=ah[
'Combat/Rage/Priority'].Value local aQ=aP=='Crosshair'local aR=ag.PriorityScore(
aP)local aT=ah['Combat/Rage/ReloadingFirst'].Value local aV=aM.CFrame.LookVector
local aW=math.rad(ah['Combat/Rage/FOV'].Value/2)local aX={af.Allowed}for aY,aZ
in ag.Checks do if aO[aY]and aY~='Visible Only'then table.insert(aX,aZ)end end
local aY=aK.Instance:FindFirstChild'Head'or aL local aZ=ag.ActiveGun(aK)local a_
=aZ and aZ.FireConfig local a0={From=aY.Position,Own=aK.Instance,Speed=if a_
then ag.MuzzleSpeed(aZ)else 2000,Pellets=math.max(a_ and a_.PelletCount or 1,1),
Cone=if a_ then aD(aK,aZ)else 0,Need=ah['Combat/Rage/HitChance'].Value/100,
Multipoint=ah['Combat/Rage/Multipoint'].Value,Instant=ag.InstantHitActive~=nil
and ag.InstantHitActive()==true,Traces=0}local a1=aA()local a2={}local a3,a4=aL.
Position,aM.CFrame.Position local a5=aQ or aW+1e-3<math.pi local a6=function(a6,
a7)if not a7 or a7==aK.Instance then return end local a8=a7:FindFirstChild
'HumanoidRootPart'if not a8 then return end local a9=a8.Position local b=(a9-a3)
.Magnitude if b>aN or not aw(a7)then return end local ba=a5 and math.acos(math.
clamp(aV:Dot((a9-a4).Unit),-1,1))if a5 and ba>aW+1e-3 then return end local bb=
if aQ then ba elseif aR then aR(a6,a7,0,b)else b if not aQ and not aR and a7==aI
.Target then bb*=ax end table.insert(a2,{Player=a6,Model=a7,Score=bb,Marked=af.
IsPreferred(a6,a7),Reloading=aT and a6~=nil and ag.IsReloading~=nil and ag.
IsReloading(a7),Later=a6==nil and b>az})end for a7,a8 in aa:GetPlayers()do if a8
~=ai then a6(a8,a8.Character)end end if aO['Include Zombies']then local a7=
workspace:FindFirstChild'Zombies'if a7 then for a8,a9 in a7:GetChildren()do a6(
nil,a9)end end end table.sort(a2,function(a7,a8)if a7.Marked~=a8.Marked then
return a7.Marked end if a7.Reloading~=a8.Reloading then return a7.Reloading end
if a7.Later~=a8.Later then return a8.Later end return a7.Score<a8.Score end)
local a7=os.clock()local a8=0 local a9 for b,ba in a2 do local bb=ba.Model if a0
.Traces>=aq then break end if bb~=aI.Target and a7-(aJ[bb]or-math.huge)<ar then
continue end local bc=true for bd,be in aX do if not be(ba.Player,bb,bb:
FindFirstChild'HumanoidRootPart')then bc=false break end end if not bc then
continue end a8+=1 local bd=aC(a1,ba.Player)local be,bf,bg=aH(a0,bb,bd)if not be
and a8<=4 then local bh for bi,bj in bd do bh=bb:FindFirstChild(bj)if bh then
break end end be=bh and ag.Reachable(ag.PartsOf(bb,bh,bd),0)if be then bf=
Vector3.zero bg=aE(a0.From,be,1,a0.Cone,a0.Pellets)end end if be then aJ[bb]=nil
if bg>=a0.Need then return ba.Player,bb,be,bf,bg end a9=a9 or{ba.Player,bb,be,bf
,bg}elseif a0.Traces<aq then aJ[bb]=a7 end end if a9 then return table.unpack(a9
,1,5)end return nil end local aL=function()aI.Player,aI.Target,aI.Part,aI.Offset
,aI.Chance=aK()aI.At=os.clock()for aL,aM in aJ do if aI.At-aM>1 then aJ[aL]=nil
end end end ag.Rage={Names=aA,Select=function(aM)if aM or os.clock()-aI.At>an
then aL()end if aI.Target and(not aI.Part or aI.Part.Parent~=aI.Target or not
aw(aI.Target))then aL()end if not aI.Target then return nil end return aI.Target
,aI.Part,aI.Part.Position+aI.Offset,aI.Chance end}ad.OnCleanup(function()ag.Rage
=nil table.clear(aJ)end)local aM=0 local aN=function(aN,aO,aP)local aQ=ad.
RageCard if not aQ or not ah['Combat/Rage/Panel'].Value or os.clock()-aM<0.1
then return end aM=os.clock()local aR={Rows={{'State',aN}}}if aO and aI.Target
then local aT=aI.Player aR.Name=if aT then ag.ShownName(aT,true)else'Zombie'aR.
Sub=if aT then'@'..ag.ShownName(aT)else''if aT and ag.ShownName(aT)==aT.Name
then aR.UserId=aT.UserId end local aV=aO.Instance:FindFirstChild'Head'table.
insert(aR.Rows,{'Bone',aI.Part.Name})table.insert(aR.Rows,{'Chance',`{math.
floor(aI.Chance*100)}% of {ah['Combat/Rage/HitChance'].Value}%`})if aV then
table.insert(aR.Rows,{'Distance',`{math.round((aI.Part.Position-aV.Position).
Magnitude)} st`})end end if aP then table.insert(aR.Rows,{'Gun',tostring(aP.
DisplayName or aP.Name)})end aQ:Set(aR)end local aO=function(aO,aP,aQ,aR)local
aT=aP.FireConfig local aV=math.max(aT.PelletCount or 1,1)local aW=aT.
AutoFireRate or aT.SemiFireRate or aT.BurstFireRate or aT.FireRate or 100 local
aX=aE(aQ,aR,1,aD(aO,aP),aV)return aX*(aT.Damage or 1)*aV*aW/60 end local aP=
function(aP,aQ,aR)if not ah['Combat/Rage/BestGun'].Value then ag.Holster.Prefer(
nil)return end local aT=aP.Instance:FindFirstChild'Head'if not aT then return
end local aV,aW=aR,aR and aO(aP,aR,aT.Position,aQ)*at or 0 for aX,aY in ag.
Holster.Guns(aP)do local aZ=aO(aP,aY,aT.Position,aQ)if aZ>aW then aV,aW=aY,aZ
end end if aV then ag.Holster.Prefer(aV.Id)end end local aQ,aR=false local aT=0
local aV=0.8 local aW=function(aW)if aQ then aQ=false if aW and aW.Actions then
task.spawn(pcall,aW.Actions.UseItem,aW,'End')end end end local aX=function(aX)
local aY=aX.Attachments and aX.Attachments.Ammo if aY then return(aY.
WorkingAmount or 0)<=0 end if aX.FireConfig and aX.FireConfig.InternalMag then
return(aX.WorkingAmount or 0)<=0 end return false end ae.Connection(ab.Heartbeat
:Connect(function()local aY=av()if not ah['Combat/Rage/Enabled'].Value then aW(
aY)if ag.Holster then ag.Holster.Prefer(nil)end aN('Ragebot off',nil,nil)return
end local aZ=aY and aY.EquippedItem local a_=aY~=nil and ag.Holster~=nil and ah[
'Combat/Guns/FromInventory'].Value and(not aZ or aZ.Type=='Melee')local a0=aZ~=
nil and aZ.Type=='Firearm'if not aY or not aY.Actions or not(a_ or a0)or ag.
SpectateTarget or ac.MenuIsOpen then aW(aY)aN('No gun to shoot',nil,nil)return
end if not ah['Combat/Rage/Fire'].Value then aW(aY)aN('Auto Fire is off',aY,a0
and aZ or nil)return end local a1=ah['Combat/Rage/HitChance'].Value/100 local a2
,a3=ag.Rage.Select()if a_ then aW(aY)local a4=ag.Holster.Gun(aY)if a2 and a4
then aP(aY,a3,a4)a4=ag.Holster.Gun(aY)end if not a2 then aN('No target',aY,a4)
return end if not a4 then ag.Holster.Reload(aY)aN('Reloading',aY,nil)return end
if aI.Chance<a1 then aN('Hit chance too low',aY,a4)else ag.Holster.Fire(aY,a4)
aN('Firing from inventory',aY,a4)end return end if aR~=aZ then aW(aY)aR=aZ end
if aZ.Reloading then aW(aY)aN('Reloading',aY,aZ)return end if not a2 then aW(aY)
aN('No target',aY,aZ)return end local a4=if aX(aZ)then'Empty'elseif aI.Chance<a1
*(if aQ then aV else 1)then'Hit chance too low'else nil if a4 then aW(aY)aN(a4,
aY,aZ)return end aN('Firing',aY,aZ)if aQ then if aZ.FireMode~='Automatic'then
aW(aY)elseif not aY.UsingItem or not aY.UseItemInput then aW(aY)aT=os.clock()+
0.15 end return end if aY.UseItemInput or os.clock()<aT or workspace:
GetServerTimeNow()<(aZ.NextShotValid or 0)then return end aQ=true task.spawn(
pcall,aY.Actions.UseItem,aY,'Begin')end))ad.OnCleanup(function()aW(av())end)end
end function a.J()local aa=game:GetService'Players'local ab=game:GetService
'RunService'local ac=a.load'd'local ad=a.load'b'local ae=a.load'y'local af=a.
load'e'local ag=a.load'h'local ah=ac.Flags local ai=aa.LocalPlayer local aj=10
local ak=10 local al=2.5 local am=5 local an=30 local aq=0.7 return function(ar)
local as for at,au in ad.GetUpvalues(ag.Libraries.Network.Add)do if type(au)==
'table'and rawget(au,'Replicate Shot')then as=au break end end if not as then
warn'[Onyx] shot warning: could not find the network handlers'return end local
at=false local au=function(au,av)local aw=as[au]if not aw then warn(
'[Onyx] no network handler '..au)return end local ax=function(...)local ax=table
.pack(aw(...))local az,aA=true if not at then az,aA=pcall(av,...)end if not az
then warn(`[Onyx] {au}:`,aA)end return table.unpack(ax,1,ax.n)end as[au]=ax ac.
OnCleanup(function()if as[au]==ax then as[au]=aw end end)end local av={}local aw
={}local ax={}ag.ShotAtBy=function(az)local aA=av[az]return if aA and os.clock()
-aA<ak then aA else nil end local az=function()local az=ai.Character return az
and(az:FindFirstChild'Head'or az:FindFirstChild'HumanoidRootPart')end local aA=
function(aA,aC,aD,aE)local aF=aC.Unit local aG=(aD-aA):Dot(aF)if aG<=0 then
return nil end local aH=aA+aF*aG local aI=ag.Configs.ItemData[aE]local aJ=type(
aI)=='table'and aI.FireConfig and(aI.FireConfig.MuzzleVelocity or 0)if aJ and aJ
>0 then local aK=aG/(aJ*ag.Configs.Globals.MuzzleVelocityMod)aH+=Vector3.new(0,
ag.Configs.Globals.ProjectileGravity*aK*aK,0)end return(aH-aD).Magnitude end
local aC=function(aC)local aD=aC.Character if af.IsSpared(aC,aD)then return true
end local aE,aF=pcall(ag.Interface.PlayerList.IsSquadCharacter,ag.Interface.
PlayerList,aD)return aE and aF==true end local aD=function(aD,aE,aF)local aG=ax[
aD]if not aG then local aH=Drawing.new'Triangle'aH.Filled=true aH.Visible=false
aG={Drawing=aH}ax[aD]=aG end aG.From,aG.Until=aE,os.clock()+al if os.clock()-(aw
[aD]or-math.huge)>=am then aw[aD]=os.clock()ac.Notify(`{aD.Name} is shooting at you, {
math.round(aF)} studs`,'info')end end local aE={}local aF=function(aF,aG)local
aH=ag.Configs.ItemData[aF]local aI=type(aH)=='table'and aH.ReloadData and aH.
ReloadData[type(aG)=='table'and aG.ReloadCase or'Default']local aJ=aI and aI.
ThirdPerson if not aJ then return nil end local aK,aL,aM=0 for aN,aO in aJ do aK
=math.max(aK,aO.Time)for aP,aQ in aO.Events or{}do if aQ.Name=='Loop'and aQ.
Value=='Start'then aL=aO.Time elseif aQ.Name=='Loop'and aQ.Value=='End'then aM=
aO.Time end end end local aN=type(aG)=='table'and tonumber(aG.LoopCount)or 0 if
aL and aM then aK+=math.max(aN,0)*math.max(aM-aL,0)end return math.min(aK,an)end
local aG=function(aG)local aH=aE[aG]if not aH then return false end local aI=os.
clock()local aJ=aI>=aH.Until or not aG.Parent local aK,aL=pcall(ag.Classes.
Animators.find,aG)local aM=aK and aL and aL.States if not aJ and aM then local
aN=aM.EquippedItem local aO=type(aN)=='table'and aN.ItemName or nil if aO==aH.
Gun then aH.Seen=true elseif aH.Seen then aJ=true end local aP=aM.Zooming==true
if aP and aH.Zooming==false then aJ=true end aH.Zooming=aP aH.Falling=if aM.
MoveState=='Falling'then aH.Falling or aI else nil if aH.Falling and aI-aH.
Falling>aq or type(aM.MoveState)=='string'and aM.MoveState:find'Swimming'then aJ
=true end end if aJ then aE[aG]=nil end return not aJ end ag.IsReloading=aG au(
'Animator Action Run',function(aH,aI,aJ,aK)if typeof(aH)~='Instance'then return
end if aI=='Stop Firearm Reload'then aE[aH]=nil elseif aI=='Play Firearm Reload'
then local aL=os.clock()for aM,aN in aE do if aL>=aN.Until then aE[aM]=nil end
end local aM=type(aJ)=='string'and aF(aJ,aK)aE[aH]=if aM then{Gun=aJ,Until=aL+aM
}else nil aG(aH)end end)au('Replicate Shot',function(aH,aI,aJ,aK)if typeof(aH)==
'Instance'and aH~=ai and aH.Character then aE[aH.Character]=nil end if typeof(aH
)~='Instance'or aH==ai or typeof(aJ)~='Vector3'or typeof(aK)~='Vector3'then
return end local aL=az()local aM=aL and aA(aJ,aK,aL.Position,aI)if not aM or aM>
aj or aC(aH)then return end av[aH]=os.clock()if ah['Misc/ShotWarning'].Value
then aD(aH,aJ,(aJ-aL.Position).Magnitude)end end)local aH local aI local aJ=
false local aK local aL=function()if aJ then aJ=false aI.Visible=false end end
au('Killed By Player',function(aM)if typeof(aM)~='Instance'or aM==ai then return
end aH=aM if ah['Visuals/Players/Killer'].Value then ac.Notify(`Killed by {aM.
Name}: they are marked.`,'info')end end)ae.Connection(ab.RenderStepped:Connect(
function()local aM=workspace.CurrentCamera if next(ax)then local aN=aM.
ViewportSize/2 local aO=ah['Misc/ShotWarning'].Color.Value for aP,aQ in ax do if
os.clock()>aQ.Until or not ah['Misc/ShotWarning'].Value then aQ.Drawing:Remove()
ax[aP]=nil continue end local aR=aM.CFrame:VectorToObjectSpace(aQ.From-aM.CFrame
.Position)local aT=math.atan2(aR.X,-aR.Z)local aV=Vector2.new(math.sin(aT),-math
.cos(aT))local aW=Vector2.new(-aV.Y,aV.X)aQ.Drawing.PointA=aN+aV*150 aQ.Drawing.
PointB=aN+aV*128+aW*10 aQ.Drawing.PointC=aN+aV*128-aW*10 aQ.Drawing.Color=aO aQ.
Drawing.Visible=true end end if not aH or not ah['Visuals/Players/Killer'].Value
then aL()return end local aN=aH.Character local aO=aN and(aN:FindFirstChild
'Head'or aN:FindFirstChild'HumanoidRootPart')if not aO then aL()return end local
aP,aQ=aM:WorldToViewportPoint(aO.Position+Vector3.new(0,2.5,0))if not aQ then
aL()return end if not aI then aI=Drawing.new'Text'aI.Center=true aI.Outline=true
aI.Size=14 end local aR=math.round((aO.Position-aM.CFrame.Position).Magnitude)if
aR~=aK then aK=aR aI.Text=`YOUR KILLER [{aR}]`end aI.Color=ah[
'Visuals/Players/Killer'].Color.Value aI.Position=Vector2.new(aP.X,aP.Y-14)if
not aJ then aJ=true aI.Visible=true end end))ae.Connection(aa.PlayerRemoving:
Connect(function(aM)av[aM],aw[aM]=nil,nil if aM==aH then aH=nil end end))ac.
OnCleanup(function()at=true for aM,aN in ax do aN.Drawing:Remove()end table.
clear(ax)if aI then aI:Remove()aI=nil end table.clear(aE)ag.IsReloading=nil ag.
ShotAtBy=nil end)end end function a.K()local aa=game:GetService'RunService'local
ab=a.load'd'local ac=a.load'y'local ad=a.load'h'local ae=ab.Flags local af=0.1
local ag=40 local ah=600 local ai,aj=3,2 local ak=80 local al=8 local am=45
local an=3 local aq=0.5 local ar=4 local as=0.7 local at={{Style='Plasma',Icon=
'TracerPlasma',Scroll=1.5,Flicker=0.25},{Style='DNA',Icon='TracerDNA',Scroll=1},
{Style='Chain',Icon='TracerChain',Scroll=0.6},{Style='Arrow Stream',Icon=
'TracerArrows',Scroll=1.5},{Style='Hearts',Icon='TracerHearts',Scroll=0.8},{
Style='Stars',Icon='TracerStars',Scroll=0.8,Flicker=0.15},{Style='Skulls',Icon=
'TracerSkulls',Scroll=0.8},{Style='Frost',Icon='TracerFrost',Scroll=0.5},{Style=
'Matrix',Icon='TracerMatrix',Scroll=1.5},{Style='Equalizer',Icon=
'TracerEqualizer',Scroll=1,Flicker=0.45},{Style='Flame',Icon='TracerFlame',
Scroll=2,Flicker=0.3,Colored=true},{Style='Galaxy',Icon='TracerGalaxy',Scroll=
0.4,Colored=true}}local au={Beam=true,Rainbow=true,Pulse=true}local av=Color3.
new(1,1,1)local aw={Laser='Beam',Neon='Beam',Glitch='Lightning',Zigzag=
'Lightning',Wave='Helix',['Double Helix']='Helix',Dotted='Dashed',Chevrons=
'Arrow Stream',Ladder='DNA',Twin='Solid'}local ax=function(ax,az,aA,aC)local aD=
az-ax local aE=aD.Magnitude if aE<2 then return{ax,az}end local aF=aD.Unit local
aG=aF:Cross(Vector3.yAxis)if aG.Magnitude<0.01 then aG=Vector3.xAxis end aG=aG.
Unit local aH=aG:Cross(aF)aA=aA or 8 aC=aC or math.clamp(aE*0.02,0.2,2)local aI=
{ax}for aJ=1,aA-1 do local aK=aJ/aA local aL=math.sin(aK*math.pi)local aM=(aG*(
math.random()*2-1)+aH*(math.random()*2-1))*aC*aL table.insert(aI,ax+aD*aK+aM)end
table.insert(aI,az)return aI end local az=function(az,aA,aC,aD,aE)local aF=(aD-
aA):Dot(aC)local aG=(aE-aA):Dot(aC)if aF<=af and aG<=af then return nil,nil end
if aF<=af then aD=aD:Lerp(aE,(af-aF)/(aG-aF))elseif aG<=af then aE=aE:Lerp(aD,(
af-aG)/(aF-aG))end local aH=az:WorldToViewportPoint(aD)local aI=az:
WorldToViewportPoint(aE)return Vector2.new(aH.X,aH.Y),Vector2.new(aI.X,aI.Y)end
return function(aA)local aC=ad.Libraries.Bullets local aD=ad.Libraries.
Raycasting local aE={}local aF={}local aG=function(aG,aH,aI)local aJ=aF[aG]if
not aJ then aJ={}aF[aG]=aJ end if aJ[aH]~=aI then aJ[aH]=aI aG[aH]=aI end end
local aH,aI local aJ={}for aK=1,an do aJ[aK]=ab.Icons['lightning_'..aK]end local
aK=#aJ==an local aL=function(aL)local aM=Drawing.new'Line'aM.Visible=false aM.
Thickness=aL return aM end local aM=function(aM,aN,aO)local aP=Instance.new
'Beam'aP.Attachment0,aP.Attachment1=aM.Start,aM.End aP.Width0,aP.Width1=aN,aO aP
.Segments=1 aP.FaceCamera=true aP.LightEmission=1 aP.LightInfluence=0 aP.
Transparency=NumberSequence.new(1)aP.Parent=workspace.Terrain table.insert(aM.
Instances,aP)return aP end local aN=function(aN)for aO,aP in aN.Objects do aF[aP
]=nil pcall(function()aP:Remove()end)end for aO,aP in aN.Instances do pcall(
function()aP:Destroy()end)end table.clear(aN.Objects)table.clear(aN.Instances)
end local aO=function(aO,aP,aQ,aR,aT,aV)local aW,aX=az(aO,aH,aI,aQ,aR)if aW then
aG(aP,'From',aW)aG(aP,'To',aX)aG(aP,'Color',aT)aG(aP,'Transparency',aV)aG(aP,
'Visible',true)else aG(aP,'Visible',false)end end local aP=function(aP,aQ)local
aR=aL(aQ)table.insert(aP.Objects,aR)table.insert(aP.Lines,aR)return aR end local
aQ=function(aQ,aR,aT,aV,aW,aX)for aY=1,#aV-1 do local aZ=aR.Lines[aT+aY]if aZ
then aO(aQ,aZ,aV[aY],aV[aY+1],aW,aX)end end end local aR=function(aR,aT,aV)for
aW=aT,aV do if aR[aW]then aG(aR[aW],'Visible',false)end end end local aT={}aT.
Rainbow={Build=function(aV,aW)aV.Glow=aM(aV,aW*0.3,aW*0.3)aV.Core=aM(aV,aW*0.1,
aW*0.1)end,Update=function(aV,aW,aX,aY,aZ)local a_={}for a0=0,8 do local a1=a0/8
table.insert(a_,ColorSequenceKeypoint.new(a1,Color3.fromHSV((a1*0.7-aX*0.6)%1,
0.85,1)))end aV.Glow.Color=ColorSequence.new(a_)aV.Glow.Transparency=
NumberSequence.new(1-aZ*0.9)aV.Core.Color=ColorSequence.new(av)aV.Core.
Transparency=NumberSequence.new(1-aZ*0.7)end}aT.Pulse={Build=function(aV,aX)aV.
Glow=aM(aV,aX*0.3,aX*0.3)aV.Speed=ae['Combat/Tracers/DashSpeed'].Value end,
Update=function(aV,aX,aY,aZ,a_)local a0=0.06+((aY*aV.Speed/aV.Length)%1)*0.88 aV
.Glow.Color=ColorSequence.new(aZ)aV.Glow.Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1-a_*0.2),NumberSequenceKeypoint.new(a0-0.05,1-a_*
0.2),NumberSequenceKeypoint.new(a0,1-a_),NumberSequenceKeypoint.new(a0+0.05,1-a_
*0.2),NumberSequenceKeypoint.new(1,1-a_*0.2)}end}local aV=function(aV)return{
Build=function(aX,aY,aZ)aX.Count=math.clamp(math.floor(aZ),12,if aV==1 then 60
else 36)aX.Pitch=math.max(8,aZ/(aX.Count/6))aX.Radius=0.35+aY*0.12 aX.Speed=ae[
'Combat/Tracers/DashSpeed'].Value for a_=1,aX.Count*aV do aP(aX,aY)end end,
Update=function(aX,aY,aZ,a_,a0)local a1=aX.Count for a2=1,aV do local a3={}for
a4=0,a1 do local a5=a4/a1 local a6=a5*aX.Length/aX.Pitch*math.pi*2+aZ*aX.Speed*
0.02+(a2-1)*math.pi local a7=math.sqrt(math.sin(a5*math.pi))*aX.Radius a3[a4+1]=
aX.From+aX.Direction*(aX.Length*a5)+(aX.Right*math.cos(a6)+aX.Up*math.sin(a6))*
a7 end aQ(aY,aX,(a2-1)*a1,a3,a_,a0)end end}end aT.Helix=aV(1)aT.Arc={Build=
function(aX,aY,aZ)local a_=math.clamp(math.floor(aZ/3),10,40)local a0=math.
clamp(aZ*0.1,1.5,15)aX.Points={}for a1=0,a_ do local a2=a1/a_ aX.Points[a1+1]=aX
.From+aX.Direction*(aZ*a2)+Vector3.yAxis*math.sin(a2*math.pi)*a0 end for a1=1,a_
do aP(aX,aY)end end,Update=function(aX,aY,aZ,a_,a0)aQ(aY,aX,0,aX.Points,a_,a0)
end}aT.Rings={Build=function(aX,aY,aZ)aX.Sides=8 aX.Spacing=math.max(6,aZ/9)aX.
Rings=math.min(math.ceil(aZ/aX.Spacing)+1,10)aX.Radius=0.9+aY*0.15 aX.Speed=ae[
'Combat/Tracers/DashSpeed'].Value for a_=1,aX.Rings*aX.Sides do aP(aX,math.max(
aY*0.6,1))end end,Update=function(aX,aY,aZ,a_,a0)local a1=aX.Sides local a2=(aZ*
aX.Speed)%aX.Spacing for a3=1,aX.Rings do local a4=(a3-2)*aX.Spacing+a2 local a5
=(a3-1)*a1 if a4>=0 and a4<=aX.Length then local a6=aX.From+aX.Direction*a4
local a7={}for a8=0,a1 do local a9=a8/a1*math.pi*2 a7[a8+1]=a6+(aX.Right*math.
cos(a9)+aX.Up*math.sin(a9))*aX.Radius end aQ(aY,aX,a5,a7,a_,a0)else aR(aX.Lines,
a5+1,a5+a1)end end end}for aX,aY in at do au[aY.Style]=true aT[aY.Style]={Build=
function(aZ,a_)local a0=a_*as local a1=aM(aZ,a0,a0)a1.Texture=ab.Icons[aY.Icon]
or''a1.TextureMode=Enum.TextureMode.Wrap a1.TextureLength=a0*ar a1.TextureSpeed=
ae['Combat/Tracers/DashSpeed'].Value/250*aY.Scroll aZ.Picture,aZ.Width=a1,a0 end
,Update=function(aZ,a_,a0,a1,a2)if aY.Flicker then local a3=aZ.Width*(1+math.
noise(a0*14,aZ.Born)*aY.Flicker)aZ.Picture.Width0,aZ.Picture.Width1=a3,a3 end
local a3=if aY.Colored then aZ.Color or av else a1 if aZ.ShownColor~=a3 then aZ.
ShownColor=a3 aZ.Picture.Color=ColorSequence.new(a3)end if aZ.ShownOpacity~=a2
then aZ.ShownOpacity=a2 aZ.Picture.Transparency=NumberSequence.new(1-a2)end end}
end local aX=function(aX,aY,aZ)local a_=ae['Combat/Tracers/Style'].Value a_=aw[
a_]or a_ local a0=ae['Combat/Tracers/Thickness'].Value local a1=aY-aX local a2=
a1.Magnitude if a2<0.5 then return end local a3={Style=a_,Born=os.clock(),
Lifetime=ae['Combat/Tracers/Lifetime'].Value,Fade=ae['Combat/Tracers/Fade'].
Value,Thickness=a0,From=aX,To=aY,Direction=a1.Unit,Length=a2,Objects={},Lines={}
,Instances={},Segments={}}local a4=a3.Direction:Cross(Vector3.yAxis)if a4.
Magnitude<0.01 then a4=Vector3.xAxis end a3.Right=a4.Unit a3.Up=a3.Right:Cross(
a3.Direction)local a5=ae['Combat/Tracers/HitColor']if aZ and a5.Value then a3.
Color,a3.Alpha=a5.Color.Value,a5.Color.Alpha end local a6=aT[a_]if au[a_]or(a_==
'Lightning'and aK)then a3.Start,a3.End=Instance.new'Attachment',Instance.new
'Attachment'a3.Start.Parent,a3.End.Parent=workspace.Terrain,workspace.Terrain a3
.Start.WorldPosition,a3.End.WorldPosition=aX,aY table.insert(a3.Instances,a3.
Start)table.insert(a3.Instances,a3.End)end if a6 then a6.Build(a3,a0,a2)elseif
a_=='Beam'then local a7=a0*0.3 local a8=ae['Combat/Tracers/Taper'].Value a3.Glow
=aM(a3,if a8 then a7*0.2 else a7*2.4,a7*2.4)a3.Core=aM(a3,if a8 then a7*0.08
else a7*0.8,a7*0.8)elseif a_=='Lightning'and aK then local a7=a0*aq local a8=aM(
a3,a7,a7)a8.Texture=aJ[1]a8.TextureMode=Enum.TextureMode.Wrap a8.TextureLength=
a7*ar a3.Lightning,a3.Width=a8,a7 elseif a_=='Lightning'then a3.Points=ax(aX,aY)
for a7=1,#a3.Points-1 do table.insert(a3.Objects,aL(a0))end elseif a_=='Dashed'
then for a7=1,math.min(math.ceil(a2/(ai+aj))+1,ak)do table.insert(a3.Objects,aL(
a0))end a3.Speed=ae['Combat/Tracers/DashSpeed'].Value elseif a_=='Comet'then a3.
Speed=ae['Combat/Tracers/Speed'].Value a3.Fade=0.3 a3.Lifetime=a2/a3.Speed+0.3
for a7=1,al do table.insert(a3.Objects,aL(a0*(1.6-a7/al)))end else table.insert(
a3.Objects,aL(a0))end if ae['Combat/Tracers/Impact'].Value then a3.Marker=
Drawing.new'Circle'a3.Marker.Visible=false a3.Marker.NumSides=20 a3.Marker.
Thickness=1.5 a3.Marker.Filled=false a3.Marker.Radius=ae[
'Combat/Tracers/ImpactSize'].Value table.insert(a3.Objects,a3.Marker)end table.
insert(aE,a3)local a7=0 for a8,a9 in aE do a7+=#a9.Objects end while#aE>ag or(#
aE>1 and a7>ah)do local a8=table.remove(aE,1)a7-=#a8.Objects aN(a8)end end ac.
Connection(aC.LocalHit:Connect(function(aY,aZ,a_,a0)if not ae[
'Combat/Tracers/Enabled'].Value then return end local a1=(aD:IsHitCharacter(aY)
or aD:IsHitZombie(aY))and true or false if ae['Combat/Tracers/HitOnly'].Value
and not a1 then return end local a2=a_ if ae['Combat/Tracers/Origin'].Value==
'Camera'then a2=workspace.CurrentCamera.CFrame:PointToWorldSpace(Vector3.new(0,-
1,0))end aX(a2,a0,a1)end))ac.Connection(aa.RenderStepped:Connect(function()local
aY=workspace.CurrentCamera local aZ=ae['Combat/Tracers/Enabled']local a_=os.
clock()if aE[1]then aH,aI=aY.CFrame.Position,aY.CFrame.LookVector end for a0=#aE
,1,-1 do local a1=aE[a0]local a2=a_-a1.Born if a2>=a1.Lifetime then aN(a1)table.
remove(aE,a0)continue end local a3=if a1.Fade>0 then math.clamp((a1.Lifetime-a2)
/a1.Fade,0,1)else 1 local a4=a1.Color or aZ.Color.Value local a5=(1-(a1.Alpha or
aZ.Color.Alpha))*a3 local a6=a1.Style local a7=aT[a6]if a7 then a7.Update(a1,aY,
a2,a4,a5)elseif a6=='Beam'then if a1.ShownColor~=a4 then a1.ShownColor=a4 a1.
Glow.Color=ColorSequence.new(a4)a1.Core.Color=ColorSequence.new(a4:Lerp(av,0.75)
)end if a1.ShownOpacity~=a5 then a1.ShownOpacity=a5 a1.Glow.Transparency=
NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(
0.3,1-a5*0.55),NumberSequenceKeypoint.new(1,1-a5*0.8)}a1.Core.Transparency=
NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(
0.3,1-a5*0.8),NumberSequenceKeypoint.new(1,1-a5)}end elseif a6=='Lightning'and
a1.Lightning then local a8=math.floor(a2*18)local a9=a1.Width*(1+math.noise(a8*
1.7,a1.Born)*0.35)a1.Lightning.Texture=aJ[a8%an+1]a1.Lightning.Width0,a1.
Lightning.Width1=a9,a9 a1.Lightning.TextureLength=a9*ar a1.Lightning.Color=
ColorSequence.new(a4)a1.Lightning.Transparency=NumberSequence.new(1-a5)elseif a6
=='Lightning'then for a8,a9 in a1.Objects do if a1.Points[a8+1]then aO(aY,a9,a1.
Points[a8],a1.Points[a8+1],a4,a5)end end elseif a6=='Dashed'then local a8=ai+aj
local a9=(a2*a1.Speed)%a8 for b,ba in a1.Objects do if ba~=a1.Marker then local
bb=(b-2)*a8+a9 local bc=bb+ai if bc>0 and bb<a1.Length then aO(aY,ba,a1.From+a1.
Direction*math.max(bb,0),a1.From+a1.Direction*math.min(bc,a1.Length),a4,a5)else
aG(ba,'Visible',false)end end end elseif a6=='Comet'then local a8=math.min(a2*a1
.Speed,a1.Length)local a9=math.min(a8,am)/al for b=1,al do local ba=a1.Objects[b
]local bb,bc=a8-b*a9,a8-(b-1)*a9 if a9>0 then aO(aY,ba,a1.From+a1.Direction*bb,
a1.From+a1.Direction*bc,if b==1 then a4:Lerp(av,0.6)else a4,a5*(1-(b-1)/al))else
aG(ba,'Visible',false)end end else aO(aY,a1.Objects[1],a1.From,a1.To,a4,a5)end
if a1.Marker then local a8=aY:WorldToViewportPoint(a1.To)aG(a1.Marker,'Visible',
a8.Z>0)aG(a1.Marker,'Position',Vector2.new(a8.X,a8.Y))aG(a1.Marker,'Color',a4)
aG(a1.Marker,'Transparency',a5)end end end))ab.OnCleanup(function()for aY,aZ in
aE do aN(aZ)end table.clear(aE)end)end end function a.L()local aa=game:
GetService'RunService'local ab=game:GetService'TextService'local ac=a.load'd'
local ad,ae=Color3.new(1,1,1),Color3.new(0,0,0)local af=Color3.fromRGB(255,40,40
)local ag=Color3.fromRGB(255,220,40)local ah=Color3.fromRGB(60,255,60)local ai={
Plex='Arial',UI='SourceSans',System='Arial',Mono='RobotoMono'}local aj={Plex=
'ArialBold',UI='SourceSansBold',System='ArialBold',Mono='RobotoMono'}local ak=
0.2 local al=1.5 local am=15 local an=70 local aq=0.8 local ar=pcall(function()
Instance.new'UIShadow':Destroy()end)local as=function(as)return if as>0.5 then
ag:Lerp(ah,as*2-1)else af:Lerp(ag,as*2)end local at=function(at,au,av)local aw=
Instance.new(at)if aw:IsA'GuiObject'then aw.BorderSizePixel=0 end if av then for
ax,az in av do aw[ax]=az end end aw.Parent=au return{Object=aw,Last={}}end local
au=function(au,av,aw)if au.Last[av]~=aw then au.Last[av]=aw au.Object[av]=aw end
end local av=function(av,aw,ax)if av.X~=aw or av.Y~=ax then av.X,av.Y=aw,ax av.
Object.Position=UDim2.fromOffset(aw,ax)end end local aw=function(aw,ax,az)if aw.
Width~=ax or aw.Height~=az then aw.Width,aw.Height=ax,az aw.Object.Size=UDim2.
fromOffset(ax,az)end end local ax=function(ax)return math.floor((1-math.clamp(ax
,0,1))*50+0.5)/50 end local az=function(az,aA,aC)local aD=at('Frame',az,aC)aD.
Object.ZIndex=aA return aD end local aA=function(aA)at('UICorner',aA.Object,{
CornerRadius=UDim.new(0.5,0)})end local aC=function(aC,aD,aE)return at(
'UIStroke',aC.Object,{ApplyStrokeMode=Enum.ApplyStrokeMode.Border,LineJoinMode=
Enum.LineJoinMode.Miter,Color=aD,Thickness=aE})end local aD=function(aD,aE,aF)
local aG={Rotation=aE}if aF then aG.Transparency=aF end return at('UIGradient',
aD.Object,aG)end local aE=function(aE,aF,aG)if aE.Tint~=aF then aE.Tint=aF aE.
Object.Color=aG(aF)end end local aF=function(...)local aF={}local aG={...}for aH
,aI in aG do table.insert(aF,ColorSequenceKeypoint.new((aH-1)/(#aG-1),aI))end
return ColorSequence.new(aF)end local aG=function(aG)return aF(aG,aG:Lerp(ad,0.4
),aG,aG:Lerp(ae,0.15),aG)end local aH=function(aH)return aF(aH:Lerp(ae,0.4),aH)
end local aI=function(aI,aJ,aK,aL,aM)if not ar then return nil end return at(
'UIShadow',aI.Object,{BlurRadius=UDim.new(0,aJ),Spread=UDim2.fromOffset(aK,aK),
Inset=aL==true,ShowBehindParent=aM==true})end local aJ=function(aJ,aK,aL,aM)if
aJ then au(aJ,'Enabled',aM)if aM then au(aJ,'Color',aK)au(aJ,'Transparency',ax(
aL))end end end local aK=function(aK)local aL={}for aM,aN in aK do table.insert(
aL,NumberSequenceKeypoint.new(aN[1],aN[2]))end return NumberSequence.new(aL)end
local aL=Vector2.new(0.5,0.5)return function(aM,aN)local aO=at('ScreenGui',nil,{
Name='OnyxEsp',ResetOnSpawn=false,IgnoreGuiInset=true,ScreenInsets=Enum.
ScreenInsets.None,ZIndexBehavior=Enum.ZIndexBehavior.Sibling,DisplayOrder=10+aM}
).Object local aP=typeof(gethui)=='function'and pcall(function()aO.Parent=
gethui()end)if not aP then aO.Parent=game:GetService'CoreGui'end local aQ={}
local aR={}local aT,aV local aX,aY,aZ=0,0,false local a_,a0=os.clock(),0 local
a1={Font='Plex',TextSize=15,Outline=true,Glow=true,Animate=true}local a2,a3={},0
local a4=function()local a4=az(aO,1,{BackgroundTransparency=1,Size=UDim2.
fromScale(1,1)})return{Root=a4,Pools={},Used={},Seen=0,Shown=-math.huge,Born=a_,
Phase=math.random(),Ease=1,Flash=0}end local a5=function(a5)local a6 if a5==nil
then aT=aT or a4()a6=aT else a6=aR[a5]if not a6 then a6=a4()aR[a5]=a6 end end aV
=a6 if a6.Seen==aX then return end if a_-a6.Shown>al then a6.Born=a_ a6.Health=
nil a6.FlashAt=nil end a6.Seen,a6.Shown=aX,a_ table.clear(a6.Used)aY+=1 au(a6.
Root,'ZIndex',if a6==aT then 100000 else aY)a6.Ease=if a1.Animate and a6~=aT
then math.clamp((a_-a6.Born)/ak,0,1)else 1 a6.Flash=if a1.Animate and a6.FlashAt
then math.clamp(1-(a_-a6.FlashAt)/0.35,0,1)else 0 a6.Accent=nil end local a6=
function(a6,a7)local a8=aV.Pools[a6]if not a8 then a8={}aV.Pools[a6]=a8 end
local a9=(aV.Used[a6]or 0)+1 aV.Used[a6]=a9 local b=a8[a9]if not b then b=a7(aV.
Root.Object)a8[a9]=b end au(b.Root,'Visible',true)return b end function aQ.Begin
(a7)if a7 then a1.Font,a1.TextSize=a7.Font,a7.TextSize a1.Outline,a1.Glow,a1.
Animate=a7.Outline,a7.Glow,a7.Animate end local a8=os.clock()a0=math.min(a8-a_,
0.1)a_=a8 aX+=1 aY,aZ=0,true a5(nil)end function aQ.Clear()aQ.Begin(nil)end
function aQ.Body(a7)a5(a7)end local a7=function()if not aZ then return end aZ=
false local a7=function(a7)for a8,a9 in a7.Pools do for b=(a7.Used[a8]or 0)+1,#
a9 do au(a9[b].Root,'Visible',false)end end end if aT then a7(aT)end for a8,a9
in aR do if a9.Seen==aX then au(a9.Root,'Visible',true)a7(a9)else au(a9.Root,
'Visible',false)if a_-a9.Shown>am then a9.Root.Object:Destroy()aR[a8]=nil end
end end end local a8=false local a9=aa.RenderStepped:Connect(function()task.
defer(function()if not a8 then a7()end end)end)function aQ.Hide()for b,ba in aR
do ba.Root.Object:Destroy()aR[b]=nil end if aT then aT.Root.Object:Destroy()aT=
nil end aZ=false end aN(function()a8=true a9:Disconnect()aO:Destroy()end)local b
=function(b)local ba=az(b,2)aD(ba,90,aK{{0,0.98},{1,0.78}})return ba end local
ba=function(ba,bb,bc,bd,be,bf,bg,bh)au(ba,'Visible',bh)if bh then av(ba,bb,bc)
aw(ba,bd,be)au(ba,'BackgroundColor3',bf)au(ba,'BackgroundTransparency',ax(bg))
end end local bb=function(bb)local bc={Root=az(bb,3,{BackgroundTransparency=1,
Size=UDim2.fromScale(1,1)})}local bd=bc.Root.Object bc.Halo=az(bd,1,{
BackgroundTransparency=1})bc.Glow=aI(bc.Halo,9,2,false,false)bc.Fill=b(bd)bc.
Outline=az(bd,3,{BackgroundTransparency=1})bc.OutlineStroke=aC(bc.Outline,ae,1)
bc.Inline=az(bd,3,{BackgroundTransparency=1})bc.InlineStroke=aC(bc.Inline,ae,1)
bc.Rim=az(bd,4,{BackgroundTransparency=1})bc.Line=aC(bc.Rim,ad,1)bc.Sweep=at(
'UIGradient',bc.Line.Object)return bc end local bc=function(bc)local bd={Root=
az(bc,3,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1)}),Bars={}}local be=
bd.Root.Object bd.Fill=b(be)for bf=1,8 do local bg=az(be,4)bd.Bars[bf]={Node=bg,
Edge=aC(bg,ae,1),Glow=aI(bg,8,3,false,true)}end return bd end local bd=function(
)return if a1.Animate then 0.85+0.15*math.sin(a_*3+aV.Phase*6.3)else 1 end
function aQ.Box(be,bf,bg,bh,bi,bj,bk,bl)aV.Accent=bi local bm,bn=bg-be,bh-bf
local bo=bi:Lerp(ad,aV.Flash)local bp=bj*aV.Ease local bq=a1.Glow and bn>=24 if
bk=='Corners'then local br=a6('Corners',bc)ba(br.Fill,be,bf,bm,bn,bo,bp,bl==true
)local bs=math.max(math.floor(math.min(bm,bn)*0.25),3)for bt,bu in br.Bars do
local bv=math.ceil(bt/2)local bw=bt%2==0 local bx,by=bv%2==0,bv>2 local bz=if bx
then bg else be local bA=if by then bh else bf local bB,bC=bs,1 if bw then bB,bC
=1,bs end av(bu.Node,if bx then bz-bB+1 else bz,if by then bA-bC+1 else bA)aw(bu
.Node,bB,bC)au(bu.Node,'BackgroundColor3',bo)au(bu.Node,'BackgroundTransparency'
,ax(bp))au(bu.Edge,'Transparency',ax(bp))aJ(bu.Glow,bo,bp*bd(),bq)end return end
local br=a6('Box',bb)ba(br.Fill,be,bf,bm,bn,bo,bp,bl==true)av(br.Outline,be,bf)
aw(br.Outline,bm,bn)au(br.OutlineStroke,'Transparency',ax(bp))av(br.Rim,be+1,bf+
1)aw(br.Rim,bm-2,bn-2)au(br.Line,'Transparency',ax(bp))av(br.Inline,be+2,bf+2)
aw(br.Inline,bm-4,bn-4)au(br.InlineStroke,'Transparency',ax(bp*0.85))aE(br.Sweep
,bo,aG)au(br.Sweep,'Rotation',if a1.Animate then math.floor((a_*an+aV.Phase*360)
%360)else 90)av(br.Halo,be,bf)aw(br.Halo,bm,bn)aJ(br.Glow,bo,bp*0.6*bd(),bq)end
local be=function(be,bf,bg)local bh=bf..bg local bi=a2[bh]if not bi then bi={}a2
[bh]=bi end local bj=bi[be]if not bj then local bk,bl=pcall(ab.GetTextSize,ab,be
,bf,Enum.Font[bg],Vector2.new(2000,2000))bj=if bk then math.ceil(bl.X)else math.
ceil(#be*bf*0.55)bi[be]=bj a3+=1 if a3>3000 then table.clear(a2)a3=0 end end
return bj end local bf=function(bf)local bg=at('TextLabel',bf,{ZIndex=8,
BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Center})return{Root=
bg,Edge=at('UIStroke',bg.Object,{ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual
,Color=ae,Thickness=1})}end local bg=function(bg,bh)if bh=='Flag'then return
math.max(bg-3,9)elseif bh=='Info'then return math.max(bg-5,9)end return bg-3 end
local bh=function(bh,bi,bj,bk,bl,bm,bn,bo)local bp=a6('Text',bf)local bq=bo==
'Info'or bo=='Flag'local br=if bq then aj[a1.Font]or aj.Plex else ai[a1.Font]or
ai.Plex local bs=bg(bn,bo)if bq then bh=string.upper(bh)end local bt=be(bh,bs,br
)+4 bt+=bt%2 local bu=bm*aV.Ease local bv=bp.Root au(bv,'TextXAlignment',if bk==
0 then Enum.TextXAlignment.Left elseif bk==1 then Enum.TextXAlignment.Right else
Enum.TextXAlignment.Center)av(bv,math.floor(bi-bt*bk),math.floor(bj))aw(bv,bt,bs
+2)au(bv,'Font',Enum.Font[br])au(bv,'TextSize',bs)au(bv,'Text',bh)au(bv,
'TextColor3',bl)au(bv,'TextTransparency',ax(bu))au(bp.Edge,'Transparency',ax(if
a1.Outline then bu else 0))end function aQ.Text(bi,bj,bk,bl,bm,bn)bh(bi,bj.X,bj.
Y,if bn then 0 else 0.5,bk,bl,bm or a1.TextSize)end function aQ.Stack(bi,bj,bk,
bl,bm,bn)bn=bn or#bi local bo=a1.TextSize-1 local bp=if bm then bk-bn*bo else bk
for bq=1,bn do bh(bi[bq][1],bj,bp+(bq-1)*bo,0.5,bi[bq][2],bl,a1.TextSize)end end
function aQ.Side(bi,bj,bk,bl,bm,bn,bo)local bp=bl-2 if bi=='Top'then bp=bl-4-bo
for bq,br in bj do bp-=bg(br[4],br[5])+1 end elseif bi=='Bottom'then bp=bn+3+bo
end for bq,br in bj do local bs,bt=(bk+bm)/2,0.5 if bi=='Right'then bs,bt=bm+4+
bo,0 elseif bi=='Left'then bs,bt=bk-4-bo,1 end bh(br[1],bs,bp,bt,br[2],br[3],br[
4],br[5])bp+=bg(br[4],br[5])+1 end end local bi=function(bi)local bj=at(
'TextLabel',bi,{ZIndex=8,BackgroundTransparency=1,Font=Enum.Font.ArialBold,Size=
UDim2.fromOffset(30,12)})return bj,at('UIStroke',bj.Object,{ApplyStrokeMode=Enum
.ApplyStrokeMode.Contextual,Color=ae,Thickness=1})end local bj=function(bj)local
bk={Root=az(bj,5,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1)})}local bl=
bk.Root.Object bk.Track=az(bl,5,{BackgroundColor3=Color3.fromRGB(20,20,20)})bk.
TrackEdge=aC(bk.Track,ae,1)bk.Chip=az(bl,6,{BackgroundColor3=ad})bk.Under=az(bl,
6)bk.Glow=aI(bk.Under,8,3,false,true)bk.Colors=aD(bk.Under,0)bk.Text,bk.TextEdge
=bi(bl)bk.Damage,bk.DamageEdge=bi(bl)return bk end function aQ.Health(bk,bl,bm,
bn,bo,bp,bq)local br=aV.Health if not br then br={Shown=bo,Chip=bo,Last=bo,HitAt
=-math.huge,Damage=0}aV.Health=br end if bo<br.Last-0.01 then local bs=a_-br.
HitAt<aq br.Damage=(if bs then br.Damage else 0)+(br.Last-bo)br.HitAt=a_ aV.
FlashAt=a_ end br.Last=bo if a1.Animate then br.Shown+=(bo-br.Shown)*math.min(a0
*16,1)if br.Chip<br.Shown then br.Chip=br.Shown elseif a_-br.HitAt>0.4 then br.
Chip+=(br.Shown-br.Chip)*math.min(a0*6,1)end else br.Shown,br.Chip=bo,bo end
local bs=a6('Health',bj)local bt=bq=='Top'or bq=='Bottom'local bu=if bt then bm-
bk else bn-bl local bv=math.floor(bu*br.Shown+0.5)local bw=math.floor(bu*br.Chip
+0.5)local bx=bp*aV.Ease local by=as(br.Shown)local bz=bo<0.995 local bA,bB if
bt then bA,bB=bk,if bq=='Top'then bl-6 else bn+4 else bA,bB=if bq=='Right'then
bm+4 else bk-6,bl end local bC=function(bC,bD)if bt then av(bC,bA,bB)aw(bC,bD,2)
else av(bC,bA,bB+bu-bD)aw(bC,2,bD)end end bC(bs.Track,bu)au(bs.Track,
'BackgroundTransparency',ax(bx*0.85))au(bs.TrackEdge,'Transparency',ax(bx))bC(bs
.Chip,bw)au(bs.Chip,'Visible',bw>bv)au(bs.Chip,'BackgroundTransparency',ax(bx))
local bD=math.floor(br.Shown*100+0.5)if bs.Tone~=bD then bs.Tone=bD bs.Colors.
Object.Color=aH(as(bD/100))end bC(bs.Under,bv)au(bs.Under,'BackgroundColor3',ad)
au(bs.Under,'BackgroundTransparency',ax(bx))au(bs.Colors,'Rotation',if bt then 0
else-90)local bE=if bo<0.3 and a1.Animate then 0.3+0.7*math.abs(math.sin(a_*7))
else 0.55 aJ(bs.Glow,by,bx*bE,a1.Glow)local bF,bG if bt then bF,bG=bA+bv,bB+1
else bF,bG=bA+1,bB+bu-bv end au(bs.Text,'Visible',bz)if bz then av(bs.Text,bF-15
,bG-6)au(bs.Text,'TextSize',math.max(a1.TextSize-6,9))au(bs.Text,'Text',
tostring(math.floor(br.Shown*100+0.5)))au(bs.Text,'TextColor3',ad)au(bs.Text,
'TextTransparency',ax(bx))au(bs.TextEdge,'Transparency',ax(bx))end local bH=(a_-
br.HitAt)/aq local bI=a1.Animate and bH<1 au(bs.Damage,'Visible',bI)if bI then
local bJ=if bq=='Right'then 4 else-34 av(bs.Damage,bF+bJ,math.floor(bG-10-18*(1-
(1-bH)^2)))au(bs.Damage,'TextSize',math.max(a1.TextSize-2,11))au(bs.Damage,
'Text','-'..math.floor(br.Damage*100+0.5))au(bs.Damage,'TextColor3',ad:Lerp(af,
math.min(bH*2,1)))au(bs.Damage,'TextTransparency',ax(bx*(1-bH*bH)))au(bs.
DamageEdge,'Transparency',ax(bx*(1-bH*bH)))end if bt then return 6 end return if
bz then 14 else 6 end local bk=function(bk)local bl=az(bk,4,{AnchorPoint=aL})
return{Root=bl,Edge=aC(bl,ae,1)}end local bl=function(bl,bm,bn)local bo,bp=bn.X-
bm.X,bn.Y-bm.Y local bq=math.sqrt(bo*bo+bp*bp)av(bl,math.floor((bm.X+bn.X)/2+0.5
),math.floor((bm.Y+bn.Y)/2+0.5))aw(bl,math.floor(bq+1),1)au(bl,'Rotation',math.
floor(math.deg(math.atan2(bp,bo))*2+0.5)/2)end local bm=function(bm,bn,bo,bp,bq)
local br=a6('Segment',bk)bl(br.Root,bm,bn)au(br.Root,'BackgroundColor3',bo)au(br
.Root,'BackgroundTransparency',ax(bp*aV.Ease))au(br.Edge,'Enabled',bq)au(br.Edge
,'Transparency',ax(bp*aV.Ease*0.55))end function aQ.Line(bn,bo,bp,bq)bm(bn,bo,bp
,bq,false)end function aQ.Stroke(bn,bo,bp,bq)bm(bn,bo,bp,bq,a1.Outline)end
function aQ.Lines(bn,bo,bp,bq,br)local bs=bp:Lerp(ad,aV.Flash)for bt=1,bo,2 do
bm(bn[bt],bn[bt+1],bs,bq,a1.Outline and not br)end end local bn=function(bn)
local bo={Root=az(bn,4,{BackgroundTransparency=1,Size=UDim2.fromScale(1,1)})}
local bp=bo.Root.Object bo.Outline=az(bp,3,{AnchorPoint=aL,
BackgroundTransparency=1})bo.OutlineStroke=aC(bo.Outline,ae,1)bo.Glow=aI(bo.
Outline,10,2,false,false)aA(bo.Outline)bo.Rim=az(bp,4,{AnchorPoint=aL,
BackgroundTransparency=1})bo.Line=aC(bo.Rim,ad,1)aA(bo.Rim)return bo end
function aQ.Ring(bo,bp,bq,br)local bs=a6('Ring',bn)local bt=math.floor(bp*2+0.5)
local bu=bq:Lerp(ad,aV.Flash)local bv=br*aV.Ease local bw,bx=math.floor(bo.X+0.5
),math.floor(bo.Y+0.5)av(bs.Rim,bw,bx)aw(bs.Rim,bt,bt)au(bs.Line,'Color',bu)au(
bs.Line,'Transparency',ax(bv))av(bs.Outline,bw,bx)aw(bs.Outline,bt+2,bt+2)au(bs.
OutlineStroke,'Transparency',ax(if a1.Outline then bv else 0))aJ(bs.Glow,bu,bv*
0.7,a1.Glow and bt>=8)end local bo=function(bo)local bp=az(bo,0,{AnchorPoint=aL}
)aD(bp,0,aK{{0,0.85},{1,0}})return{Root=bp}end function aQ.Snapline(bp,bq,br,bs)
local bt=a6('Snap',bo)bl(bt.Root,bp,bq)au(bt.Root,'BackgroundColor3',br)au(bt.
Root,'BackgroundTransparency',ax(bs*aV.Ease))end local bp=function(bp)local bq=
az(bp,4,{AnchorPoint=aL,Size=UDim2.fromOffset(4,4)})return{Root=bq,Edge=aC(bq,ae
,1),Glow=aI(bq,10,5,false,true)}end function aQ.Dot(bq,br,bs,bt)local bu=a6(
'Dot',bp)local bv=bt*aV.Ease av(bu.Root,math.floor(bq+0.5),math.floor(br+0.5))
au(bu.Root,'BackgroundColor3',bs)au(bu.Root,'BackgroundTransparency',ax(bv))au(
bu.Edge,'Transparency',ax(bv))aJ(bu.Glow,bs,bv*0.8,a1.Glow)end local bq=function
(bq)local br=ac.Icons.arrow local bs=if br then at('ImageLabel',bq,{ZIndex=9,
AnchorPoint=aL,BackgroundTransparency=1,Image=br,Size=UDim2.fromOffset(40,40)})
else at('TextLabel',bq,{ZIndex=9,AnchorPoint=aL,BackgroundTransparency=1,Font=
Enum.Font.GothamBold,TextSize=22,Text=utf8.char(9654),Size=UDim2.fromOffset(40,
40)})return{Root=bs,Picture=br~=nil}end function aQ.Arrow(br,bs,bt,bu)local bv=
a6('Arrow',bq)local bw=if a1.Animate then 0.75+0.25*math.sin(a_*5+aV.Phase*6.3)
else 1 local bx=bu*aV.Ease*bw av(bv.Root,math.floor(br.X+0.5),math.floor(br.Y+
0.5))au(bv.Root,'Rotation',math.floor(math.deg(math.atan2(bs.Y,bs.X))+0.5))if bv
.Picture then au(bv.Root,'ImageColor3',bt)au(bv.Root,'ImageTransparency',ax(bx))
else au(bv.Root,'TextColor3',bt)au(bv.Root,'TextTransparency',ax(bx))end end
return aQ end end function a.M()local aa=Color3.new(0,0,0)local ab=Color3.
fromRGB(255,40,40)local ac=Color3.fromRGB(255,220,40)local ad=Color3.fromRGB(60,
255,60)local ae=0.35 local af=0.45 local ag,ah=0.02,0.4 local ai,aj=8,10 local
ak=24 local al,am=4,12 local an=6 local aq=Color3.new(1,1,1)local ar={Small=13,
Medium=15,Large=18}local as={UI='UI',System='System',Plex='Plex',Mono=
'Monospace'}local at={Line=5,Circle=6,FilledCircle=5,Triangle=6,FilledTriangle=5
,Rectangle=6,FilledRectangle=5,Text=7,OutlinedText=9}return function(au,av,aw)
local ax=a.load'z'local az=(ax and ax.Fonts)or(Drawing and Drawing.Fonts)or{}
local aA={Ready=ax~=nil,TextSize=15}local aC,aD={},0 local aE=az.Plex or az.UI
or 2 local aF=true local aG=true local aH=true local aI=function(aI,aJ,aK,aL,aM,
aN,aO,aP,aQ,aR)aD+=1 local aT=aC[aD]if not aT then aT={}aC[aD]=aT end aT[1],aT[2
],aT[3],aT[4],aT[5]=aI,aJ,aK,aL,aM aT[6],aT[7],aT[8],aT[9],aT[10]=aN,aO,aP,aQ,aR
end aA.Push=aI if ax then local aJ=ax.GetPaint(aw):Connect(function()for aJ=1,aD
do local aK=aC[aJ]local aL=aK[1]ax[aL](table.unpack(aK,2,at[aL]+1))end end)av(
function()aD=0 pcall(function()aJ:Disconnect()end)end)end function aA.Body()end
local aJ={'Line','Lines','Stroke','Snapline','Ring','Text','Stack','Box','Side',
'Health','Dot','Arrow','Body'}local aK={}local aL,aM=false local aN={}local aO=
function()local aO=au['Visuals/Players/ScreenGui']local aP=aO~=nil and aO.Value
==true if aP==aL then return end aL=aP if aP then aM=aM or a.load'L'(aw,av)for
aQ,aR in aJ do aK[aR]=aK[aR]or aA[aR]aA[aR]=aM[aR]end else for aQ,aR in aJ do aA
[aR]=aK[aR]end aM.Hide()end end function aA.Clear()aO()aD=0 if aL then aM.Clear(
)end end function aA.Begin()aO()aD=0 aE=az[as[au['Visuals/Players/Font'].Value]
or'Plex']or az.Plex or 2 aA.TextSize=ar[au['Visuals/Players/TextSize'].Value]or
ar.Medium aF=au['Visuals/Players/TextOutline'].Value aG=au[
'Visuals/Players/Fade'].Value aH=au['Visuals/Players/Glow'].Value if aL then aN.
Font,aN.TextSize=au['Visuals/Players/Font'].Value,aA.TextSize aN.Outline,aN.Glow
=aF,aH aN.Animate=au['Visuals/Players/GuiAnimations'].Value aM.Begin(aN)end end
function aA.Fade(aP,aQ)if not aG then return 1 end local aR=(aP/math.max(aQ,1)-
ae)/(1-ae)return 1-math.clamp(aR,0,1)*(1-af)end function aA.Line(aP,aQ,aR,aT)aI(
'Line',aP,aQ,aR,aT,1)end function aA.Lines(aP,aQ,aR,aT,aV)if aF and not aV then
for aX=1,aQ,2 do aI('Line',aP[aX],aP[aX+1],aa,aT*0.75,3)end end for aX=1,aQ,2 do
aI('Line',aP[aX],aP[aX+1],aR,aT,1)end end local aP={}function aA.Stroke(aQ,aR,aT
,aV)aP[1],aP[2]=aQ,aR aA.Lines(aP,2,aT,aV)end function aA.Snapline(aQ,aR,aT,aV)
local aX=(aR-aQ)/an local aY=aQ for aZ=1,an do local a_=if aZ==an then aR else
aQ+aX*aZ aI('Line',aY,a_,aT,aV*(0.15+0.85*aZ/an),1)aY=a_ end end function aA.
Ring(aQ,aR,aT,aV)if aF then aI('Circle',aQ,aR,aa,aV*0.75,20,3)end aI('Circle',aQ
,aR,aT,aV,20,1)end function aA.Text(aQ,aR,aT,aV,aX,aY)aX=aX or aA.TextSize if aF
then aI('OutlinedText',aR,aE,aX,aT,aV,aa,aV,aQ,not aY)else aI('Text',aR,aE,aX,aT
,aV,aQ,not aY)end end function aA.Stack(aQ,aR,aT,aV,aX,aY)aY=aY or#aQ local aZ=
aA.TextSize-1 local a_=if aX then aT-aY*aZ else aT for a0=1,aY do aA.Text(aQ[a0]
[1],Vector2.new(aR,a_+(a0-1)*aZ),aQ[a0][2],aV)end end function aA.Box(aQ,aR,aT,
aV,aX,aY,aZ,a_)local a0,a1=aT-aQ,aV-aR local a2=aH and a1>=ak local a3,a4 if a2
or aZ~='Corners'then a3,a4=Vector2.new(aQ,aR),Vector2.new(a0,a1)end if a_ then
local a5=math.clamp(a1//ai,1,aj)local a6=aR for a7=1,a5 do local a8=aR+math.
floor(a1*a7/a5+0.5)local a9=ag+(ah-ag)*(a7-0.5)/a5 aI('FilledRectangle',Vector2.
new(aQ,a6),Vector2.new(a0,a8-a6),aX,aY*a9,0)a6=a8 end end if aZ=='Corners'then
local a5=math.max(math.floor(math.min(a0,a1)*0.25),3)for a6=if a2 then 1 else 2,
2 do local a7,a8,a9=aa,1,3 if a6==1 then a7,a8,a9=aX,0.45,5 end for b=1,4 do
local ba,bb=aQ,1 local bc,bd=aR,1 if b%2==0 then ba,bb=aT,-1 end if b>2 then bc,
bd=aV,-1 end aI('Line',Vector2.new(ba-bb,bc),Vector2.new(ba+bb*(a5+1),bc),a7,aY*
a8,a9)aI('Line',Vector2.new(ba,bc-bd),Vector2.new(ba,bc+bd*(a5+1)),a7,aY*a8,a9)
end end for a6=1,4 do local a7,a8=aQ,a5 local a9,b=aR,a5 if a6%2==0 then a7,a8=
aT,-a5 end if a6>2 then a9,b=aV,-a5 end local ba=Vector2.new(a7,a9)aI('Line',ba,
Vector2.new(a7+a8,a9),aX,aY,1)aI('Line',ba,Vector2.new(a7,a9+b),aX,aY,1)end else
if a2 then aI('Rectangle',a3,a4,aX,aY*0.14,0,7)aI('Rectangle',a3,a4,aX,aY*0.3,0,
5)end aI('Rectangle',a3,a4,aa,aY,0,3)aI('Rectangle',a3,a4,aX,aY,0,1)end end
function aA.Side(aQ,aR,aT,aV,aX,aY,aZ)local a_=aV-2 if aQ=='Top'then a_=aV-3-aZ
for a0,a1 in aR do a_-=a1[4]-1 end elseif aQ=='Bottom'then a_=aY+2+aZ end for a0
,a1 in aR do local a2,a3=a1[1],a1[4]if aQ=='Right'then aA.Text(a2,Vector2.new(aX
+4+aZ,a_),a1[2],a1[3],a3,true)elseif aQ=='Left'then aA.Text(a2,Vector2.new(aT-4-
aZ-#a2*a3*0.25,a_),a1[2],a1[3],a3)else aA.Text(a2,Vector2.new((aT+aX)/2,a_),a1[2
],a1[3],a3)end a_+=a3-1 end end local aQ=function(aQ)return if aQ>0.5 then ac:
Lerp(ad,aQ*2-1)else ab:Lerp(ac,aQ*2)end function aA.Health(aR,aT,aV,aX,aY,aZ,a_)
local a0=aY<0.995 local a1=if a0 then tostring(math.floor(aY*100+0.5))else''
local a2=math.max(aA.TextSize-2,11)local a3=a_=='Top'or a_=='Bottom'local a4=if
a3 then aV-aR else aX-aT local a5=math.floor(a4*aY+0.5)local a6=math.clamp(a4//
al,1,am)local a7,a8,a9,b if a3 then a8=if a_=='Top'then aT-7 else aX+3 aI(
'FilledRectangle',Vector2.new(aR-1,a8),Vector2.new(a4+2,4),aa,aZ,0)a9,b=aV+3+#a1
*a2*0.25,a8+2-a2/2 else a7=if a_=='Right'then aV+3 else aR-7 aI(
'FilledRectangle',Vector2.new(a7,aT-1),Vector2.new(4,a4+2),aa,aZ,0)a9=if a_==
'Right'then a7+6+#a1*a2*0.25 else a7-2-#a1*a2*0.25 b=aX-a5-a2/2 end local ba=0
for bb=1,a6 do local bc=math.min(math.floor(a4*bb/a6+0.5),a5)if bc<=ba then
break end local bd=aQ((bb-0.5)/a6)if a3 then aI('FilledRectangle',Vector2.new(aR
+ba,a8+1),Vector2.new(bc-ba,2),bd,aZ,0)else aI('FilledRectangle',Vector2.new(a7+
1,aX-bc),Vector2.new(2,bc-ba),bd,aZ,0)end ba=bc end if a0 then aA.Text(a1,
Vector2.new(a9,b),aq,aZ,a2)end if a_=='Top'or a_=='Bottom'then return 7 end
return if a0 then 25 else 7 end function aA.Dot(aR,aT,aV,aX)local aY=Vector2.
new(aR,aT)if aH then aI('FilledCircle',aY,8,aV,aX*0.2,4)end aI('FilledCircle',aY
,5,aa,aX,4)aI('FilledCircle',aY,3.5,aV,aX,4)end function aA.Arrow(aR,aT,aV,aX,aY
)local aZ=Vector2.new(-aT.Y,aT.X)local a_=aR+aT*aY local a0=aR-aT*aY*0.2 local
a1=a0+aZ*aY*0.7 local a2=a0-aZ*aY*0.7 local a3=aR+aT*aY*0.2 if aH then aI('Line'
,a_,a1,aV,aX*0.22,6)aI('Line',a1,a3,aV,aX*0.22,6)aI('Line',a3,a2,aV,aX*0.22,6)
aI('Line',a2,a_,aV,aX*0.22,6)end aI('FilledTriangle',a_,a1,a3,aV,aX)aI(
'FilledTriangle',a_,a3,a2,aV,aX)aI('Line',a_,a1,aa,aX,1)aI('Line',a1,a3,aa,aX,1)
aI('Line',a3,a2,aa,aX,1)aI('Line',a2,a_,aa,aX,1)end return aA end end function a
.N()local aa=game:GetService'RunService'local ab=game:GetService'Players'local
ac=game:GetService'CoreGui'local ad=a.load'd'local ae=a.load'y'local af=a.load
'M'local ag=a.load'h'local ah=a.load'e'local ai=ad.Flags local aj=ab.LocalPlayer
local ak=0.1 local al=6 local am=1 local an=6 local aq=12 local ar=Color3.new(1,
1,1)local as=Color3.fromRGB(210,210,210)local at=1.04 local au=0.12 local av=4
local aw=0.07 local ax={Crouching='CROUCH',Running='RUN',Swimming='SWIM',
SprintSwimming='SWIM',Climbing='CLIMB',Sitting='SIT'}local az=Color3.fromRGB(255
,90,90)local aA=Color3.fromRGB(255,220,90)local aC=Color3.fromRGB(110,215,255)
local aD=Color3.fromRGB(255,160,60)local aE=Color3.fromRGB(190,140,255)local aF=
{'Sight','Barrel','Underbarrel'}local aG={'Head','UpperTorso','LowerTorso',
'LeftUpperArm','LeftLowerArm','LeftHand','RightUpperArm','RightLowerArm',
'RightHand','LeftUpperLeg','LeftLowerLeg','LeftFoot','RightUpperLeg',
'RightLowerLeg','RightFoot'}local aH={Neck={'Head','Neck'},Waist={'UpperTorso',
'Waist'},LeftShoulder={'LeftUpperArm','LeftShoulder'},LeftElbow={'LeftLowerArm',
'LeftElbow'},LeftWrist={'LeftHand','LeftWrist'},RightShoulder={'RightUpperArm',
'RightShoulder'},RightElbow={'RightLowerArm','RightElbow'},RightWrist={
'RightHand','RightWrist'},LeftHip={'LeftUpperLeg','LeftHip'},LeftKnee={
'LeftLowerLeg','LeftKnee'},LeftAnkle={'LeftFoot','LeftAnkle'},RightHip={
'RightUpperLeg','RightHip'},RightKnee={'RightLowerLeg','RightKnee'},RightAnkle={
'RightFoot','RightAnkle'}}local aI={{'Head','Neck'},{'Neck','Waist'},{'Neck',
'LeftShoulder'},{'LeftShoulder','LeftElbow'},{'LeftElbow','LeftWrist'},{
'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{'RightShoulder','RightElbow'},
{'RightElbow','RightWrist'},{'RightWrist','RightHand'},{'Waist','LeftHip'},{
'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'},{'LeftAnkle','LeftFoot'},{'Waist'
,'RightHip'},{'RightHip','RightKnee'},{'RightKnee','RightAnkle'},{'RightAnkle',
'RightFoot'}}local aJ={Head='Head',LeftHand='LeftHand',RightHand='RightHand',
LeftFoot='LeftFoot',RightFoot='RightFoot'}return function(aK)local aL=ag.Classes
.Animators local aM=ag.Interface.PlayerList local aN pcall(function()aN=ag.
Configs.ItemData end)local aO=ac if typeof(gethui)=='function'then pcall(
function()aO=gethui()end)end local aP={}local aQ={}local aR=af(ai,ad.OnCleanup,2
)if not aR.Ready then warn
[[[Onyx] player ESP: this executor cannot draw, only chams will show]]end local
aT=function(aT)if aT.ChamsShown then for aV,aX in aT.Chams do aX.Visible=false
end aT.ChamsShown=false end end local aV=function(aV)for aX,aY in aV.Chams do
pcall(function()aY:Destroy()end)end table.clear(aV.Chams)aV.ChamsShown=false aV.
ChamState=nil end local aX=function(aX)for aY,aZ in aX.SizeWatch do aZ:
Disconnect()end table.clear(aX.SizeWatch)table.clear(aX.Sizes)end local aY=
function(aY)for aZ,a_ in aY.Connections do a_:Disconnect()end aX(aY)aV(aY)aP[aY.
Model]=nil end local aZ=function(aZ)local a_=aZ.Model local a0,a1={},{}for a2,a3
in aG do local a4=a_:FindFirstChild(a3)if a4 and a4:IsA'BasePart'then table.
insert(a0,a4)a1[a3]=a4 end end if#a0==0 then for a2,a3 in a_:GetChildren()do if
a3:IsA'BasePart'and a3.Name~='HumanoidRootPart'then table.insert(a0,a3)end end
end local a2={}for a3,a4 in aH do local a5=a1[a4[1] ]local a6=a5 and a5:
FindFirstChild(a4[2])if a6 and a6:IsA'Motor6D'then a2[a3]=a6 end end local a3=aZ
.Parts local a4=a3~=nil and#a3==#a0 if a4 then for a5,a6 in a0 do if a3[a5]~=a6
then a4=false break end end end if not a4 then aX(aZ)for a5,a6 in a0 do table.
insert(aZ.SizeWatch,a6:GetPropertyChangedSignal'Size':Connect(function()aZ.Sizes
[a5]=nil end))end end aZ.Parts=if a4 then a3 else a0 aZ.Named=a1 aZ.Motors=a2 aZ
.Root=a_:FindFirstChild'HumanoidRootPart'or a_.PrimaryPart or a0[1]aZ.Humanoid=
a_:FindFirstChildOfClass'Humanoid'aZ.Dirty=#a0<#aG aZ.NextRebuild=os.clock()+am
end local a_=function(a_,a0,a1)local a2=aP[a_]if a2 then a2.Player=a0 return a2
end a2={Model=a_,Player=a0,Dead=a1,Chams={},ChamsShown=false,Connections={},
Sizes={},SizeWatch={},Dirty=true,NextRebuild=0}local a3=function()a2.Dirty=true
a2.NextRebuild=0 end table.insert(a2.Connections,a_.ChildAdded:Connect(a3))table
.insert(a2.Connections,a_.ChildRemoved:Connect(a3))aP[a_]=a2 return a2 end local
a0=function(a0)for a1,a2 in a0:GetChildren()do if a2:IsA'Model'then aQ[a2]=true
end end ae.Connection(a0.ChildAdded:Connect(function(a1)if a1:IsA'Model'then aQ[
a1]=true end end))ae.Connection(a0.ChildRemoved:Connect(function(a1)aQ[a1]=nil
end))end ae.NewThread(function()local a1=workspace:WaitForChild('Corpses',30)if
a1 then a0(a1)end end)local a1=function(a1,a2)local a3=a1.Animator if a3 and a3.
States and not a3.Destroyed then return a3 end if a2<(a1.NextAnimator or 0)then
return nil end a1.NextAnimator=a2+am local a4,a5=pcall(aL.find,a1.Model)a1.
Animator=if a4 then a5 else nil return a1.Animator end local a2=function(a2)
local a3=aN and aN[a2]return if type(a3)=='table'and a3.DisplayName then a3.
DisplayName else a2 end local a3=function(a3,a4,a5)local a6=a1(a3,a4)local a7=a6
and a6.States and a6.States.EquippedItem local a8=type(a7)=='table'and a7.
ItemName or nil if not a8 or a8==''then local a9=a3.Model:FindFirstChild
'Equipped'local b=a9 and a9:FindFirstChildWhichIsA'Model'a8=b and b.Name end if
not a8 then return nil end local a9=a5 and type(a7)=='table'and a7.Attachments
if type(a9)~='table'then return a2(a8)end local b=a3.Held if not b then b={
Fitted={}}a3.Held=b end local ba=b.Name==a8 for bb,bc in aF do local bd=a9[bc]if
b.Fitted[bc]~=bd then b.Fitted[bc]=bd ba=false end end if ba then return b.Text
end local bb={}for bc,bd in aF do local be=a9[bd]if type(be)=='string'and be~=''
then table.insert(bb,a2(be))end end local bc=a2(a8)if#bb>0 then bc..=` [{table.
concat(bb,', ')}]`end b.Name,b.Text=a8,bc return bc end local a4=function(a4)
return a4==true or(type(a4)=='string'and a4~='')end local a5=function(a5,a6)
local a7=a1(a5,a6)local a8=a7 and a7.States local a9=a8~=nil and a8.
InventorySearch==true local b=a8~=nil and(a8.Zooming==true or a4(a8.Binoculars))
if not a9 then a5.ClosedInventory=nil elseif b and a5.WasAiming==false then a5.
ClosedInventory=true end a5.WasAiming=b a5.InInventory=a9 and not b and not a5.
ClosedInventory end local a6={Top={},Bottom={},Left={},Right={}}local a7={Top=0,
Bottom=0,Left=0,Right=0}local a8,a9={},0 local b=function()a9=0 for b,ba in a6
do table.clear(ba)a7[b]=0 end end local ba=function(ba,bb,bc,bd,be,bf)a9+=1
local bg=a8[a9]if not bg then bg={}a8[a9]=bg end bg[1],bg[2],bg[3],bg[4],bg[5]=
bb,bc,bd,be or aR.TextSize,bf table.insert(a6[ba],bg)end local bb=function(bb,bc
,bd,be,bf)if ag.IsReloading and ag.IsReloading(bb.Model)then ba(bd,'RELOAD',aD,
be,bf,'Flag')end local bg=a1(bb,bc)local bh=bg and bg.States if not bh then
return end if bh.Zooming==true then ba(bd,'AIM',az,be,bf,'Flag')end local bi=ax[
bh.MoveState]if bi then ba(bd,bi,ar,be,bf,'Flag')end if a4(bh.Light)then ba(bd,
'LIGHT',aA,be,bf,'Flag')end if a4(bh.Binoculars)then ba(bd,'BINOCS',aC,be,bf,
'Flag')end if bb.InInventory then ba(bd,'INVENTORY',aE,be,bf,'Flag')end end
local bc=function(bc,bd,be,bf)local bg=a1(bc,bd)local bh=bg and bg.States if not
bh or bh.Zooming~=true then return false end local bi=bh.LookDirection if
typeof(bi)~='Vector3'or bi.Magnitude<0.01 then return false end bi=bi.Unit local
bj=bf-be.Position local bk=bj:Dot(bi)return bk>0 and(bj-bi*bk).Magnitude<=math.
max(av,bk*aw)end local bd=function(bd,be,bf)local bg=a1(bd,be)local bh=bg and bg
.States and bg.States.LookDirection if typeof(bh)=='Vector3'and bh.Magnitude>
0.01 then return bh.Unit end return bf.CFrame.LookVector end local be=function(
be,bf)if bf<(be.NextSquad or 0)then return be.Squad==true end be.NextSquad=bf+
0.5 local bg,bh=pcall(aM.IsSquadCharacter,aM,be.Model)be.Squad=bg and bh==true
return be.Squad end local bf=CFrame.identity local bg,bh,bi=0,0,1 local bj,bk,bl
,bm=1,1,1,1 local bn=function(bn)local bo=-bn.Z return Vector2.new(bg+bn.X/bo*bi
,bh-bn.Y/bo*bi)end local bo=function(bo,bp)local bq,br=-bo.Z,-bp.Z if bq<=ak and
br<=ak then return nil,nil end if bq<=ak then bo=bo:Lerp(bp,(ak-bq)/(br-bq))
elseif br<=ak then bp=bp:Lerp(bo,(ak-br)/(bq-br))end return bn(bo),bn(bp)end
local bp=function(bp)local bq=-bp.Z if bq<-al then return false end return math.
abs(bp.X)<=bq*bj+al*bl and math.abs(bp.Y)<=bq*bk+al*bm end local bq=function(bq)
local br,bs=bq.Sizes,ag.HitboxRealSizes local bt,bu,bv,bw=math.huge,math.huge,-
math.huge,-math.huge for bx,by in bq.Parts do local bz=bf*by.CFrame local bA=bs
and bs[by]if bA then br[bx]=nil else bA=br[bx]if not bA then bA=by.Size br[bx]=
bA end end local bB=bA*0.5 local bC=bz.Position local bD,bE,bF=bz.XVector*bB.X,
bz.YVector*bB.Y,bz.ZVector*bB.Z for bG=1,4 do local bH=if bG<=2 then bC+bD else
bC-bD bH=if bG%2==1 then bH+bE else bH-bE local bI,bJ=bH+bF,bH-bF local bK,bL=-
bI.Z,-bJ.Z if bK<=ak or bL<=ak then return nil end local bM,bN=bI.X/bK,bJ.X/bL
if bM>bN then bM,bN=bN,bM end if bM<bt then bt=bM end if bN>bv then bv=bN end
local bO,bP=bI.Y/bK,bJ.Y/bL if bO>bP then bO,bP=bP,bO end if bO<bu then bu=bO
end if bP>bw then bw=bP end end end if bt==math.huge then return nil end return
bg+bt*bi,bh-bw*bi,bg+bv*bi,bh-bu*bi end local br=function(br)local bs=ai[br]
return bs.Color.Value,1-bs.Color.Alpha end local bs={Whitelist=Color3.fromRGB(96
,200,120),Target=Color3.fromRGB(230,88,88)}local bt local bu=function(bu)if ah.
IsSpared(bu)then return bs.Whitelist end return if ah.IsPreferred(bu)then bs.
Target else nil end local bv=function(bv,bw,bx,by)return bt or(if bv then bw.
SquadColor else bx),by end local bw local bx=function(bx,by)local bz=bw if bz
then for bA,bB in bz do if type(bB)=='table'and bB.Character==by and type(bB.
Health)=='table'then local bC=bB.Health[1]if type(bC)=='number'then return math.
clamp(bC/100,0,1)end end end end local bA=bx.Humanoid if bA and bA.Parent and bA
.MaxHealth>0 and bA.Health<bA.MaxHealth then return math.clamp(bA.Health/bA.
MaxHealth,0,1)end if bx.Player and ag.EstimateHealth then return ag.
EstimateHealth(bx.Player)end return nil end local by=function(by,bz)local bA=aJ[
bz]if bA then local bB=by.Named[bA]return bB and bB.Position end local bB=by.
Motors[bz]local bC=bB and bB.Part1 if bC then return bC.CFrame*bB.C1.Position
end local bD=by.Named[aH[bz][1] ]return bD and bD.Position end local bz={}local
bA=function(bA,bB)local bC=bz[bB]if not bC then local bD=by(bA,bB)bC=bD and bf*
bD bz[bB]=bC end return bC end local bB={}local bC=60 local bD=function(bD,bE,bF
,bG)table.clear(bz)local bH=0 for bI,bJ in aI do local bK,bL=bA(bD,bJ[1]),bA(bD,
bJ[2])if bK and bL then local bM,bN=bo(bK,bL)if bM then bB[bH+1],bB[bH+2]=bM,bN
bH+=2 end end end aR.Lines(bB,bH,bE,bF,bG)end local bE=function(bE,bF,bG)local
bH=Vector2.new(bE.X,-bE.Y)bH=if bH.Magnitude>0.001 then bH.Unit else Vector2.
new(0,1)local bI=Vector2.new(bg,bh)+bH*(math.min(bg,bh)*0.8)aR.Arrow(bI,bH,bF,bG
,aq)end local bF=RaycastParams.new()bF.FilterType=Enum.RaycastFilterType.Exclude
bF.IgnoreWater=true bF.RespectCanCollide=true local bG=function(bG,bH,bI)if bI<(
bG.NextSight or 0)then return bG.Seen end bG.NextSight=bI+au local bJ=bG.Named.
Head or bG.Root local bK=bH.CFrame.Position local bL={bG.Model,bH}if aj.
Character then table.insert(bL,aj.Character)end local bM=workspace:
FindFirstChild'Characters'if bM then table.insert(bL,bM)end local bN=workspace:
FindFirstChild'Effects'if bN then table.insert(bL,bN)end if ah.Vehicle then
table.insert(bL,ah.Vehicle)end bF.FilterDescendantsInstances=bL bG.Seen=
workspace:Raycast(bK,bJ.Position-bK,bF)==nil return bG.Seen end local bH=
function(bH,bI,bJ,bK,bL,bM,bN)if not bI or not bJ.Chams then aT(bH)return end if
bH.ChamsShown and bH.ChamsFor==bH.Parts and not bH.Dead and not bp(bN)then
return end if bH.ChamsFor~=bH.Parts then aV(bH)bH.ChamsFor=bH.Parts for bO,bP in
bH.Parts do local bQ=Instance.new'BoxHandleAdornment'bQ.Adornee=bP bQ.ZIndex=5
bQ.Visible=false bQ.Parent=aO bH.Chams[bP]=bQ end end local bO if bt then bO=bt
elseif bK then bO=bJ.SquadColor elseif bJ.Rainbow then bO=bJ.RainbowColor elseif
bJ.VisibleCheck and bG(bH,bL,bM)then bO=bJ.VisibleColor else bO=bJ.ChamsColor
end local bP=1-bJ.Fill*bJ.ChamsOpacity*bJ.Pulse local bQ=bH.ChamState if not bQ
then bQ={Sizes={},NextSize=0}bH.ChamState=bQ end local bR=bM>=bQ.NextSize if bR
then bQ.NextSize=bM+0.25 end local bS=bQ.Color~=bO local bT=bQ.Transparency==nil
or math.abs(bQ.Transparency-bP)>0.004 local bU=bQ.Walls~=bJ.Walls local bV=not
bH.ChamsShown local bW=ag.HitboxRealSizes if not(bR or bS or bT or bU or bV)then
return end for bX,bY in bH.Chams do if bR then local bZ=((bW and bW[bX])or bX.
Size)*at if bQ.Sizes[bX]~=bZ then bQ.Sizes[bX]=bZ bY.Size=bZ end end if bS then
bY.Color3=bO end if bU then bY.AlwaysOnTop=bJ.Walls end if bT then bY.
Transparency=bP end if bV then bY.Visible=true end end bQ.Color,bQ.Walls=bO,bJ.
Walls if bT then bQ.Transparency=bP end bH.ChamsShown=true end local bI=function
(bI,bJ,bK,bL,bM)local bN=bI.Model if bI.Dirty and bL>=bI.NextRebuild then aZ(bI)
end local bO=bI.Root if not bO or not bO.Parent or#bI.Parts==0 then aT(bI)return
end local bP=bI.Dead local bQ=not bP and be(bI,bL)bt=bI.Player and bu(bI.Player)
or nil local bR=if bP then bJ.Show['Dead Players']elseif bQ then bJ.Show[
'Squad Members']else bJ.Show.Enemies local bS=bO.Position local bT=(bS-bK).
Magnitude local bU=bf*bS bR=bR==true and bT<=bJ.MaxDistance bH(bI,bR,bJ,bQ,bM,bL
,bU)bI.Distance=bT if not bP then a5(bI,bL)end if not bR or not bJ.Enabled then
return end aR.Body(bI)local bV=aR.Fade(bT,bJ.MaxDistance)local bW=bI.Named.Head
local bX=bJ.Warn and not bP and not bQ and bW~=nil and bJ.Mine~=nil and bc(bI,bL
,bW,bJ.Mine)local bY,bZ,b_,b0 local b1=not bp(bU)if not b1 then bY,bZ,b_,b0=bq(
bI)if bY and(b_<0 or bY>bg*2 or b0<0 or bZ>bh*2)then bY,b1=nil,true elseif not
bY and bU.Z>0 then b1=true end end if not bY then if b1 and bJ.Arrows and not bP
then local b2,b3=bv(bQ,bJ,bJ.ArrowColor,bJ.ArrowOpacity)if bX then b2,b3=bJ.
WarnColor,bJ.WarnOpacity end bE(bU,b2,b3*bV)end return end bY,bZ=math.floor(bY)-
1,math.floor(bZ)-1 b_,b0=math.ceil(b_)+1,math.ceil(b0)+1 local b2=(bY+b_)/2
local b3 if bX then b3=bJ.WarnColor elseif bJ.Sight and not bt and not bQ and
not bP and bG(bI,bM,bL)then b3=bJ.SightColor end if bJ.Snaplines and not bP then
local b4,b5=bv(bQ,bJ,bJ.SnaplineColor,bJ.SnaplineOpacity)aR.Snapline(Vector2.
new(bg,bh*2),Vector2.new(b2,b0),b3 or b4,b5*bV)end if bJ.Boxes then local b4,b5=
bv(bQ,bJ,bJ.BoxColor,bJ.BoxOpacity)b4=b3 or b4 aR.Box(bY,bZ,b_,b0,b4,b5*bV,bJ.
BoxStyle,bJ.BoxFill)end if bJ.Skeleton then local b4,b5=bv(bQ,bJ,bJ.
SkeletonColor,bJ.SkeletonOpacity)bD(bI,b3 or b4,b5*bV,b0-bZ<bC)end if bJ.HeadDot
and bW then local b4=bf*bW.Position local b5=-b4.Z if b5>ak then local b6,b7=bv(
bQ,bJ,bJ.HeadDotColor,bJ.HeadDotOpacity)local b8=math.clamp(((ag.HitboxRealSizes
and ag.HitboxRealSizes[bW])or bW.Size).Y*0.5/b5*bi,2,60)aR.Ring(bn(b4),b8,b6,b7*
bV)end end if bJ.Look and bW and not bP then local b4=bW.Position local b5,b6=
bo(bf*b4,bf*(b4+bd(bI,bL,bW)*an))if b5 then local b7,b8=bv(bQ,bJ,bJ.LookColor,bJ
.LookOpacity)aR.Stroke(b5,b6,b7,b8*bV)end end local b4=bJ.Layout b()if bJ.Health
and not bP then local b5=bx(bI,bN)if b5 then a7[b4.Health]=aR.Health(bY,bZ,b_,b0
,b5,bV,b4.Health)end end if bJ.Names then local b5=if bP then'Corpse'elseif bI.
Player then ag.ShownName(bI.Player,bJ.DisplayName)else bN.Name local b6,b7=bv(bQ
,bJ,bJ.NameColor,bJ.NameOpacity)ba(b4.Name,b5,b6,b7*bV,nil,'Name')end if bJ.
Distance then local b5=math.round(bT)if bI.Studs~=b5 then bI.Studs,bI.StudsText=
b5,string.format('%d studs',b5)end ba(b4.Distance,bI.StudsText,ar,bV,nil,'Info')
end if(bJ.Item or bJ.Attachments)and not bP then local b5=a3(bI,bL,bJ.
Attachments)if b5 then ba(b4.Item,b5,as,bV,nil,'Info')end end if not bP and(bJ.
Flags or bX)then local b5=math.max(aR.TextSize-3,11)if bX then ba(b4.Flags,
'AIMING AT YOU',bJ.WarnColor,bV,b5,'Flag')end if bJ.Flags then bb(bI,bL,b4.Flags
,bV,b5)end end for b5,b6 in a6 do if#b6>0 then aR.Side(b5,b6,bY,bZ,b_,b0,a7[b5])
end end end local bJ={}local bK={}local bL={}local bM=false local bN=function(bN
,bO)return(bN.Distance or 0)>(bO.Distance or 0)end ae.Connection(aa.
RenderStepped:Connect(function()local bO=ai['Visuals/Players/Enabled'].Value
local bP=ai['Visuals/Chams/Enabled'].Value aR.Begin()if not bO and not bP then
if not bM then for bQ,bR in aP do aY(bR)end bM=true end return end bM=false
local bQ=workspace.CurrentCamera if not bQ then return end local bR=bQ.
ViewportSize bf=bQ.CFrame:Inverse()bg,bh=bR.X/2,bR.Y/2 bk=math.tan(math.rad(bQ.
FieldOfView)/2)bj=bk*bR.X/math.max(bR.Y,1)bl,bm=math.sqrt(1+bj*bj),math.sqrt(1+
bk*bk)bi=bh/bk bJ.Enabled=bO bJ.Show=ai['Visuals/Players/Show'].Value or{}bJ.
MaxDistance=ai['Visuals/Players/MaxDistance'].Value bJ.SquadColor=ai[
'Visuals/Players/SquadColor'].Value bJ.Boxes=ai['Visuals/Players/Boxes'].Value
bJ.BoxColor,bJ.BoxOpacity=br'Visuals/Players/Boxes'bJ.BoxStyle=ai[
'Visuals/Players/BoxStyle'].Value bJ.BoxFill=ai['Visuals/Players/BoxFill'].Value
bJ.Names=ai['Visuals/Players/Names'].Value bJ.NameColor,bJ.NameOpacity=br
'Visuals/Players/Names'local bS=ai['Visuals/Players/Info'].Value or{}bJ.Health=
bS['Health Bar']==true bJ.Distance=bS.Distance==true bJ.Item=bS['Held Item']==
true bJ.Attachments=bS.Attachments==true bJ.Flags=ai['Visuals/Players/Flags'].
Value bJ.Sight=ai['Visuals/Players/Visible'].Value bJ.SightColor=ai[
'Visuals/Players/Visible'].Color.Value bJ.Warn=ai['Visuals/Players/AimWarning'].
Value bJ.WarnColor,bJ.WarnOpacity=br'Visuals/Players/AimWarning'bJ.Snaplines=ai[
'Visuals/Players/Snaplines'].Value bJ.SnaplineColor,bJ.SnaplineOpacity=br
'Visuals/Players/Snaplines'bJ.Skeleton=ai['Visuals/Players/Skeleton'].Value bJ.
SkeletonColor,bJ.SkeletonOpacity=br'Visuals/Players/Skeleton'bJ.Arrows=ai[
'Visuals/Players/Arrows'].Value bJ.ArrowColor,bJ.ArrowOpacity=br
'Visuals/Players/Arrows'bJ.HeadDot=ai['Visuals/Players/HeadDot'].Value bJ.
HeadDotColor,bJ.HeadDotOpacity=br'Visuals/Players/HeadDot'bJ.Look=ai[
'Visuals/Players/Look'].Value bJ.LookColor,bJ.LookOpacity=br
'Visuals/Players/Look'bw=nil if bJ.Health then local bT=aM and aM.
IsSquadCharacter if typeof(bT)=='function'then local bU,bV=pcall(debug.
getupvalue,bT,1)if bU and type(bV)=='table'then bw=bV end end end bJ.DisplayName
=ai['Visuals/Players/NameSource'].Value=='Display Name'bJ.Layout=ai[
'Visuals/Players/Layout'].Value bJ.Chams=bP bJ.ChamsColor,bJ.ChamsOpacity=br
'Visuals/Chams/Enabled'bJ.Walls=ai['Visuals/Chams/Walls'].Value bJ.Fill=ai[
'Visuals/Chams/Fill'].Value bJ.VisibleCheck=ai['Visuals/Chams/Visible'].Value bJ
.VisibleColor=ai['Visuals/Chams/Visible'].Color.Value local bT=ai[
'Visuals/Chams/Effect'].Value bJ.Pulse=if bT=='Pulse'then 0.55+0.45*math.sin(os.
clock()*4)else 1 bJ.Rainbow=bT=='Rainbow'bJ.RainbowColor=Color3.fromHSV((os.
clock()*0.25)%1,0.75,1)local bU=aj.Character and aj.Character:FindFirstChild
'HumanoidRootPart'local bV=if bU then bU.Position else bQ.CFrame.Position local
bW=os.clock()bJ.Mine=bU and bU.Position table.clear(bK)table.clear(bL)for bX,bY
in ab:GetPlayers()do local bZ=bY~=aj and bY.Character if bZ and bZ.Parent then
bK[bZ]=true table.insert(bL,a_(bZ,bY,false))end end if bJ.Show['Dead Players']
then for bX in aQ do if bX.Parent then bK[bX]=true table.insert(bL,a_(bX,nil,
true))end end end table.sort(bL,bN)for bX,bY in bL do bI(bY,bJ,bV,bW,bQ)end for
bX,bY in aP do if not bK[bX]then aY(bY)end end end))ad.OnCleanup(function()for
bO,bP in aP do aY(bP)end table.clear(aP)table.clear(aQ)end)end end function a.O(
)local aa=game:GetService'RunService'local ab=game:GetService'Players'local ac=
game:GetService'CoreGui'local ad=a.load'd'local ae=a.load'y'local af=a.load'M'
local ag=a.load'h'local ah=a.load'l'local ai=ad.Flags local aj=ab.LocalPlayer
local ak=0.1 local al=6 local am=1 local an=1.04 local aq=0.25 local ar=0.5
local as=60 local at=60 local au=0.5 local av=20 local aw=30 local ax=Color3.
new(1,1,1)local az=Color3.fromRGB(210,210,210)local aA=Color3.fromRGB(255,90,60)
local aC={Attacking={'CHASING',Color3.fromRGB(255,70,70)},Investigating={'ALERT'
,Color3.fromRGB(255,215,70)}}local aD={'AgroState','Buried'}local aE={Rare=
Color3.fromRGB(255,215,90),Special=Color3.fromRGB(255,95,200),Legacy=Color3.
fromRGB(255,140,50),Event=Color3.fromRGB(70,235,215)}local aF={'Head',
'UpperTorso','LowerTorso','LeftUpperArm','LeftLowerArm','LeftHand',
'RightUpperArm','RightLowerArm','RightHand','LeftUpperLeg','LeftLowerLeg',
'LeftFoot','RightUpperLeg','RightLowerLeg','RightFoot'}local aG={Neck={'Head',
'Neck'},Waist={'UpperTorso','Waist'},LeftShoulder={'LeftUpperArm','LeftShoulder'
},LeftElbow={'LeftLowerArm','LeftElbow'},LeftWrist={'LeftHand','LeftWrist'},
RightShoulder={'RightUpperArm','RightShoulder'},RightElbow={'RightLowerArm',
'RightElbow'},RightWrist={'RightHand','RightWrist'},LeftHip={'LeftUpperLeg',
'LeftHip'},LeftKnee={'LeftLowerLeg','LeftKnee'},LeftAnkle={'LeftFoot',
'LeftAnkle'},RightHip={'RightUpperLeg','RightHip'},RightKnee={'RightLowerLeg',
'RightKnee'},RightAnkle={'RightFoot','RightAnkle'}}local aH={{'Head','Neck'},{
'Neck','Waist'},{'Neck','LeftShoulder'},{'LeftShoulder','LeftElbow'},{
'LeftElbow','LeftWrist'},{'LeftWrist','LeftHand'},{'Neck','RightShoulder'},{
'RightShoulder','RightElbow'},{'RightElbow','RightWrist'},{'RightWrist',
'RightHand'},{'Waist','LeftHip'},{'LeftHip','LeftKnee'},{'LeftKnee','LeftAnkle'}
,{'LeftAnkle','LeftFoot'},{'Waist','RightHip'},{'RightHip','RightKnee'},{
'RightKnee','RightAnkle'},{'RightAnkle','RightFoot'}}local aI={Head='Head',
LeftHand='LeftHand',RightHand='RightHand',LeftFoot='LeftFoot',RightFoot=
'RightFoot'}return function(aJ)local aK pcall(function()aK=ag.Interface.Inspect
end)local aL=ac if typeof(gethui)=='function'then pcall(function()aL=gethui()end
)end local aM={}local aN={}local aO=af(ai,ad.OnCleanup,1)if not aO.Ready then
warn
[[[Onyx] zombie ESP: this executor cannot draw, only the highlight and alerts will work]]
end local aP=function(aP,aQ)if aQ<aP.NextName then return aP.KnownName end aP.
NextName=aQ+ar aP.KnownName='Infected'if aK and aK.GetKnownName then local aR,aT
=pcall(aK.GetKnownName,aK,aP.Model)if aR and type(aT)=='string'then aP.KnownName
=aT end end return aP.KnownName end local aQ=function(aQ,aR,aT)local aV=aQ.
States if aT>=aQ.NextStates then aQ.NextStates=aT+ar local aX=aQ.Model:
FindFirstChild'Animator'for aY,aZ in aD do local a_=aX and aX:FindFirstChild(aZ)
aV[aZ]=if a_ and a_:IsA'ValueBase'then a_ else nil end end local aX=aV[aR]return
if aX then(aX).Value else nil end local aR=function(aR)if aR.ChamsShown then for
aT,aV in aR.Chams do aV.Visible=false end aR.ChamsShown=false end end local aT=
function(aT)for aV,aX in aT.Chams do pcall(function()aX:Destroy()end)end table.
clear(aT.Chams)aT.ChamsShown=false aT.ChamsFor=nil aT.ChamState=nil end local aV
=function(aV)for aX,aY in aV.Connections do aY:Disconnect()end aT(aV)aN[aV.Model
]=nil aV.Gone=true end local aX=function(aX,aY)if aX.ChamsFor~=aX.Parts then aT(
aX)aX.ChamsFor=aX.Parts for aZ,a_ in aX.Parts do local a0=Instance.new
'BoxHandleAdornment'a0.Adornee=a_ a0.ZIndex=5 a0.AlwaysOnTop=aY.ChamsWalls a0.
Visible=false a0.Parent=aL aX.Chams[a_]=a0 end end local aZ=aY.HighlightColor
local a_=1-aY.HighlightOpacity*0.5 local a0=aX.ChamState if not a0 then a0={
Sizes={},NextSize=0}aX.ChamState=a0 end local a1=os.clock()local a2=a1>=a0.
NextSize if a2 then a0.NextSize=a1+0.25 end if a0.Walls~=aY.ChamsWalls then a0.
Walls=aY.ChamsWalls for a3,a4 in aX.Chams do a4.AlwaysOnTop=aY.ChamsWalls end
end local a3=a0.Color~=aZ local a4=a0.Transparency==nil or math.abs(a0.
Transparency-a_)>0.004 local a5=not aX.ChamsShown local a6=ag.HitboxRealSizes if
not(a2 or a3 or a4 or a5)then return end for a7,a8 in aX.Chams do if a2 then
local a9=((a6 and a6[a7])or a7.Size)*an if a0.Sizes[a7]~=a9 then a0.Sizes[a7]=a9
a8.Size=a9 end end if a3 then a8.Color3=aZ end if a4 then a8.Transparency=a_ end
if a5 then a8.Visible=true end end a0.Color=aZ if a4 then a0.Transparency=a_ end
aX.ChamsShown=true end local aY=function(aY)local aZ=aY.Model local a_,a0={},{}
for a1,a2 in aF do local a3=aZ:FindFirstChild(a2)if a3 and a3:IsA'BasePart'then
table.insert(a_,a3)a0[a2]=a3 end end local a1={}for a2,a3 in aG do local a4=a0[
a3[1] ]local a5=a4 and a4:FindFirstChild(a3[2])if a5 and a5:IsA'Motor6D'then a1[
a2]=a5 end end local a2=aY.Parts local a3=a2~=nil and#a2==#a_ if a3 then for a4,
a5 in a_ do if a2[a4]~=a5 then a3=false break end end end aY.Parts=if a3 then a2
else a_ aY.Named=a0 aY.Motors=a1 aY.Root=aZ:FindFirstChild'HumanoidRootPart'or
aZ.PrimaryPart or a_[1]aY.Dirty=#a_<#aF aY.NextRebuild=os.clock()+am end local
aZ=function(aZ)local a_=aN[aZ]if a_ then return a_ end a_={Model=aZ,Type=ah.Of(
aZ.Name),Parts={},Named={},Motors={},Chams={},ChamsShown=false,Connections={},
Dirty=true,NextRebuild=0,Distance=0,Skip=0,States={},NextStates=0,NextName=0,
Halves={},Frames={},NextMeasure=0,JointLimbs={},JointOffsets={},NextJoints=0}
local a0=function()a_.Dirty=true a_.NextRebuild=0 end table.insert(a_.
Connections,aZ.ChildAdded:Connect(a0))table.insert(a_.Connections,aZ.
ChildRemoved:Connect(a0))aN[aZ]=a_ return a_ end local a_=function(a_)for a0,a1
in a_:GetChildren()do if a1:IsA'Model'then aM[a1]=true end end ae.Connection(a_.
ChildAdded:Connect(function(a0)if a0:IsA'Model'then aM[a0]=true end end))ae.
Connection(a_.ChildRemoved:Connect(function(a0)aM[a0]=nil local a1=aN[a0]if a1
then aV(a1)end end))end ae.NewThread(function()local a0=workspace:WaitForChild(
'Zombies',30)if a0 then a_(a0)end end)local a0=CFrame.identity local a1,a2,a3=0,
0,1 local a4,a5,a6,a7=1,1,1,1 local a8=function(a8)local a9=-a8.Z return Vector2
.new(a1+a8.X/a9*a3,a2-a8.Y/a9*a3)end local a9=function(a9,b)local ba,bb=-a9.Z,-b
.Z if ba<=ak and bb<=ak then return nil,nil end if ba<=ak then a9=a9:Lerp(b,(ak-
ba)/(bb-ba))elseif bb<=ak then b=b:Lerp(a9,(ak-bb)/(ba-bb))end return a8(a9),a8(
b)end local b=function(b)local ba=-b.Z if ba<-al then return false end return
math.abs(b.X)<=ba*a4+al*a6 and math.abs(b.Y)<=ba*a5+al*a7 end local ba=function(
ba,bb)local bc=ag.HitboxRealSizes for bd,be in ba.Parts do ba.Halves[bd]=((bc
and bc[be])or be.Size)*0.5 end ba.MeasuredFor=ba.Parts ba.NextMeasure=bb+aq*(
0.75+math.random()*0.5)end local bb=function(bb,bc)if bb.MeasuredFor~=bb.Parts
or bc>=bb.NextMeasure then ba(bb,bc)end local bd,be=bb.Halves,bb.Frames local bf
,bg,bh,bi=math.huge,math.huge,-math.huge,-math.huge for bj,bk in bb.Parts do
local bl=a0*bk.CFrame be[bj]=bl local bm=bl.Position local bn=bd[bj]local bo,bp,
bq=bl.XVector*bn.X,bl.YVector*bn.Y,bl.ZVector*bn.Z for br=1,4 do local bs=if br
<=2 then bm+bo else bm-bo bs=if br%2==1 then bs+bp else bs-bp local bt,bu=bs+bq,
bs-bq local bv,bw=-bt.Z,-bu.Z if bv<=ak or bw<=ak then return nil end local bx,
by=bt.X/bv,bu.X/bw if bx>by then bx,by=by,bx end if bx<bf then bf=bx end if by>
bh then bh=by end local bz,bA=bt.Y/bv,bu.Y/bw if bz>bA then bz,bA=bA,bz end if
bz<bg then bg=bz end if bA>bi then bi=bA end end end if bf==math.huge then
return nil end return a1+bf*a3,a2-bi*a3,a1+bh*a3,a2-bg*a3 end local bc=function(
bc)local bd=ai[bc]return bd.Color.Value,1-bd.Color.Alpha end local bd=function(
bd,be)local bf,bg=bd.JointLimbs,bd.JointOffsets table.clear(bf)for bh,bi in aG
do local bj=bd.Motors[bh]local bk=bj and bj.Part1 local bl=bk and table.find(bd.
Parts,bk)if bl then bf[bh],bg[bh]=bl,bj.C1.Position else bf[bh],bg[bh]=table.
find(bd.Parts,bd.Named[bi[1] ]),Vector3.zero end end for bh,bi in aI do bf[bh],
bg[bh]=table.find(bd.Parts,bd.Named[bi]),Vector3.zero end bd.JointsFor=bd.Parts
bd.NextJoints=be+aq*(0.75+math.random()*0.5)end local be,bf={},{}local bg={}
local bh=60 local bi=function(bi,bj,bk,bl,bm)if bi.JointsFor~=bi.Parts or bj>=bi
.NextJoints then bd(bi,bj)end table.clear(be)table.clear(bf)local bn=0 for bo,bp
in bi.JointLimbs do local bq=bi.Frames[bp]*bi.JointOffsets[bo]be[bo]=bq if-bq.Z>
ak then bf[bo]=a8(bq)end end for bo,bp in aH do local bq,br=bp[1],bp[2]local bs,
bt=bf[bq],bf[br]if not(bs and bt)then bs=nil if be[bq]and be[br]then bs,bt=a9(be
[bq],be[br])end end if bs then bg[bn+1],bg[bn+2]=bs,bt bn+=2 end end aO.Lines(bg
,bn,bk,bl,bm)end local bj={Name='Top',Distance='Bottom',Item='Bottom',Flags=
'Right'}local bk={Top={},Bottom={},Left={},Right={}}local bl,bm={},0 local bn=
function()bm=0 for bn,bo in bk do table.clear(bo)end end local bo=function(bo,bp
,bq,br,bs,bt)bm+=1 local bu=bl[bm]if not bu then bu={}bl[bm]=bu end bu[1],bu[2],
bu[3],bu[4],bu[5]=bp,bq,br,bs or aO.TextSize,bt table.insert(bk[bo],bu)end local
bp=function(bp,bq,...)bo(bp[bq]or bj[bq],...)end local bq=function(bq)local br=
math.round(bq.Distance)if bq.Studs~=br then bq.Studs,bq.StudsText=br,string.
format('%d studs',br)end return bq.StudsText end local br=function(br,bs,bt)
local bu,bv,bw,bx=bb(br,bt)if not bu or bw<0 or bu>a1*2 or bx<0 or bv>a2*2 then
return end bu,bv=math.floor(bu)-1,math.floor(bv)-1 bw,bx=math.ceil(bw)+1,math.
ceil(bx)+1 local by=(bu+bw)/2 aO.Body(br)local bz=aE[br.Type.Tags[1] ]local bA=
aO.Fade(br.Distance,bs.MaxDistance)if bs.Boxes then aO.Box(bu,bv,bw,bx,bs.
BoxColor,bs.BoxOpacity*bA,bs.BoxStyle,bs.BoxFill)end if bs.Skeleton then bi(br,
bt,bs.SkeletonColor,bs.SkeletonOpacity*bA,bx-bv<bh)end local bB=bs.Layout bn()if
bs.Names then bp(bB,'Name',aP(br,bt),bz or bs.NameColor,bs.NameOpacity*bA,nil,
'Name')end if bs.Distance then bp(bB,'Distance',bq(br),az,bA,nil,'Info')end if
bs.Type then local bC=br.Type.Label if aQ(br,'Buried',bt)==true then bC..=
' (buried)'end bp(bB,'Item',bC,bz or ax,bA,nil,'Info')end local bC=bs.Chase and
aC[aQ(br,'AgroState',bt)]if bC then bp(bB,'Flags',bC[1],bC[2],bA,math.max(aO.
TextSize-3,11),'Flag')end for bD,bE in bk do if#bE>0 then aO.Side(bD,bE,bu,bv,bw
,bx,0)end end end local bs={}local bt=0 local bu=-math.huge local bv=function(bv
,bw)table.clear(bs)local bx=#bv local by=table.create(bx,0)for bz=1,bx do by[bz]
=bz end local bz=function(bz)while by[bz]~=bz do by[bz]=by[by[bz] ]bz=by[bz]end
return bz end local bA=av*av for bB=1,bx-1 do local bC=bv[bB]local bD,bE=bC.
Position,bC.Distance+av+0.01 for bF=bB+1,bx do local bG=bv[bF]if bG.Distance>bE
then break end local bH=bG.Position-bD if bH:Dot(bH)<=bA then local bI,bJ=bz(bB)
,bz(bF)if bI~=bJ then by[bI]=bJ end end end end local bB={}for bC,bD in bv do
local bE=bz(bC)local bF=bB[bE]if not bF then bF={}bB[bE]=bF end table.insert(bF,
bD)end for bC,bD in bB do if#bD>=bw then table.insert(bs,bD)end end end local bw
=function(bw,bx)aO.Body()local by,bz=math.huge,0 for bA,bB in bs do local bC,bD=
Vector3.zero,0 for bE,bF in bB do local bG=bF.Root if bG and bG.Parent then bC+=
bG.Position bD+=1 end end if bD>0 then local bE=bC/bD local bF=(bE-bx).Magnitude
if bF<by then by,bz=bF,bD end local bG=a0*(bE+Vector3.new(0,8,0))if-bG.Z>ak then
local bH=a8(bG)local bI=string.format('HORDE x%d   %d studs',bD,math.round(bF))
aO.Text(bI,bH,aA,1,aO.TextSize+2)end end end return by,bz end local bx={}local
by,bz={},{}local bA=false local bB=0 local bC,bD,bE=0,0 local bF=function(bF,bG,
bH)bF.LookedAt=bH if bF.Dirty and bH>=bF.NextRebuild then aY(bF)end local bI=bF.
Root if bI and#bF.Parts>0 then local bJ=bI.Position local bK=(bJ-bG).Magnitude
if bK>bx.MaxDistance then bF.Skip=bB+math.min(bK-bx.MaxDistance,at)elseif bI.
Parent and bF.Model.Parent then bF.Position,bF.Distance=bJ,bK table.insert(by,bF
)return end end aR(bF)end local bG=function()for bG=2,#by do local bH=by[bG]
local bI=bH.Distance local bJ=bG-1 while bJ>0 and by[bJ].Distance>bI do by[bJ+1]
=by[bJ]bJ-=1 end if bJ+1~=bG then by[bJ+1]=bH end end end ae.Connection(aa.
RenderStepped:Connect(function()local bH=ai['Visuals/Zombies/Enabled'].Value
local bI=ai['Visuals/Zombies/Highlight'].Value local bJ=ai[
'Visuals/Zombies/Horde'].Value local bK=ai['Visuals/Zombies/Special'].Value aO.
Begin()if not bH and not bI and not bJ and not bK then if not bA then for bL,bM
in aN do aT(bM)end table.clear(bs)table.clear(by)bA=true end return end bA=false
local bL=workspace.CurrentCamera if not bL then return end local bM=bL.
ViewportSize a0=bL.CFrame:Inverse()a1,a2=bM.X/2,bM.Y/2 a5=math.tan(math.rad(bL.
FieldOfView)/2)a4=a5*bM.X/math.max(bM.Y,1)a6,a7=math.sqrt(1+a4*a4),math.sqrt(1+
a5*a5)a3=a2/a5 bx.MaxDistance=ai['Visuals/Zombies/MaxDistance'].Value bx.
MaxCount=ai['Visuals/Zombies/MaxCount'].Value bx.Boxes=ai[
'Visuals/Zombies/Boxes'].Value bx.BoxColor,bx.BoxOpacity=bc
'Visuals/Zombies/Boxes'bx.BoxStyle=ai['Visuals/Zombies/BoxStyle'].Value bx.
BoxFill=ai['Visuals/Zombies/BoxFill'].Value bx.Names=ai['Visuals/Zombies/Names']
.Value bx.NameColor,bx.NameOpacity=bc'Visuals/Zombies/Names'bx.Skeleton=ai[
'Visuals/Zombies/Skeleton'].Value bx.SkeletonColor,bx.SkeletonOpacity=bc
'Visuals/Zombies/Skeleton'bx.HighlightColor,bx.HighlightOpacity=bc
'Visuals/Zombies/Highlight'bx.Type=ai['Visuals/Zombies/Type'].Value bx.Chase=ai[
'Visuals/Zombies/Chase'].Value bx.Distance=ai['Visuals/Zombies/Distance'].Value
bx.ChamsWalls=ai['Visuals/Zombies/ChamsWalls'].Value bx.Layout=ai[
'Visuals/Zombies/Layout'].Value local bN=aj.Character and aj.Character:
FindFirstChild'HumanoidRootPart'local bO=if bN then bN.Position else bL.CFrame.
Position local bP=os.clock()if bE then bB+=(bO-bE).Magnitude+(bP-bC)*as+math.
max(bx.MaxDistance-bD,0)end bE,bC,bD=bO,bP,bx.MaxDistance by,bz=bz,by table.
clear(by)for bQ,bR in bz do if not bR.Gone then bF(bR,bO,bP)end end for bQ in aM
do local bR=aZ(bQ)if bR.LookedAt~=bP and bB>=bR.Skip then bF(bR,bO,bP)end end
bG()if bK then for bQ,bR in by do if not bR.Announced and#bR.Type.Tags>0 then bR
.Announced=true ad.Notify{Text=string.format('%s zombie nearby: %s  |  %d studs'
,table.concat(bR.Type.Tags,', '),bR.Model.Name,math.round(bR.Distance)),Icon=
'info'}end end end if bJ then if bP>=bt then bt=bP+au local bQ=#bs>0 bv(by,ai[
'Visuals/Zombies/HordeSize'].Value)if not bQ and#bs>0 and bP-bu>=aw then bu=bP
local bR=0 for bS,bT in bs do bR=math.max(bR,#bT)end ad.Notify{Text=string.
format('Horde nearby: %d zombies close together',bR),Icon='info'}end end elseif#
bs>0 then table.clear(bs)end local bQ=0 for bR,bS in by do bS.Picked=bQ<bx.
MaxCount and ah.Passes(bS.Type)if bS.Picked then bQ+=1 end end for bR=#by,1,-1
do local bS=by[bR]if not bS.Picked then aR(bS)continue end local bT=b(a0*bS.
Position)if not bI then aR(bS)elseif bT then aX(bS,bx)end if bH and bT then br(
bS,bx,bP)end end if bJ then bw(bx,bO)end end))ad.OnCleanup(function()for bH,bI
in aN do aV(bI)end table.clear(aN)table.clear(aM)table.clear(bs)table.clear(by)
table.clear(bz)end)end end function a.P()local aa=game:GetService'RunService'
local ab=game:GetService'Players'local ac=game:GetService'CollectionService'
local ad=a.load'd'local ae=a.load'b'local af=a.load'y'local ag=a.load'M'local ah
=a.load'h'local ai=ad.Flags local aj=ab.LocalPlayer local ak=0.25 local al=250
local am=3 local an=5 local aq=80 local ar={Weapons=Color3.fromRGB(255,100,100),
Ammo=Color3.fromRGB(255,205,80),Attachments=Color3.fromRGB(90,210,255),Medical=
Color3.fromRGB(90,235,140),Food=Color3.fromRGB(255,150,70),Clothing=Color3.
fromRGB(185,140,255),Other=Color3.fromRGB(200,210,225)}local as={Rare=Color3.
fromRGB(255,225,90),Special=Color3.fromRGB(255,95,200),Legacy=Color3.fromRGB(255
,120,40),Event=Color3.fromRGB(70,235,215)}local at,au,av='Entity Loot Node',
'Entity Loot Group','Entity Deployable'local aw={Firearm='Weapons',Melee=
'Weapons',Explosive='Weapons',['Placed Explosive']='Weapons',Detonator='Weapons'
,Ammo='Ammo',Attachment='Attachments',Medical='Medical',Consumable='Food',
Backpack='Clothing'}local ax={Accessory=true,Belt=true,Bottom=true,Hat=true,Top=
true,Vest=true}local az={Rare='RareItem',Special='SpecialItem',Legacy=
'LegacyItem',Event='EventItem'}local aA=function()local aA={}local aC=ag(ai,ad.
OnCleanup,0)local aD=function(aD)aD=string.gsub(tostring(aD),'<[^>]->','')aD=
string.gsub(aD,'%s+',' ')return(string.match(aD,'^%s*(.-)%s*$'))end local aE=
function(aE,aF)local aG,aH,aI for aJ,aK in debug.getupvalues(aF)do if type(aK)==
'table'then aG=aK end end for aJ,aK in debug.getupvalues(aE)do if typeof(aK)==
'CFrame'then aH=aK elseif typeof(aK)=='Vector3'then aI=aK end end if not aG or
not aH or not aI then return end for aJ,aK in aG do local aL=aK:FindFirstChild
'TextLabel'local aM=aK.Position local aN=aH:PointToWorldSpace(Vector3.new(aM.X.
Scale*aI.X,0,aM.Y.Scale*aI.Z))if aL and not aA[aJ]then aA[aJ]={Name=aD(aL.Text),
Position=aN,Flat=true}end end end af.NewThread(function()local aF if not ae.
Upvalues then return end while not aF do for aG,aH in debug.getupvalues(ah.
Libraries.Network.Add)do if type(aH)=='table'and rawget(aH,'Add Map Marker')and
rawget(aH,'Remove Map Marker')then aF=aH break end end if not aF then task.wait(
2)end end local aG,aH=aF['Add Map Marker'],aF['Remove Map Marker']local aI=
function(aI,aJ,...)pcall(function()aA[aI]={Name=aD(aJ.MapText),Position=aJ.
WorldPosition,Flat=false}end)return aG(aI,aJ,...)end local aJ=function(aJ,...)aA
[aJ]=nil return aH(aJ,...)end aF['Add Map Marker'],aF['Remove Map Marker']=aI,aJ
ad.OnCleanup(function()if aF['Add Map Marker']==aI then aF['Add Map Marker']=aG
end if aF['Remove Map Marker']==aJ then aF['Remove Map Marker']=aH end end)local
aK,aL=pcall(aE,aG,aH)if not aK then warn(
'[Onyx] event finder: could not read the map: '..tostring(aL))end end)local aF=
function(aF,aG)local aH=aF.Position if aF.Flat then aH=Vector3.new(aH.X,aG.
CFrame.Position.Y,aH.Z)end local aI=aj.Character and aj.Character:FindFirstChild
'HumanoidRootPart'return aH,(aH-(if aI then aI.Position else aG.CFrame.Position)
).Magnitude end if aC.Ready then af.Connection(aa.RenderStepped:Connect(function
()aC.Clear()local aG=ai['World/Events/Markers']local aH=workspace.CurrentCamera
if not aG.Value or not aH or not next(aA)then return end aC.Begin()local aI,aJ=
aG.Color.Value,1-aG.Color.Alpha for aK,aL in aA do local aM,aN=aF(aL,aH)local aO
=aH:WorldToViewportPoint(aM)if aO.Z>0 then aC.Stack({{aL.Name,aI},{`{math.round(
aN)} st`,aI}},aO.X,aO.Y,aJ,true)end end end))end af.NewThread(function()while
true do task.wait(0.5)local aG=workspace.CurrentCamera if not ai[
'World/Events/List'].Value or not ad.EventCard or not aG then continue end local
aH={}for aI,aJ in aA do local aK,aL=aF(aJ,aG)table.insert(aH,{aJ.Name,`{math.
round(aL)} st`,nil,aL})end table.sort(aH,function(aI,aJ)return aI[4]<aJ[4]end)ad
.EventCard:Set(if#aH>0 then{Rows=aH}else nil)end end)end return function(aC)aA()
local aD=ah.Libraries.Entities local aE pcall(function()aE=ah.Configs.ItemData
end)local aF=function(aF)if not aF then return'Other'end if aF.SubType==
'Magazine'then return'Ammo'end if aF.EquipSlot and ax[aF.EquipSlot]then return
'Clothing'end return aw[aF.Type]or'Other'end local aG=function(aG,aH,aI)if not
aI then return aH end local aJ if aG then for aK,aL in az do if aG[aL]then aJ=aK
break end end end return(aJ and as[aJ])or ar[aF(aG)]or aH end local aH=function(
aH,aI,aJ)if not aJ[aF(aH)]then return false end local aK=false if aH then for aL
,aM in az do if aH[aM]then aK=true if aI[aL]then return true end end end end
return not aK and aI.Normal==true end local aI=function()local aI={}for aJ in
string.gmatch(string.lower(ai['World/Loot/Watchlist'].Value or''),'[^,]+')do
local aK=string.match(aJ,'^%s*(.-)%s*$')if aK~=''then table.insert(aI,aK)end end
return aI end local aJ=function(aJ,aK)if not aK[1]then return false end local aL
=string.lower(aJ)for aM,aN in aK do if string.find(aL,aN,1,true)then return true
end end return false end local aK={[at]={},[au]={},[av]={}}for aL,aM in aK do
local aN=function(aN)if aN:IsDescendantOf(workspace)then aM[aN]=aN:IsA'BasePart'
end end for aO,aP in ac:GetTagged(aL)do aN(aP)end af.Connection(ac:
GetInstanceAddedSignal(aL):Connect(aN))af.Connection(ac:
GetInstanceRemovedSignal(aL):Connect(function(aO)aM[aO]=nil end))end local aL=
function(aL)local aM=aD:Find(aL)if aM and not aM.Destroyed and aM.GetState then
return aM end return nil end local aM=function(aM)if aM:IsA'BasePart'then return
aM end if aM:IsA'Model'then return aM.PrimaryPart or aM:FindFirstChildWhichIsA(
'BasePart',true)end return nil end local aN=function(aN)local aO=aE and aE[aN]
return aO and aO.DisplayName or aN,aO end local aO={}pcall(function()for aP,aQ
in aE do if type(aQ)=='table'and type(aQ.DeployableModelName)=='string'and aQ.
DisplayName then aO[aQ.DeployableModelName]=aQ.DisplayName end end end)local aP,
aQ={},0 local aR={}local aT=function(aT,aV,aX,aY,aZ,a_,a0)aQ+=1 local a1=aP[aQ]
if not a1 then a1={}aP[aQ]=a1 end a1.Part,a1.Label,a1.Color,a1.Opacity,a1.
Distance,a1.Loot=aT,aV,aX,aY,aZ,a_ a1.Watched=a0==true end local aV=function(aV)
local aX=ai[aV]return aX.Color.Value,1-aX.Color.Alpha end local aX=function()aQ=
0 local aX=ai['World/Loot/Enabled'].Value local aY=aX and ai[
'World/Loot/Containers'].Value local aZ=aX and ai['World/Loot/Items'].Value
local a_=ai['World/Deployables'].Value local a0=ai['World/Loot/Alert'].Value
local a1=ai['World/Corpses'].Value if not(aY or aZ or a_ or a1 or a0)then return
end local a2=workspace.CurrentCamera local a3=aj.Character and aj.Character:
FindFirstChild'HumanoidRootPart'local a4=if a3 then a3.Position elseif a2 then
a2.CFrame.Position else nil if not a4 then return end local a5=ai[
'World/Loot/MaxDistance'].Value local a6=ai['World/Loot/AlertRange'].Value local
a7=ai['World/Loot/Rarity'].Value or{}local a8=ai['World/Loot/Category'].Value or
{}if aZ or a0 then local a9=math.max(if aZ then a5 else 0,if a0 then a6 else 0)
local b,ba=aV'World/Loot/Items'local bb=ai['World/Loot/CategoryColors'].Value
local bc=aI()local bd=ai['World/Loot/WatchColor'].Value local be,bf={},0 for bg,
bh in aK[at]do if not bh or(bg.Position-a4).Magnitude>a9+10 then continue end
local bi=aL(bg)local bj=bi and bi:GetState'DrawItems'if type(bj)~='table'then
continue end local bk=bi.LootModels or{}for bl,bm in bj do if type(bm)~='table'
or type(bm.Name)~='string'then continue end local bn=bk[bl]if bn and not bn.
Parent then continue end local bo=bn and bn.PrimaryPart or bg local bp=(bo.
Position-a4).Magnitude local bq,br=aN(bm.Name)local bs=aJ(bq,bc)if not bs and
not aH(br,a7,a8)then continue end if aZ and bp<=a5 then local bt=if bs then bd
else aG(br,b,bb)aT(bo,if bm.BagEmpty==true then bq..' (empty)'else bq,bt,ba,bp,
true,bs)end if a0 and bp<=a6 then local bt=tostring(bi.Id)..tostring(bl)if not
aR[bt]then aR[bt]=true if#be<am then table.insert(be,`{bq} nearby ({math.floor(
bp)} studs)`)else bf+=1 end end end end end for bg,bh in be do ad.Notify{Text=bh
,Icon='search'}end if bf>0 then ad.Notify{Text=`{bf} more items nearby`,Icon=
'search'}end end if aY then local a9,b=aV'World/Loot/Containers'for ba in aK[au]
do local bb=ba:IsA'Model'and ba.PrimaryPart if not bb then continue end local bc
=(bb.Position-a4).Magnitude local bd=bc<=a5 and aL(ba)if not bd then continue
end local be=bd.Interactable local bf=be and be.VicinityTitle or'Container'if bd
:GetState'Locked'==true then bf..=' (locked)'end aT(bb,bf,a9,b,bc,true)end end
if a_ then local a9,b=aV'World/Deployables'for ba in aK[av]do local bb=aM(ba)if
not bb then continue end local bc=(bb.Position-a4).Magnitude if bc<=a5 and aL(ba
)then aT(bb,aO[ba.Name]or(aN(ba.Name)),a9,b,bc)end end end local a9=a1 and
workspace:FindFirstChild'Corpses'if a9 then local b,ba=aV'World/Corpses'for bb,
bc in a9:GetChildren()do local bd=aM(bc)if not bd then continue end local be=(bd
.Position-a4).Magnitude if be<=a5 then aT(bd,if ab:FindFirstChild(bc.Name)then`{
bc.Name}'s body`else'Corpse',b,ba,be)end end end for b=aQ+1,#aP do aP[b].Part=
nil end local b=table.move(aP,1,aQ,1,{})table.sort(b,function(ba,bb)if ba.
Watched~=bb.Watched then return ba.Watched end return ba.Distance<bb.Distance
end)table.move(b,1,aQ,1,aP)end af.NewThread(function()while true do local aY,aZ=
pcall(aX)if not aY then aQ=0 warn('[Onyx] loot ESP:',aZ)end task.wait(ak)end end
)local aY=ag(ai,ad.OnCleanup,0)if not aY.Ready then warn
[[[Onyx] loot ESP: this executor cannot draw, nothing will be shown]]return end
ad.OnCleanup(function()aQ=0 table.clear(aP)end)local aZ={}local a_,a0={},0 local
a1=function(a1,a2,a3)a1.Used+=1 local a4=a1.Lines[a1.Used]if not a4 then a4={}a1
.Lines[a1.Used]=a4 end a4[1],a4[2]=a2,a3 end local a2=function(a2,a3,a4,a5,a6,a7
,a8)local a9 for b=1,a0 do local ba=a_[b]if math.abs(ba.X-a2)<aq and math.abs(ba
.Y-a3)<a8 then a9=ba break end end if not a9 then a0+=1 a9=a_[a0]if not a9 then
a9={Lines={}}a_[a0]=a9 end a9.X,a9.Y,a9.Used,a9.Extra,a9.Opacity=a2,a3,0,0,a7
end if a9.Used<an then local b=math.floor(a5)if a4.Studs~=b or a4.Named~=a4.
Label then a4.Studs,a4.Named,a4.Text=b,a4.Label,`{a4.Label} [{b}]`end a1(a9,a4.
Text,a6)else a9.Extra+=1 end end af.Connection(aa.RenderStepped:Connect(function
()aY.Clear()local a3=workspace.CurrentCamera if aQ==0 or not a3 then return end
aY.Begin()local a4=ai['World/Loot/Names'].Value local a5=ai[
'World/Loot/MaxDistance'].Value local a6=aj.Character and aj.Character:
FindFirstChild'HumanoidRootPart'local a7=if a6 then a6.Position else a3.CFrame.
Position local a8=a3.ViewportSize local a9=a3.CFrame:Inverse()local b,ba=a8.X/2,
a8.Y/2 local bb=ba/math.tan(math.rad(a3.FieldOfView)/2)local bc=0 for bd=1,aQ do
if bc>=al then break end local be=aP[bd]local bf=be.Part if not bf then continue
end local bg=bf.Position local bh=a9*bg local bi=-bh.Z if bi<=0.1 then continue
end local bj,bk=b+bh.X/bi*bb,ba-bh.Y/bi*bb if bj<0 or bj>a8.X or bk<0 or bk>a8.Y
then continue end if not bf:IsDescendantOf(workspace)then continue end bc+=1
local bl=aZ[bc]if not bl then bl={}aZ[bc]=bl end bl.Mark,bl.X,bl.Y=be,bj,bk bl.
Distance=(bg-a7).Magnitude bl.Opacity=be.Opacity*aY.Fade(bl.Distance,a5)end for
bd=bc,1,-1 do local be=aZ[bd]aY.Body(be.Mark)aY.Dot(be.X,be.Y,be.Mark.Color,be.
Opacity)end aY.Body()a0=0 for bd=1,bc do local be=aZ[bd]local bf=be.Mark if a4
or not bf.Loot then a2(be.X,be.Y,bf,be.Distance,bf.Color,be.Opacity,aY.TextSize*
2.5)end end for bd=a0,1,-1 do local be=a_[bd]if be.Extra>0 then a1(be,`+{be.
Extra} more`,Color3.fromRGB(210,210,210))end aY.Stack(be.Lines,be.X,be.Y-5,be.
Opacity,true,be.Used)end end))end end function a.Q()local aa=game:GetService
'RunService'local ab=game:GetService'Lighting'local ac=a.load'd'local ad=a.load
'b'local ae=a.load'y'local af=a.load'h'local ag=ac.Flags local ah=Color3.new(1,1
,1)return function(ai)local aj=af.Libraries.Lighting local ak=af.Libraries.
Cameras local al=af.Libraries.UserSettings local am={}local an=0 local aq=
function(aq,ar,as)local at=am[aq]if not at then at={}am[aq]=at end local au=aq[
ar]local av=at[ar]if not av then av={Original=au}at[ar]=av elseif au~=av.Written
then av.Original=au end if type(as)=='function'then as=as(av.Original)end if au
~=av.Written or as~=av.Asked then if au~=as then aq[ar]=as au=aq[ar]end av.
Written,av.Asked=au,as end av.Frame=an end local ar=function(ar,as,at)pcall(
function()if ar[as]==at.Written then ar[as]=at.Original end end)am[ar][as]=nil
if next(am[ar])==nil then am[ar]=nil end end local as=function()for as,at in am
do for au,av in at do if av.Frame~=an then ar(as,au,av)end end end end local at=
function()for at,au in am do for av,aw in au do ar(at,av,aw)end end end local au
=function(au)aq(au,'Enabled',false)end local av={BlurEffect='World/NoBlur',
DepthOfFieldEffect='World/NoBlur',BloomEffect='World/NoBloom',SunRaysEffect=
'World/NoSunRays'}local aw={'WaterBlur','UnderWater'}local ax={'FP Camera FoV',
'TP Camera FoV'}local az={}local aA=function()az[1],az[2]=ab,workspace.
CurrentCamera for aA=1,2 do local aC=az[aA]if aC then for aD,aE in aC:
GetChildren()do local aF=av[aE.ClassName]if aF and ag[aF].Value then au(aE)end
end end end end local aC local aD=function()local aD,aE,aF=pcall(function()
return debug.getupvalue(aj.SetMode,1),debug.getupvalue(aj.SetMode,2)end)if aD
and(aE==nil or type(aE)=='number')and(aF==nil or type(aF)=='string')then return
true,aE,aF end return false end local aE=function()local aE,aF,aG=aD()local aH=
ag['World/CustomTime'].Value and(ag['World/TimeOfDay'].Value*60)%1440 or nil if
not aE or aG~=nil then aC=nil return end if aH and aF~=aH then aj:SetMode(nil,aH
)aC=aH elseif not aH and aC and aF==aC then aj:SetMode(nil,nil)aC=nil end end
local aF=function()local aF=ak:GetCamera'Character'if not aF then return end
local aG,aH local aI,aJ=pcall(debug.getupvalue,aF.GetAnimationSpringValue,1)if
aI and type(aJ)=='table'and type(aJ.SnapTo)=='function'then aG=aJ end local aK,
aL=pcall(debug.getupvalues,aF.Flinch)if aK then for aM,aN in aL do if type(aN)==
'table'and typeof(rawget(aN,'p'))=='Vector3'and typeof(rawget(aN,'v'))==
'Vector3'then aH=aN end end end return aG,aH end local aG,aH aa:
BindToRenderStep('Onyx No Shake',9,function()local aI,aJ=ag['World/NoShake'].
Value,ag['Misc/Actions/NoFlinch'].Value if not aI and not aJ then return end if
not aG or not aH then aG,aH=aF()end if aG and aI then aG:SnapTo()end if aH then
aH.p=Vector3.zero aH.v=Vector3.zero end end)local aI=false ae.NewThread(function
()while true do local aJ=ag['Visuals/Players/Map'].Value if aJ~=aI then local aK
,aL=pcall(function()local aK=af.Interface.Map if aJ then aK:EnableGodview()else
aK:DisableGodview()end end)if aK then aI=aJ else warn('[Onyx] players on map: '
..tostring(aL))task.wait(5)end end task.wait(0.5)end end)ac.OnCleanup(function()
if aI then pcall(function()af.Interface.Map:DisableGodview()end)end end)local aJ
={'World/Fullbright','World/NoShadows','World/CustomTime','World/NoFog',
'World/Fog/Custom','World/SkyColor','World/NoClouds','World/Clouds/Custom',
'World/NoSunMoon','World/ColorTint','World/NoBlur','World/NoBloom',
'World/NoSunRays','World/NoWater','World/NoDamageFlash','World/FOV/Enabled'}
local aK={'World/Exposure','World/Brightness','World/Contrast',
'World/Saturation'}local aL=function()for aL,aM in aJ do if ag[aM].Value then
return true end end for aL,aM in aK do if ag[aM].Value~=0 then return true end
end return false end local aM,aN,aO,aP,aQ=0,0,0,0,0 local aR,aT=ah local aV=
function(aV)return aV:Lerp(aR,aM)end local aX=function(aX)return math.max(aX,2*
aM)end local aY=function(aY)return aY+(math.max(aY,0)-aY)*aM+aN end local aZ=
function(aZ)return aZ+(math.max(aZ,0)-aZ)*aM+aO end local a_=function(a_)return
a_+(math.min(a_,0)-a_)*aM+aP end local a0=function(a0)return if aT.Value then aT
.Color.Value else a0:Lerp(ah,aM)end local a1=function(a1)return math.clamp(a1+aQ
,-1,1)end local a2=function(a2)local a3=ag['World/Fullbright']aM=if a3.Value
then ag['World/Fullbright/Strength'].Value/100 else 0 aN=ag['World/Exposure'].
Value if a3.Value then aR=a3.Color.Value aq(ab,'Ambient',aV)aq(ab,
'OutdoorAmbient',aV)aq(ab,'Brightness',aX)end if a3.Value or aN~=0 then aq(ab,
'ExposureCompensation',aY)end if not a2 then return end aO=ag['World/Brightness'
].Value aP=ag['World/Contrast'].Value aQ=ag['World/Saturation'].Value aT=ag[
'World/ColorTint']if a3.Value or aO~=0 then aq(a2,'Brightness',aZ)end if a3.
Value or aP~=0 then aq(a2,'Contrast',a_)end if a3.Value or aT.Value then aq(a2,
'TintColor',a0)end if aQ~=0 then aq(a2,'Saturation',a1)end end local a3=function
()local a3=ab:FindFirstChildOfClass'Atmosphere'local a4=ag['World/NoFog'].Value
if a4 then aq(ab,'FogEnd',1e6)aq(ab,'FogStart',1e6)end if a3 then if a4 then aq(
a3,'Density',0)aq(a3,'Haze',0)elseif ag['World/Fog/Custom'].Value then aq(a3,
'Density',ag['World/Fog/Density'].Value/100)aq(a3,'Haze',ag['World/Fog/Haze'].
Value)end local a5=ag['World/SkyColor']if a5.Value then aq(a3,'Color',a5.Color.
Value)aq(a3,'Decay',a5.Color.Value)end end local a5=workspace.Terrain:
FindFirstChildOfClass'Clouds'if a5 then local a6=ag['World/Clouds/Custom']if ag[
'World/NoClouds'].Value then aq(a5,'Enabled',false)elseif a6.Value then aq(a5,
'Enabled',true)aq(a5,'Cover',ag['World/Clouds/Cover'].Value/100)aq(a5,'Density',
ag['World/Clouds/Density'].Value/100)aq(a5,'Color',a6.Color.Value)end end if ag[
'World/NoSunMoon'].Value then local a6=ab:FindFirstChildOfClass'Sky'if a6 then
aq(a6,'CelestialBodiesShown',false)end end end local a4={ColorCorrectionEffect={
ColorCorrection=true,ColorCorrectionEffect=true},BlurEffect={Blur=true,
BlurEffect=true}}local a5=function(a5)for a6,a7 in ab:GetChildren()do local a8=
a4[a7.ClassName]if a8 and a8[a7.Name]and a7~=a5 then au(a7)end end end aa:
BindToRenderStep('Onyx Lighting',Enum.RenderPriority.Last.Value,function()if
next(am)==nil and not aC and not aL()then return end an+=1 if aC or ag[
'World/CustomTime'].Value then pcall(aE)end local a6=ab:FindFirstChild
'ColorCorrection'a2(a6)a3()if ag['World/NoShadows'].Value then aq(ab,
'GlobalShadows',false)end if ag['World/CustomTime'].Value and aC then aq(ab,
'ClockTime',aC/60)end if ag['World/NoBlur'].Value or ag['World/NoBloom'].Value
or ag['World/NoSunRays'].Value then aA()end if ag['World/NoDamageFlash'].Value
then a5(a6)end if ag['World/NoWater'].Value then for a7,a8 in aw do local a9=ab:
FindFirstChild(a8)if a9 and a9:IsA'PostEffect'then au(a9)end end end if ag[
'World/FOV/Enabled'].Value then local a7=ag['World/FOV/Amount'].Value for a8,a9
in ax do local b=al:GetSettingConfig(a9)if type(b)=='table'and type(b.Value)==
'number'then aq(b,'Value',a7)end end end as()end)local a6=1 local a7 local a8,a9
local b local ba=function()local ba=ak:GetCamera'Character'if not ba or ak:
GetCurrent()~=ba then return nil end if ba.Step~=a9 then a9,a8=ba.Step,nil for
bb,bc in ad.GetUpvalues(ba.Step)do if type(bc)=='table'and type(rawget(bc,
'Pitch'))=='number'and type(rawget(bc,'Yaw'))=='number'then a8=bc break end end
end return a8,ba end local bb=function(bb,bc)local bd,be=pcall(function()local
bd=(al:GetSetting'Camera Aim Sensitivity'or 75)/100 local be=if bb.FirstPerson
then al:GetSetting'FP Camera FoV'or 75 else al:GetSetting'TP Camera FoV'or 70
local bf=math.clamp(math.tan(math.rad(bc)/2)/math.tan(math.rad(be)/2),0,1)local
bg=math.clamp((a6-1)*2,0,1)return(1-(1-bd)*bg)*bf end)return if bd then be else
1/a6 end aa:BindToRenderStep('Onyx Zoom Restore',Enum.RenderPriority.First.Value
,function()if b then local bc=b b=nil local bd=ba()if bd==bc[1]then local be,bf=
bd.Yaw-bc[2],bd.Pitch-bc[3]if(be~=0 or bf~=0)and math.abs(be)<1 and math.abs(bf)
<1 then bd.Yaw=bc[2]+be*bc[4]bd.Pitch=bc[3]+bf*bc[4]end end end if a7 then a7.
Camera.FieldOfView=a7.FieldOfView a7=nil af.ZoomReal=nil end end)aa:
BindToRenderStep('Onyx Zoom',Enum.RenderPriority.Last.Value,function(bc)local bd
=if ag['World/Zoom/Enabled'].Value and not af.SpectateTarget then ag[
'World/Zoom/Amount'].Value else 1 a6+=(bd-a6)*(1-math.exp(-14*bc))if ag[
'World/Zoom/Transition'].Value=='Instant'or math.abs(bd-a6)<0.005 then a6=bd end
local be=bd>1 local bf=workspace.CurrentCamera if a6>1.001 and bf then a7={
Camera=bf,FieldOfView=bf.FieldOfView}af.ZoomReal=bf.FieldOfView bf.FieldOfView=
math.deg(2*math.atan(math.tan(math.rad(bf.FieldOfView)/2)/a6))local bg=af.
Classes.Players.get()local bh=bg and bg.Character local bi=bh and(bh.Zooming or(
bh.BinocularsEnabled or'')~='')if be and not bi then local bj,bk=ba()if bj then
b={bj,bj.Yaw,bj.Pitch,bb(bk,bf.FieldOfView)}end end end end)ac.OnCleanup(
function()aa:UnbindFromRenderStep'Onyx Zoom Restore'aa:UnbindFromRenderStep
'Onyx Zoom'if a7 then a7.Camera.FieldOfView=a7.FieldOfView a7=nil end b=nil af.
ZoomReal=nil end)ac.OnCleanup(function()aa:UnbindFromRenderStep'Onyx Lighting'aa
:UnbindFromRenderStep'Onyx No Shake'at()local bc,bd,be=aD()if aC and bc and be==
nil and bd==aC then pcall(aj.SetMode,aj,nil,nil)end aC=nil end)end end function
a.R()local aa=game:GetService'RunService'local ab=a.load'd'local ac=a.load'h'
local ad=a.load'r'local ae=ab.Flags local af='Onyx Cosmetics'local ag=0.9995
local ah={'Head','LowerTorso','UpperTorso','RightUpperArm','RightLowerArm',
'RightHand','LeftUpperArm','LeftLowerArm','LeftHand','RightUpperLeg',
'RightLowerLeg','RightFoot','LeftUpperLeg','LeftLowerLeg','LeftFoot'}return
function(ai)local aj={Body={},Gun={},Hidden={},Outfit={}}local ak=function(ak,al
)local am=ak[al]local an=al.Transparency if not am then local aq=if ak==aj.
Outfit or ak==aj.Hidden then aj.Body[al]else nil am={Transparency=if aq then aq.
Transparency else an}if ak~=aj.Hidden and ak~=aj.Outfit and al:IsA'BasePart'then
am.Color,am.Material=al.Color,al.Material end ak[al]=am am.Gone=al.Destroying:
Connect(function()ak[al]=nil if am.Mesh then ad.Bared[am.Mesh]=nil end end)
elseif an~=am.Wrote then am.Transparency=an end return am,an end local al=
function(al)local am=al.Mesh if am and ad.Bared[am]then am.TextureId=ad.Bared[am
]ad.Bared[am]=nil end al.Mesh=nil end local am=function(am,an,aq)am[an]=nil aq.
Gone:Disconnect()al(aq)if an.Parent then pcall(function()if aq.Shown or an.
Transparency==aq.Wrote then an.Transparency=aq.Transparency end if aq.Color then
an.Color,an.Material=aq.Color,aq.Material end if aq.TextureID then an.TextureID=
aq.TextureID end if aq.Removed then for ar,as in aq.Removed do as.Parent=an end
end end)end end local an=function(an)for aq,ar in an do am(an,aq,ar)end end
local aq=function(aq,ar,as,at,au,av)local aw=aj.Outfit[ar]if(not aq[ar]and not
ar.Parent)or(aw and not aw.Shown)then return end local ax,az=ak(aq,ar)if ax.
Transparency>=0.99 then ax.Wrote=nil return end if ar.Color~=as then ar.Color=as
end if ar.Material~=at then ar.Material=at end local aA=math.max(ax.Transparency
,au)if az~=ax.Wrote or aA~=ax.Asked then ar.Transparency=aA ax.Wrote,ax.Asked=ar
.Transparency,aA end if not av and ax.Plain then ax.Plain=nil pcall(function()if
ax.TextureID then ar.TextureID=ax.TextureID end for aC,aD in ax.Removed or{}do
aD.Parent=ar end al(ax)end)ax.TextureID,ax.Removed=nil,nil end if av and not ax.
Plain and not ar:IsA'MeshPart'then ax.Plain,ax.Mesh=true,ar:
FindFirstChildOfClass'SpecialMesh'elseif av and not ax.Plain then ax.Plain,ax.
Removed=true,{}if ar.TextureID~=''then ax.TextureID=ar.TextureID pcall(function(
)ar.TextureID=''end)end for aC,aD in ar:GetChildren()do if aD:IsA
'SurfaceAppearance'then table.insert(ax.Removed,aD)aD.Parent=nil end end end
local aC=ax.Mesh if aC and aC.TextureId~=''then if not aC:GetAttribute
'OriginalTextureId'then aC:SetAttribute('OriginalTextureId',aC.TextureId)end ad.
Bared[aC]=aC.TextureId aC.TextureId=''end end local ar=function(ar,as,at)local
au=aj.Gun[ar]if not au and not ar.Parent then return end local av=au and au.
Wrote local aw,ax=ak(aj.Gun,ar)if ax~=av then local az=aj.Gun[ar.Parent]if az
and ax==az.Wrote then aw.Transparency=az.Transparency end end if aw.Transparency
>=0.99 then aw.Wrote=nil return end local az=if at then ag else math.max(aw.
Transparency,as)if ax~=aw.Wrote or az~=aw.Asked then ar.Transparency=az aw.Wrote
,aw.Asked=ar.Transparency,az end end local as=function(as,at,au)local av,aw=ak(
at or aj.Hidden,as)if aw~=av.Wrote then as.Transparency=au or 1 av.Wrote=as.
Transparency end end local at={}local au=function(au)local av=at[au]if av and av
.Added then av.Added:Disconnect()av.Removing:Disconnect()end at[au]=nil end
local av=function(av,aw)local ax=at[av]if not ax or ax.Folder~=aw or ax.Dirty
then au(av)ax={Folder=aw,Items={},Parts={},Textures={},Dirty=false}at[av]=ax if
aw then local az=function(az)if az:IsA'BasePart'or az:IsA'Decal'then ax.Dirty=
true end end for aA,aC in aw:GetDescendants()do if aC:IsA'BasePart'then table.
insert(ax.Items,aC)table.insert(ax.Parts,aC)elseif aC:IsA'Decal'then table.
insert(ax.Items,aC)if aC:IsA'Texture'then table.insert(ax.Textures,aC)end end
end ax.Added=aw.DescendantAdded:Connect(az)ax.Removing=aw.DescendantRemoving:
Connect(az)end end return ax.Items,ax.Parts,ax.Textures end local aw local ax,az
local aA=function()if aw then aw.Folder:Destroy()aw=nil end end local aC=
10596556692 local aD=180 local aE={}local aF={}local aG=400 local aH=function(aH
)if aF[aH]then return end aF[aH]=true task.spawn(function()local aI,aJ=pcall(
function()return game:GetObjects('rbxassetid://'..aH)end)if not aI or type(aJ)~=
'table'then aI,aJ=pcall(function()return{game:GetService'InsertService':
LoadAsset(aH)}end)end local aK=Instance.new'Model'local aL=0 if aI and type(aJ)
=='table'then for aM,aN in aJ do for aO,aP in aN:GetDescendants()do if aP:IsA
'LuaSourceContainer'then aP:Destroy()end end local aO=aN:GetDescendants()table.
insert(aO,aN)for aP,aQ in aO do if aQ:IsA'BasePart'and aQ.Name~=
'HumanoidRootPart'and aQ.Transparency<0.99 and aL<aG then local aR=aQ:Clone()aR:
ClearAllChildren()for aT,aV in aQ:GetChildren()do if aV:IsA'SpecialMesh'or aV:
IsA'SurfaceAppearance'or aV:IsA'Texture'or aV:IsA'Decal'then aV:Clone().Parent=
aR end end aR.Parent=aK aL+=1 end end pcall(function()aN:Destroy()end)end end if
aL==0 then aE[aH]=false warn(`[Onyx] costume: asset {aH} gave no parts`)aK:
Destroy()else local aM,aN=aK:GetBoundingBox()local aO local aP local aQ=0 for aR
,aT in aK:GetChildren()do for aV,aX in aT:GetChildren()do if aX:IsA'Decal'then
local aY=string.lower(aX.Name)local aZ=if aY=='face'then 3 elseif string.lower(
aT.Name)=='head'and aX.Face==Enum.NormalId.Front then 2 else 0 if aZ>aQ then
local a_=aM:VectorToObjectSpace(aT.CFrame:VectorToWorldSpace(Vector3.
FromNormalId(aX.Face)))a_=Vector3.new(a_.X,0,a_.Z)if a_.Magnitude>0.5 then aQ,aO
,aP=aZ,a_.Unit,aT end end end end end if not aP then local aR=-math.huge for aT,
aV in aK:GetChildren()do local aX=aM:ToObjectSpace(aV.CFrame).Position.Y if aV:
IsA'BasePart'and aX>aR then aR,aP=aX,aV end end end if aP then aP:SetAttribute(
'OnyxFace',true)end aE[aH]={Model=aK,Frame=aM,Size=aN,Count=aL,Id=aH,Facing=aO}
end end)end local aI={LeftUpperArm=true,LeftLowerArm=true,LeftHand=true,
RightUpperArm=true,RightLowerArm=true,RightHand=true,LeftUpperLeg=true,
LeftLowerLeg=true,LeftFoot=true,RightUpperLeg=true,RightLowerLeg=true,RightFoot=
true}local aJ=function(aJ,aK)local aL=aE[aC]if aL==nil then aH(aC)return nil,
'loading',true elseif not aL then return nil,'the model would not load'end for
aM,aN in{'UpperTorso','LowerTorso','Head','LeftFoot','RightFoot'}do if not aK[aN
]then return nil,'the character has no '..aN end end local aM,aN,aO=aK.
UpperTorso,aK.LowerTorso,aK.Head local aP=Instance.new'Folder'aP.Name=
'Onyx Costume'local aQ={For=aJ,Folder=aP,Parts={}}local aR=function(aR)return aM
.CFrame:PointToObjectSpace(aR)end local aT=math.huge for aV,aX in{aK.LeftFoot,aK
.RightFoot}do aT=math.min(aT,aR(aX.Position-aX.CFrame.UpVector*(aX.Size.Y/2)).Y)
end local aV=aR(aO.Position+aO.CFrame.UpVector*(aO.Size.Y/2)).Y local aX=(aV-aT)
*ae['Cosmetics/Steve/Size'].Value/math.max(aL.Size.Y,0.01)local aY=CFrame.new(
aR(aN.Position).X,(aV+aT)/2+ae['Cosmetics/Steve/Height'].Value,aR(aN.Position).Z
)local aZ=aL.Model:Clone()local a_,a0,a1,a2=(CFrame.identity)if aL.Facing then
a_=CFrame.lookAt(Vector3.zero,aL.Facing):Inverse().Rotation end a_*=CFrame.
Angles(0,math.rad(if aL.Facing then 0 else aD),0)for a3,a4 in aZ:GetChildren()do
if a4:IsA'BasePart'and a4:GetAttribute'OnyxFace'then a1,a0,a2=a4,aL.Frame:
ToObjectSpace(a4.CFrame),a4.Size/2*1.2 end end local a3=function(a3)if not a1
then return false end if a3==a1 then return true end local a4=a0:
PointToObjectSpace(aL.Frame:ToObjectSpace(a3.CFrame).Position)return math.abs(a4
.X)<=a2.X and math.abs(a4.Y)<=a2.Y and math.abs(a4.Z)<=a2.Z end local a4={}for
a5,a6 in aK do table.insert(a4,{Name=a5,Part=a6,Half=a6.Size/2})end for a5,a6 in
aZ:GetChildren()do if a6:IsA'BasePart'then local a7=aL.Frame:ToObjectSpace(a6.
CFrame)a6.Anchored,a6.CanCollide,a6.CanQuery,a6.CanTouch=false,false,false,false
a6.Massless,a6.CastShadow=true,false if a3(a6)then local a8=a_*(a7.Position-a0.
Position)a7=CFrame.new(a0.Position+a8)*(a_*a7.Rotation)end a6.Size=a6.Size*aX a6
.CFrame=aM.CFrame*aY*(CFrame.new(a7.Position*aX)*a7.Rotation)for a8,a9 in a6:
GetChildren()do if a9:IsA'SpecialMesh'and a9.MeshType==Enum.MeshType.FileMesh
then a9.Scale*=aX a9.Offset*=aX end end local a8,a9=aM,math.huge local b=
'UpperTorso'for ba,bb in a4 do local bc=bb.Part.CFrame:PointToObjectSpace(a6.
Position)local bd=Vector3.new(math.max(math.abs(bc.X)-bb.Half.X,0),math.max(math
.abs(bc.Y)-bb.Half.Y,0),math.max(math.abs(bc.Z)-bb.Half.Z,0))local be=bd.
Magnitude*1000+bc.Magnitude if be<a9 then a8,a9,b=bb.Part,be,bb.Name end end a6.
Parent=aP local ba=Instance.new'WeldConstraint'ba.Part0,ba.Part1=a8,a6 ba.Parent
=a6 table.insert(aQ.Parts,{Part=a6,Mirror=if aI[b]then a8 else aO})end end aZ:
Destroy()return aQ end local aK=function(aK,aL)for aM,aN in aL do as(aN)local aO
=aM=='Head'and aN:FindFirstChild'Face'if aO then as(aO,nil,ag)end end for aM,aN
in av('Hair',aK:FindFirstChild'Hair')do as(aN,nil,ag)end for aM,aN in av(
'Equipment',aK:FindFirstChild'Equipment')do as(aN)end end local aL local aM=
function(aM)return type(aM)=='string'and aL.Slots[(string.gsub(aM,'%d+$',''))]==
true end local aN=function(aN)local aO=aL.For local aP=if aN then table.clone(aL
.Limbs)else{}local aQ,aR,aT=aN and aL.Hat,aN and aL.Hair,aN and aL.Face local aV
,aX=aO:FindFirstChild'Equipment',aO:FindFirstChild'Hair'for aY,aZ in if aV then
aV:GetChildren()else{}do local a_=aZ:GetAttribute'EquipSlot'if aN and aM(a_)then
continue end if aZ:IsA'Model'then for a0,a1 in if string.find(aZ.Name,
'3D Clothing',1,true)then aZ:GetChildren()else{aZ}do if a1:GetAttribute
'HidesLimb'and a1.PrimaryPart then aP[a1.PrimaryPart.Name]=true end end end
local a0=aL.Hides[aZ:GetAttribute'ItemName'or aZ.Name]aQ=aQ or a_=='Hat'aR=aR or
(a0 and a0.Hair)aT=aT or(a0 and a0.Face)end local aY=aQ and aX and aX:
GetAttribute'VisibleUnderHats'return{Limbs=aP,Hair=(aR or(aQ and not aY))==true,
Face=aT==true}end local aO=function(aO,aP,aQ)local aR=aO.Parent==aL.For local aT
=if aR then aQ.Limbs[aO.Name]elseif aO:IsA'Decal'then aQ.Face else aQ.Hair aP.
Transparency=if not aT then 0 elseif aR then 0.999 else 1 local aV=aj.Body[aO]if
aV then aV.Transparency,aV.Wrote=aP.Transparency,aP.Transparency end end local
aP=function(aP,aQ)local aR,aT,aV=aL.For,aN(false),aN(true)local aX,aY=aL.Forced,
{}aL.Gear,aL.HairItems,aL.Forced,aL.Covered=aP,aQ,aY,{}for aZ,a_ in{aT.Limbs,aV.
Limbs}do for a0 in a_ do local a1=aR:FindFirstChild(a0)if a1 and aT.Limbs[a0]~=
aV.Limbs[a0]then aY[a1]=aV.Limbs[a0]==true end end end if aT.Hair~=aV.Hair then
for aZ,a_ in aQ do if a_:IsA'BasePart'then aY[a_]=aV.Hair end end end local aZ=
aT.Face~=aV.Face and aR:FindFirstChild'Head'local a_=aZ and aZ:FindFirstChild
'Face'if a_ then aY[a_]=aV.Face end for a0,a1 in aX do local a2=aj.Outfit[a0]if
a2 and aY[a0]~=a1 then if a2.Shown then aO(a0,a2,aT)end am(aj.Outfit,a0,a2)end
end local a0=aR:FindFirstChild'Equipment'for a1,a2 in aP do local a3=a2 while a3
.Parent and a3.Parent~=a0 do a3=a3.Parent end if aM(a3:GetAttribute'EquipSlot')
then table.insert(aL.Covered,a2)end end end local aQ=function(aQ)local aR,aT=ak(
aj.Outfit,aQ)local aV=aj.Body[aQ]aR.Shown=true if aT~=aR.Wrote and not(aV and aT
==aV.Wrote)then aQ.Transparency=0 aR.Wrote=0 end end local aR=function()if aL
then local aR=aN(false)for aT,aV in aj.Outfit do if aV.Shown then aO(aT,aV,aR)
end end aL.Folder:Destroy()aL=nil end an(aj.Outfit)end local aT=function(aT,aV,
aX)local aY=aV.PrimaryPart local aZ=aY and aT:FindFirstChild(aY.Name)if not aZ
then aV:Destroy()return end if aV:GetAttribute'HidesLimb'then aX.Limbs[aZ.Name]=
true end local a_={}for a0,a1 in aV:GetDescendants()do if a1:IsA'BasePart'then
table.insert(a_,{Part=a1,Offset=aY.CFrame:ToObjectSpace(a1.CFrame)})end end for
a0,a1 in aV:GetDescendants()do if a1:IsA'JointInstance'or a1:IsA'WeldConstraint'
or a1:IsA'Constraint'or a1:IsA'LuaSourceContainer'then a1:Destroy()end end aY.
Transparency=1 local a0=aY:FindFirstChildOfClass'Decal'if a0 then a0:Destroy()
end local a1=if aI[aZ.Name]then aZ else aT:FindFirstChild'Head'or aZ for a2,a3
in a_ do local a4=a3.Part a4.Anchored,a4.CanCollide,a4.CanQuery,a4.CanTouch,a4.
Massless=false,false,false,false,true a4.CFrame=aZ.CFrame*a3.Offset local a5=
Instance.new'Weld'a5.Part0,a5.Part1,a5.C0=aZ,a4,a3.Offset a5.Parent=a4 table.
insert(aX.Parts,{Part=a4,Mirror=a1})end end local aV=function(aV,aX)local aY=ad.
Wearables()if not aY then return nil end local aZ=Instance.new'Folder'aZ.Name=
'Onyx Outfit'local a_={For=aV,Choices=aX,Folder=aZ,Parts={},Slots={},Limbs={},
Forced={},Hides=aY.Hides or{}}for a0,a1 in aX do for a2,a3 in aY[a0]or{}do if a3
.Name~=a1 then continue end local a4=a3.Template:Clone()a4.Parent=aZ local a5=#
a_.Parts for a6,a7 in if a3.Clothing then a4:GetChildren()else{a4}do if a7:IsA
'Model'then aT(aV,a7,a_)end end if#a_.Parts>a5 then local a6=a_.Hides[a3.Model]
a_.Slots[a0]=true a_.Hat=a_.Hat or a0=='Hat'a_.Hair=a_.Hair or(a6 and a6.Hair)a_
.Face=a_.Face or(a6 and a6.Face)end break end end aZ.Parent=workspace.
CurrentCamera return a_ end local aX=function(aX,aY)local aZ=ad.Outfit()if aY or
not next(aZ)then if aL or next(aj.Outfit)then aR()end return end if not aL or aL
.For~=aX or aL.Choices~=aZ or aL.Folder.Parent~=workspace.CurrentCamera then aR(
)aL=aV(aX,aZ)if not aL then return end end local a_,a0=av('Equipment',aX:
FindFirstChild'Equipment'),av('Hair',aX:FindFirstChild'Hair')if aL.Gear~=a_ or
aL.HairItems~=a0 then aP(a_,a0)end for a1,a2 in aL.Covered do as(a2,aj.Outfit)
end for a1,a2 in aL.Forced do if a2 then as(a1,aj.Outfit,ag)else aQ(a1)end end
for a1,a2 in aL.Parts do local a3=a2.Mirror.LocalTransparencyModifier if a2.Part
.LocalTransparencyModifier~=a3 then a2.Part.LocalTransparencyModifier=a3 end end
end local aY,aZ,a_,a0={},0,false local a1={'Hair','Equipment'}local a2=false
local a3=function()local a3=ae['Cosmetics/Steve'].Value local a4,a5=ae[
'Cosmetics/Body/Enabled'],ae['Cosmetics/Gun/Enabled']if not(a3 or a4.Value or a5
.Value or aw or aL or next(ad.Outfit()))and not(next(aj.Body)or next(aj.Gun)or
next(aj.Hidden)or next(aj.Outfit))then ax=nil for a6 in at do au(a6)end return
end local a6=ac.Classes.Players.get()local a7=a6 and a6.Character local a8=a7
and not a7.Destroyed and a7.Instance local a9=os.clock()if not a8 or not a8.
Parent then aA()aR()return end if a0~=a8 or(a9-aZ>1 and a_)then a0,aZ,a_=a8,a9,
false table.clear(aY)for b,ba in ah do local bb=a8:FindFirstChild(ba)if bb and
bb:IsA'BasePart'then aY[ba]=bb else a_=true end end end local b=a3 and string.
format('%.2f|%.2f',ae['Cosmetics/Steve/Size'].Value,ae['Cosmetics/Steve/Height']
.Value)if a3 and not(ax==a8 and az==b)then if aw and(aw.For~=a8 or aw.Sign~=b)
then aA()end if not aw then local ba,bb,bc,bd=pcall(aJ,a8,aY)if ba and bb then
bb.Folder.Parent=workspace.CurrentCamera bb.Sign=b aw=bb a2=false elseif ba and
bd then if not a2 then a2=true ab.Notify('Loading Steve...','info')end else ax,
az=a8,b warn('[Onyx] costume:',if ba then bc else bb)ab.Notify(
'Steve could not be built: '..tostring(if ba then bc else bb),'info')end end
else if not a3 then ax=nil end aA()end if aw then if next(aj.Body)then an(aj.
Body)end if aL then aR()end if aw.Folder.Parent~=workspace.CurrentCamera then aw
.Folder.Parent=workspace.CurrentCamera end aK(a8,aY)local ba=aY.Head local bb=(
workspace.CurrentCamera.CFrame.Position-ba.Position).Magnitude<3 for bc,bd in aw
.Parts do local be=if bb and bd.Mirror==ba then 1 else bd.Mirror.
LocalTransparencyModifier if bd.Part.LocalTransparencyModifier~=be then bd.Part.
LocalTransparencyModifier=be end end elseif next(aj.Hidden)then an(aj.Hidden)end
aX(a8,aw~=nil)if a4.Value and not aw then local ba=a4.Color.Value if ae[
'Cosmetics/Body/Rainbow'].Value then ba=Color3.fromHSV((a9*0.25)%1,0.8,1)end
local bb=Enum.Material[ae['Cosmetics/Body/Material'].Value]or Enum.Material.
SmoothPlastic local bc=ae['Cosmetics/Body/Transparency'].Value for bd,be in aY
do aq(aj.Body,be,ba,bb,bc,false)end if ae['Cosmetics/Body/Clothes'].Value then
for bd,be in a1 do local bf,bg=av(be,a8:FindFirstChild(be))for bh,bi in bg do
aq(aj.Body,bi,ba,bb,bc,false)end end for bd,be in if aL then aL.Parts else{}do
aq(aj.Body,be.Part,ba,bb,bc,false)end end elseif next(aj.Body)then an(aj.Body)
end if a5.Value then local ba=a5.Color.Value if ae['Cosmetics/Gun/Rainbow'].
Value then ba=Color3.fromHSV((a9*0.25+0.5)%1,0.8,1)end local bb=Enum.Material[ae
['Cosmetics/Gun/Material'].Value]or Enum.Material.Neon local bc=ae[
'Cosmetics/Gun/Transparency'].Value local bd=ae['Cosmetics/Gun/Plain'].Value
local be,bf,bg=av('Equipped',a8:FindFirstChild'Equipped')for bh,bi in bf do aq(
aj.Gun,bi,ba,bb,bc,bd)end for bh,bi in bg do ar(bi,bc,bd)end elseif next(aj.Gun)
then an(aj.Gun)end end local a4 aa:BindToRenderStep(af,Enum.RenderPriority.Last.
Value+2,function()local a5,a6=xpcall(a3,debug.traceback)if not a5 and a6~=a4
then a4=a6 warn('[Onyx] cosmetics:',a6)end end)ab.OnCleanup(function()pcall(aa.
UnbindFromRenderStep,aa,af)for a5 in at do au(a5)end aA()aR()for a5,a6 in aj do
an(a6)end end)end end function a.S()local aa=game:GetService'RunService'local ab
=game:GetService'UserInputService'local ac=a.load'd'local ad=a.load'y'local ae=a
.load'h'local af=ac.Flags local ag=Color3.new(0,0,0)local ah=a.load'z'local ai=4
local aj={Cross={0,90,180,270},Star={0,45,90,135,180,225,270,315},Triangle={0,
120,240},Circle={}}return function(ak)local al=ae.Libraries.Bullets local am=ae.
Libraries.Raycasting local an,aq={},0 local ar=function(ar,as,at,au,av,aw,ax)aq
+=1 local az=an[aq]if not az then az={}an[aq]=az end az[1],az[2],az[3],az[4],az[
5],az[6],az[7]=ar,as,at,au,av,aw,ax end local as={Line=5,Circle=6,FilledCircle=5
}if ah then local at=ah.GetPaint(ai):Connect(function()for at=1,aq do local au=
an[at]local av=au[1]ah[av](table.unpack(au,2,as[av]+1))end end)ac.OnCleanup(
function()aq=0 pcall(function()at:Disconnect()end)end)else warn
'[Onyx] crosshair: this executor cannot draw'end local at=-math.huge ad.
Connection(al.LocalHit:Connect(function(au)if am:IsHitCharacter(au)or am:
IsHitZombie(au)then at=os.clock()end end))local au=0 local av=0 local aw=0 local
ax=function(ax)local az=ae.Classes.Players.get()local aA=az and az.Character
local aC=ae.Libraries.Cameras:GetCamera'Character'if not aA or not aC then
return 0 end local aD=al:GetSpreadAngle(aA,aC)local aE=math.tan(math.rad(ax.
FieldOfView)/2)return math.tan(aD)/aE*(ax.ViewportSize.Y/2)end ad.Connection(aa.
RenderStepped:Connect(function(az)local aA=af['Visuals/Crosshair/Enabled']aq=0
local aC=workspace.CurrentCamera local aD=aA.Value if not(aD or af[
'Visuals/Crosshair/HitMarker'].Value)or not aC then return end local aE=os.
clock()if not aD and aE-at>=math.max(af['Visuals/Crosshair/HitTime'].Value,0.05)
then av,aw=0,0 return end local aF=af['Visuals/Crosshair/Length'].Value local aG
=af['Visuals/Crosshair/Thickness'].Value local aH=af['Visuals/Crosshair/Style'].
Value local aI=af['Visuals/Crosshair/Outline'].Value local aJ=af[
'Visuals/Crosshair/Gap'].Value local aK=if af['Visuals/Crosshair/Position'].
Value=='Mouse'then ab:GetMouseLocation()else aC.ViewportSize/2 local aL=1-math.
exp(-az*14)local aM=0 if aD and af['Visuals/Crosshair/Spread'].Value then local
aN,aO=pcall(ax,aC)aM=if aN and type(aO)=='number'then aO else 0 end aw+=(aM-aw)*
aL local aN=false if af['Visuals/Crosshair/Kick'].Value or af[
'Visuals/Crosshair/Rotation'].Value=='On Shoot'then local aO=ae.Classes.Players.
get()local aP=aO and aO.Character and aO.Character.EquippedItem aN=ab:
IsMouseButtonPressed(Enum.UserInputType.MouseButton1)and aP~=nil and aP.Type==
'Firearm'end av=if aN then 1 else math.max(av-az*5,0)local aO=if af[
'Visuals/Crosshair/Kick'].Value then av*5 else 0 local aP=if af[
'Visuals/Crosshair/Pulse'].Value then math.sin(aE*5)*2.5 else 0 aJ=math.max(aJ+
aw+aO+aP,0)local aQ=af['Visuals/Crosshair/Rotation'].Value local aR=af[
'Visuals/Crosshair/Speed'].Value if aQ=='Constant'then au=(au+aR*az)%360 elseif
aQ=='On Shoot'then au=(au+aR*az*av)%360 elseif aQ=='Swing'then au=math.sin(aE*2)
*aR/6 else au=0 end local aT=aA.Color.Value local aV=1-aA.Color.Alpha if af[
'Visuals/Crosshair/Rainbow'].Value then aT=Color3.fromHSV((aE*0.25)%1,1,1)end
local aX=af['Visuals/Crosshair/HitMarker']local aY=math.max(af[
'Visuals/Crosshair/HitTime'].Value,0.05)local aZ=(aE-at)/aY if aX.Value and af[
'Visuals/Crosshair/Flash'].Value and aZ<1 then aT=aX.Color.Value:Lerp(aT,math.
clamp(aZ,0,1))end if aD then local a_=aj[aH]or aj.Cross local a0={}local a1={}
for a2,a3 in a_ do if aH=='Cross'and a3==0 and af['Visuals/Crosshair/TStyle'].
Value then continue end local a4=math.rad(a3+au)local a5=Vector2.new(math.sin(a4
),-math.cos(a4))local a6,a7=aK+a5*aJ,aK+a5*(aJ+aF)table.insert(a1,{a6,a7})table.
insert(a0,{a6-a5,a7+a5})end if aI then for a2,a3 in a0 do ar('Line',a3[1],a3[2],
ag,aV*0.8,aG+2)end end for a2,a3 in a1 do ar('Line',a3[1],a3[2],aT,aV,aG)end if
aH=='Circle'then local a2=aJ+aF/2 if aI then ar('Circle',aK,a2,ag,aV*0.8,48,aG+2
)end ar('Circle',aK,a2,aT,aV,48,aG)end if af['Visuals/Crosshair/Dot'].Value then
if aI then ar('FilledCircle',aK,aG+1,ag,aV*0.8,16)end ar('FilledCircle',aK,aG,aT
,aV,16)end end if aX.Value and aZ<1 then local a_=math.clamp(aZ,0,1)local a0=1-
a_*a_ local a1=aJ+4+(1-(1-a_)^3)*9 local a2=10-a_*4 local a3=aX.Color.Value for
a4=1,3 do local a5,a6,a7=a3,0.25,aG+4 if a4==2 then a5,a6,a7=ag,0.85,aG+2 elseif
a4==3 then a5,a6,a7=a3,1,aG end for a8=1,4 do local a9=math.rad(45+(a8-1)*90)
local b=Vector2.new(math.sin(a9),-math.cos(a9))ar('Line',aK+b*a1,aK+b*(a1+a2),a5
,a0*a6,a7)end end end end))end end function a.T()local aa=game:GetService
'Players'local ab=game:GetService'RunService'local ac=a.load'd'local ad=ac.Flags
return function()local ae='Onyx Aspect Ratio'ab:BindToRenderStep(ae,Enum.
RenderPriority.Last.Value+1,function()local af=workspace.CurrentCamera if not af
or not ad['Extras/Aspect/Enabled'].Value then return end local ag=ad[
'Extras/Aspect/Width'].Value/100 local ah=ad['Extras/Aspect/Height'].Value/100
af.CFrame*=CFrame.new(0,0,0,ag,0,0,0,ah,0,0,0,1)end)local af=function(af,ag)if
ad['Extras/JoinLeave'].Value then ac.Notify(`{af.Name} {ag}`,'info')end end
local ag=aa.PlayerAdded:Connect(function(ag)af(ag,'joined')end)local ah=aa.
PlayerRemoving:Connect(function(ah)af(ah,'left')end)ac.OnCleanup(function()ab:
UnbindFromRenderStep(ae)ag:Disconnect()ah:Disconnect()end)end end function a.U()
local aa=game:GetService'Players'local ab=a.load'd'local ac=a.load'h'local ad=ab
.Flags local ae=aa.LocalPlayer local af='Player'local ag=100 local ah=20 local
ai=100000 return function()local aj=function(aj)local ak=string.match((string.
gsub(aj,'[<>&%c]','')),'^%s*(.-)%s*$')if ak==''or not utf8.len(ak)then return af
end local al=utf8.offset(ak,ah+1)return if al then string.sub(ak,1,al-1)else ak
end local ak=function(ak)local al=string.gsub(string.lower(ak),'[%s,]','')al=
string.gsub(string.gsub(al,'studs?$',''),'st$','')local am=tonumber(al)if not am
or am~=am or am<0 or am==math.huge then am=ag end return tostring(math.round(
math.min(am,ai)))end ac.ShowFakeKill=function(al,am)local an=aj(al)local aq=ak(
am)local ar=if ad['Visuals/KillFeed/Line'].Value=='Killed You'then`<b>{an}</b> killed <b>you</b> at {
aq} studs`else`<b>{ae.Name}</b> killed <b>{an}</b> at {aq} studs`task.spawn(
function()local as,at=pcall(function()if ac.Libraries.UserSettings:GetSetting
'Kill Feed'=='Off'then ab.Notify(
"Turn on Kill Feed in the game's settings first.",'info')return end ac.Interface
.GameLogs:Log('Death',ar)end)if not as then warn(`[Onyx] kill feed preview: {at}`
)end end)end ab.OnCleanup(function()ac.ShowFakeKill=nil end)end end function a.V
()local aa=a.load'd'local ab=a.load'y'local ac=a.load'h'local ad=aa.Flags return
function()local ae=false local af=function(af)task.spawn(function()local ag,ah=
pcall(function()ac.Interface.Map:SetRevealed(af)end)if not ag then warn(`[Onyx] reveal map: {
ah}`)end end)end aa.OnCleanup(function()if ae then ae=false af(false)end end)ab.
NewThread(function()while true do local ag=ad['World/RevealMap'].Value==true if
ag~=ae then ae=ag af(ag)end task.wait(0.25)end end)end end function a.W()local
aa=game:GetService'RunService'local ab=game:GetService'Players'local ac=game:
GetService'UserInputService'local ad=game:GetService'GuiService'local ae=a.load
'd'local af=a.load'y'local ag=a.load'e'local ah=a.load'h'local ai=a.load'l'local
aj=ae.Flags local ak=ab.LocalPlayer local al=0.1 local am=1 local an=8 local aq=
Color3.fromRGB(96,200,120)local ar=Color3.new(0,0,0)local as=Color3.new(1,1,1)
return function()local at,au=ae.RadarPanel,ae.MapLayer if not at or not au then
return end local av=function(av,aw,ax)local az=Instance.new(av)for aA,aC in aw
do az[aA]=aC end az.Parent=ax return az end local aw=function(aw)local ax,az={},
0 local aA={}function aA.Begin()az=0 end function aA.Put(aC,aD,aE,aF,aG,aH)az+=1
local aI=ax[az]if not aI then local aJ=av('Frame',{AnchorPoint=Vector2.new(0.5,
0.5),BorderSizePixel=0,ZIndex=3},aw)aI={Frame=aJ,Corner=av('UICorner',{
CornerRadius=UDim.new(0,0)},aJ),Stroke=av('UIStroke',{Color=ar,Thickness=1},aJ)}
ax[az]=aI end aC,aD=math.round(aC),math.round(aD)if aI.X~=aC or aI.Y~=aD then aI
.X,aI.Y=aC,aD aI.Frame.Position=UDim2.fromOffset(aC,aD)end if aI.Size~=aE then
aI.Size=aE aI.Frame.Size=UDim2.fromOffset(aE,aE)end if aI.Color~=aF then aI.
Color=aF aI.Frame.BackgroundColor3=aF end if aI.Transparency~=aG then aI.
Transparency=aG aI.Frame.BackgroundTransparency=aG aI.Stroke.Transparency=aG end
if aI.Round~=aH then aI.Round=aH aI.Corner.CornerRadius=UDim.new(if aH then 1
else 0,0)end if not aI.Shown then aI.Shown=true aI.Frame.Visible=true end end
function aA.End()for aC=az+1,#ax do local aD=ax[aC]if aD.Shown then aD.Shown=
false aD.Frame.Visible=false end end end return aA end local ax=av('Frame',{Size
=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(14,14,16),
BackgroundTransparency=0.3,BorderSizePixel=0},at)av('UICorner',{CornerRadius=
UDim.new(1,0)},ax)av('UIStroke',{Color=ar,Thickness=2},ax)local az=av('Frame',{
AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.
fromScale(0.5,0.5),BackgroundTransparency=1,BorderSizePixel=0},at)av('UICorner',
{CornerRadius=UDim.new(1,0)},az)av('UIStroke',{Color=as,Transparency=0.85,
Thickness=1},az)for aA,aC in{{UDim2.fromScale(0.5,0.03),UDim2.new(0,1,0.94,0)},{
UDim2.fromScale(0.03,0.5),UDim2.new(0.94,0,0,1)}}do av('Frame',{Position=aC[1],
Size=aC[2],BackgroundColor3=as,BackgroundTransparency=0.85,BorderSizePixel=0},at
)end av('Frame',{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.fromScale(0.5,0.5
),Size=UDim2.fromOffset(2,10),BackgroundColor3=as,BorderSizePixel=0,ZIndex=4},at
)local aA=av('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(
0.5,0.5),Size=UDim2.fromOffset(6,6),BackgroundColor3=as,BorderSizePixel=0,ZIndex
=4},at)av('UICorner',{CornerRadius=UDim.new(1,0)},aA)av('UIStroke',{Color=ar,
Thickness=1},aA)local aC=aw(at)local aD=av('Frame',{BackgroundTransparency=1,
BorderSizePixel=0,ClipsDescendants=true},au)local aE=aw(aD)local aF=av(
'TextLabel',{AnchorPoint=Vector2.new(0.5,1),Size=UDim2.fromOffset(200,16),
BackgroundTransparency=1,BorderSizePixel=0,TextColor3=as,TextStrokeColor3=ar,
TextStrokeTransparency=0,Font=Enum.Font.GothamMedium,TextSize=13,Visible=false,
ZIndex=5},aD)local aG={}local aH={}local aI={}local aJ local aK=function(aK,aL)
local aM=aH[aK]if not aM or aL>=aM[2]then local aN,aO=pcall(function()return ah.
Interface.PlayerList:IsSquadCharacter(aK)end)aM={aN and aO==true,aL+am}aH[aK]=aM
end return aM[1]end local aL=function(aL)local aM=aI[aL]if not aM then local aN,
aO=pcall(function()return ah.Interface.Vehicle:GetDisplayName(aL)end)aM=if aN
and type(aO)=='string'then aO else aL.Name aI[aL]=aM end return aM end local aM=
function()local aM=ah.Interface.Map local aN=aM.Gui:FindFirstChild'ClipBin'local
aO=aN and aN:FindFirstChild'DragBin'if not aO then return end local aP=aM.
getMapPos(Vector3.zero)aJ={Gui=aM.Gui,Clip=aN,Drag=aO,Origin=aP,East=(aM.
getMapPos(Vector3.new(1000,0,0))-aP)/1000,South=(aM.getMapPos(Vector3.new(0,0,
1000))-aP)/1000}end local aN=function(aN)local aO={}local aP=os.clock()if aN.
Players then for aQ,aR in ab:GetPlayers()do local aT=aR~=ak and aR.Character
local aV=aT and aT:FindFirstChild'HumanoidRootPart'if aV then table.insert(aO,{
Kind='Players',Part=aV,Color=aK(aT,aP)and aq or nil})end end for aQ in aH do if
not aQ.Parent then aH[aQ]=nil end end end if aN.Zombies then local aQ=workspace:
FindFirstChild'Zombies'for aR,aT in if aQ then aQ:GetChildren()else{}do local aV
=aT:IsA'Model'and(aT:FindFirstChild'HumanoidRootPart'or aT.PrimaryPart)if aV
then local aX=ai.Of(aT.Name)if ai.Passes(aX)then table.insert(aO,{Kind='Zombies'
,Part=aV,Name=aX.Label,Unusual=next(aX.Is)~=nil})end end end end if aN.Vehicles
then local aQ=workspace:FindFirstChild'Vehicles'for aR,aT in if aQ then aQ:
GetChildren()else{}do if aT:IsA'Model'and aT~=ag.Vehicle then local aV=aT.
PrimaryPart table.insert(aO,{Kind='Vehicles',Part=aV,Model=aT,Position=if aV
then nil else aT:GetPivot().Position,Name=aL(aT)})end end for aR in aI do if not
aR.Parent then aI[aR]=nil end end end aG=aO end local aO=function(aO)local aP=aO
.Part if aP then return if aP.Parent then aP.Position else nil end return if aO.
Model.Parent then aO.Position else nil end local aP=function(aP)local aQ=aj[aP]
return aQ.Color.Value,1-aQ.Color.Alpha end local aQ local aR=function()local aR=
aj['Visuals/Radar/Size'].Value if aR~=aQ then aQ=aR at.Size=UDim2.fromOffset(aR,
aR)end local aT=workspace.CurrentCamera if not aT then return end local aV=ak.
Character and ak.Character:FindFirstChild'HumanoidRootPart'local aX=if aV then
aV.Position else aT.CFrame.Position local aY=aT.CFrame.RightVector*Vector3.new(1
,0,1)if aY.Magnitude<1e-3 then return end aY=aY.Unit local aZ=Vector3.new(aY.Z,0
,-aY.X)local a_=aR/2 local a0=a_-5 local a1=a0/aj['Visuals/Radar/Range'].Value
local a2={}for a3,a4 in{Players='Visuals/Radar/Players',Zombies=
'Visuals/Radar/Zombies',Vehicles='Visuals/Radar/Vehicles'}do if aj[a4].Value
then local a5,a6=aP(a4)a2[a3]={Color=a5,Transparency=a6}end end aC.Begin()for a3
,a4 in aG do local a5=a2[a4.Kind]local a6=a5 and aO(a4)if a6 then local a7=a6-aX
local a8,a9=a7:Dot(aY)*a1,-a7:Dot(aZ)*a1 if a8*a8+a9*a9<=a0*a0 then local b=if
a4.Kind=='Zombies'then(if a4.Unusual then 7 else 4)else 6 aC.Put(a_+a8,a_+a9,b,
a4.Color or a5.Color,a5.Transparency,a4.Kind~='Vehicles')end end end aC.End()end
local aT=function(aT,aV)local aX,aY=aJ.Clip.AbsolutePosition,aJ.Clip.
AbsoluteSize local aZ=aX-au.AbsolutePosition aD.Position=UDim2.fromOffset(aZ.X,
aZ.Y)aD.Size=UDim2.fromOffset(aY.X,aY.Y)local a_,a0=aJ.Drag.AbsolutePosition-aX,
aJ.Drag.AbsoluteSize local a1=ac:GetMouseLocation()-ad:GetGuiInset()-aX local a2
={}if aT then local a3,a4=aP'Visuals/Zombies/Map'a2.Zombies={Color=a3,
Transparency=a4}end if aV then local a3,a4=aP'Visuals/Vehicles/Map'a2.Vehicles={
Color=a3,Transparency=a4}end local a3,a4,a5=an aE.Begin()for a6,a7 in aG do
local a8=a2[a7.Kind]local a9=a8 and aO(a7)if a9 then local b=aJ.Origin+aJ.East*
a9.X+aJ.South*a9.Z local ba,bb=a_.X+b.X*a0.X,a_.Y+b.Y*a0.Y if ba>=0 and bb>=0
and ba<=aY.X and bb<=aY.Y then local bc=a7.Kind=='Vehicles'local bd=if bc then 8
elseif a7.Unusual then 8 else 5 aE.Put(ba,bb,bd,a8.Color,a8.Transparency,not bc)
local be=(Vector2.new(ba,bb)-a1).Magnitude if be<=a3 then a4,a5,a3=a7,Vector2.
new(ba,bb),be end end end end aE.End()if a4 then aF.Text=a4.Name aF.Position=
UDim2.fromOffset(math.round(a5.X),math.round(a5.Y)-6)end aF.Visible=a4~=nil end
local aV=0 af.Connection(aa.RenderStepped:Connect(function()local aX=aj[
'Visuals/Radar/Enabled'].Value local aY=aj['Visuals/Zombies/Map'].Value local aZ
=aj['Visuals/Vehicles/Map'].Value local a_=aJ~=nil and(aY or aZ)and aJ.Gui.
Enabled at.Visible=aX au.Visible=a_ if not aX and not aY and not aZ then return
end local a0=os.clock()if a0>=aV then aV=a0+al if not aJ and(aY or aZ)then task.
spawn(pcall,aM)end if aX or a_ then task.spawn(aN,{Players=aX and aj[
'Visuals/Radar/Players'].Value,Zombies=(aX and aj['Visuals/Radar/Zombies'].Value
)or(a_ and aY),Vehicles=(aX and aj['Visuals/Radar/Vehicles'].Value)or(a_ and aZ)
})end end if aX then aR()end if a_ then aT(aY,aZ)end end))ae.OnCleanup(function(
)at.Visible=false au.Visible=false end)end end function a.X()local aa=game:
GetService'RunService'local ab=game:GetService'Players'local ac=game:GetService
'CoreGui'local ad=a.load'd'local ae=a.load'y'local af=a.load'M'local ag=a.load
'e'local ah=a.load'h'local ai=ad.Flags local aj=ab.LocalPlayer local ak=0.1
local al=25 local am=Color3.fromRGB(210,210,210)return function(an)local aq=ac
if typeof(gethui)=='function'then pcall(function()aq=gethui()end)end local ar=
af(ai,ad.OnCleanup,0)if not ar.Ready then warn
[[[Onyx] vehicle ESP: this executor cannot draw, only the highlight will work]]
end local as={}local at=function(at)local au=as[at]if not au then local av,aw=
pcall(function()return ah.Interface.Vehicle:GetDisplayName(at)end)au=if av and
type(aw)=='string'then aw else at.Name as[at]=au end return au end local au={}
local av={}local aw=function(aw,ax,az)local aA=au[aw]if not aA or not aA.Parent
then aA=Instance.new'Highlight'aA.Name='OnyxVehicle'aA.DepthMode=Enum.
HighlightDepthMode.AlwaysOnTop aA.OutlineTransparency=0 aA.Parent=aq au[aw]=aA
end local aC=av[aA]if not aC then aC={}av[aA]=aC aA.Adornee=aw end if aC.Color~=
ax then aC.Color=ax aA.FillColor=ax aA.OutlineColor=ax end if aC.Opacity~=az
then aC.Opacity=az aA.FillTransparency=1-az*0.35 end if not aC.Enabled then aC.
Enabled=true aA.Enabled=true end end local ax=function(ax)local az=au[ax]local
aA=az and av[az]if aA and aA.Enabled then aA.Enabled=false az.Enabled=false end
end local az=CFrame.identity local aA,aC,aD=0,0,1 local aE=function(aE,aF)local
aG=az*aE local aH=aF*0.5 local aI=aG.Position local aJ=aG.XVector*aH.X local aK=
aG.YVector*aH.Y local aL=aG.ZVector*aH.Z local aM,aN,aO,aP=math.huge,math.huge,-
math.huge,-math.huge for aQ=0,7 do local aR=aI+(if aQ%2==0 then aJ else-aJ)+(if
aQ%4<2 then aK else-aK)+(if aQ<4 then aL else-aL)local aT=-aR.Z if aT<=ak then
return nil end local aV=aA+aR.X/aT*aD local aX=aC-aR.Y/aT*aD if aV<aM then aM=aV
end if aV>aO then aO=aV end if aX<aN then aN=aX end if aX>aP then aP=aX end end
return aM,aN,aO,aP end local aF=function(aF)local aG=az*aF local aH=-aG.Z if aH
<=ak then return nil end return Vector2.new(aA+aG.X/aH*aD,aC-aG.Y/aH*aD)end
local aG=function(aG)local aH=ai[aG]return aH.Color.Value,1-aH.Color.Alpha end
local aH=function(aH,aI,aJ,aK,aL)ar.Body(aH)local aM,aN,aO,aP=aE(aI,aJ)local aQ=
ar.Fade(aK,aL.MaxDistance)if not aM then local aR=aF(aI.Position)if aR and aL.
Names then ar.Text(at(aH),aR,aL.NameColor,aL.NameOpacity*aQ)end return end if aO
<0 or aM>aA*2 or aP<0 or aN>aC*2 then return end aM,aN=math.floor(aM)-1,math.
floor(aN)-1 aO,aP=math.ceil(aO)+1,math.ceil(aP)+1 local aR=(aM+aO)/2 if aL.Boxes
then ar.Box(aM,aN,aO,aP,aL.BoxColor,aL.BoxOpacity*aQ,aL.BoxStyle,aL.BoxFill)end
if aL.Tracers then ar.Snapline(Vector2.new(aA,aC*2),Vector2.new(aR,aP),aL.
TracerColor,aL.TracerOpacity*aQ)end if aL.Names then ar.Text(at(aH),Vector2.new(
aR,aN-ar.TextSize-2),aL.NameColor,aL.NameOpacity*aQ)end if aL.Distance then ar.
Text(string.format('%d studs',math.round(aK)),Vector2.new(aR,aP+2),am,aQ)end end
local aI={}local aJ=0 local aK=function(aK)if aK-aJ<1 then return end aJ=aK
local aL=workspace:FindFirstChild'Vehicles'for aM,aN in{as,au,aI}do for aO,aP in
aN do if aO.Parent~=aL then if aN==au then av[aP]=nil pcall(aP.Destroy,aP)end aN
[aO]=nil end end end end local aL=function(aL,aM)local aN=aI[aL]local aO=aL.
PrimaryPart if aN and aM<aN.Until then if aN.Offset and aO and aO.Parent then
return aO.CFrame*aN.Offset,aN.Size elseif not aN.Offset then return aN.Frame,aN.
Size end end local aP,aQ=aL:GetBoundingBox()if aN then table.clear(aN)else aN={}
aI[aL]=aN end aN.Size=aQ if aO and aO.Parent then aN.Offset=aO.CFrame:
ToObjectSpace(aP)aN.Until=aM+1+math.random()else aN.Frame=aP aN.Until=aM+0.2 end
return aP,aQ end local aM={}local aN={}local aO=false local aP=function(aP,aQ)
return aP.Distance<aQ.Distance end local aQ=function()for aQ in au do ax(aQ)end
end ae.Connection(aa.RenderStepped:Connect(function()ar.Begin()aK(os.clock())if
not ai['Visuals/Vehicles/Enabled'].Value then if not aO then aQ()aO=true end
return end aO=false local aR=workspace.CurrentCamera local aT=workspace:
FindFirstChild'Vehicles'if not aR or not aT then return end local aV=aR.
ViewportSize az=aR.CFrame:Inverse()aA,aC=aV.X/2,aV.Y/2 aD=aC/math.tan(math.rad(
aR.FieldOfView)/2)aM.Boxes=ai['Visuals/Vehicles/Boxes'].Value aM.BoxColor,aM.
BoxOpacity=aG'Visuals/Vehicles/Boxes'aM.BoxStyle=ai['Visuals/Vehicles/BoxStyle']
.Value aM.Names=ai['Visuals/Vehicles/Names'].Value aM.NameColor,aM.NameOpacity=
aG'Visuals/Vehicles/Names'aM.Distance=ai['Visuals/Vehicles/Distance'].Value aM.
Tracers=ai['Visuals/Vehicles/Tracers'].Value aM.TracerColor,aM.TracerOpacity=aG
'Visuals/Vehicles/Tracers'local aX=ai['Visuals/Vehicles/Highlight'].Value local
aY,aZ=aG'Visuals/Vehicles/Highlight'local a_=ai['Visuals/Vehicles/MaxDistance'].
Value aM.MaxDistance=a_ aM.BoxFill=ai['Visuals/Vehicles/BoxFill'].Value local a0
=aj.Character and aj.Character:FindFirstChild'HumanoidRootPart'local a1=if a0
then a0.Position else aR.CFrame.Position local a2=os.clock()table.clear(aN)for
a3,a4 in aT:GetChildren()do local a5=a4:IsA'Model'and a4.PrimaryPart local a6=a5
and(a5.Position-a1).Magnitude>a_+100 if a4:IsA'Model'and a4~=ag.Vehicle and not
a6 then local a7,a8=aL(a4,a2)local a9=(a7.Position-a1).Magnitude if a9<=a_ then
table.insert(aN,{Model=a4,Frame=a7,Size=a8,Distance=a9})continue end end ax(a4)
end table.sort(aN,aP)for a3,a4 in aN do if aX and a3<=al then aw(a4.Model,aY,aZ)
else ax(a4.Model)end end for a3=#aN,1,-1 do local a4=aN[a3]aH(a4.Model,a4.Frame,
a4.Size,a4.Distance,aM)end end))ad.OnCleanup(function()for aR,aT in au do pcall(
aT.Destroy,aT)end table.clear(au)table.clear(av)end)end end function a.Y()local
aa=game:GetService'Players'local ab=game:GetService'RunService'local ac=game:
GetService'UserInputService'local ad=a.load'd'local ae=a.load'b'local af=a.load
'y'local ag=a.load'h'local ah=ad.Flags local ai=4 local aj='Onyx Third Person'
return function(ak)local al for am,an in ae.GetUpvalues(ag.Libraries.Network.Add
)do if type(an)=='table'and rawget(an,'Teleport Sequence')then al=an break end
end local am=al and al['Teleport Sequence']local an=0 local aq=function(...)an+=
1 local aq=table.pack(pcall(am,...))an-=1 if not aq[1]then error(aq[2],0)end
return table.unpack(aq,2,aq.n)end local ar,as,at,au=false,false local av=false
local aw local ax,az=1.5,6 local aA,aC=false,0 local aD local aE=false if al
then al['Teleport Sequence']=function(aF,...)if aD and typeof(aF)=='Vector3'then
local aG=aD()aD=nil if aG then aF,aE=aG,true end end local aG=table.pack(aq(aF,
...))if ag.FlyResync then ag.FlyResync()end if aA then aC=os.clock()+ax end
return table.unpack(aG,1,aG.n)end ad.OnCleanup(function()al['Teleport Sequence']
=am end)end local aF=0 local aG=al and al.Rubberbanding if aG then al.
Rubberbanding=function(aH,...)if aH then aF=os.clock()if ag.Flying and ag.
Flying()then return nil end end return aG(aH,...)end ad.OnCleanup(function()al.
Rubberbanding=aG end)end local aH=function(aH)if as then return end local aI=ag.
Classes.Players.get()local aJ=aI and aI.Character if not aJ or not aJ.RootPart
then ad.Notify('Spawn in first.','info')return end if not am then ad.Notify(
"The game's teleport was not found.",'info')return end as=true local aK,aL=
pcall(aq,aH,true,true)as=false if ag.FlyResync then ag.FlyResync()end if not aK
then warn('[Onyx] teleport:',aL)end end local aI=24 local aJ=3.2 local aK,aL=
false,false local aM,aN local aO=false local aP=false local aQ=2 local aR=50
local aT local aV=0 local aX=true local aY=false local aZ local a_=false local
a0=function(a0)local a1=a0.Humanoid:GetState()return a1==Enum.HumanoidStateType.
Freefall or a1==Enum.HumanoidStateType.Ragdoll or a1==Enum.HumanoidStateType.
FallingDown end local a1=function(a1,a2)local a3=RaycastParams.new()a3.
FilterType=Enum.RaycastFilterType.Exclude a3.FilterDescendantsInstances={a1.
Instance,workspace:FindFirstChild'Effects',workspace:FindFirstChild'Characters',
workspace:FindFirstChild'Zombies'}a3.RespectCanCollide=true local a4=a2 or a1.
RootPart.Position local a5=workspace:Raycast(a4,Vector3.new(0,-1E3,0),a3)if not
a5 then return math.huge,nil end return a4.Y-a5.Position.Y,a5.Position end local
a2=RaycastParams.new()a2.FilterType=Enum.RaycastFilterType.Include a2.
FilterDescendantsInstances={workspace.Terrain}local a3=function(a3)local a4=
workspace:Raycast(a3+Vector3.new(0,40,0),Vector3.new(0,-40-aJ,0),a2)if a4 then
return Vector3.new(a3.X,a4.Position.Y+aJ,a3.Z)end return a3 end local a4=
function(a4)local a5=ag.Configs.Keybinds.Character[a4].Key if typeof(a5)~=
'EnumItem'then return false end if a5.EnumType==Enum.UserInputType then return
ac:IsMouseButtonPressed(a5)end return ac:IsKeyDown(a5)end local a5,a6,a7={}local
a8=function()if not a6 then return end for a8,a9 in a5 do pcall(a6.
SetStateEnabled,a6,a8,a9)end a6,a7,a5=nil,nil,{}end local a9=function(a9,b)if a6
==a9 and a7==b then return end a8()a6,a7=a9,b local ba={[b]=true,[Enum.
HumanoidStateType.Dead]=true,[Enum.HumanoidStateType.None]=true}if b==Enum.
HumanoidStateType.Freefall or b==Enum.HumanoidStateType.Ragdoll then ba[Enum.
HumanoidStateType.Freefall]=true ba[Enum.HumanoidStateType.Ragdoll]=true end for
bb,bc in Enum.HumanoidStateType:GetEnumItems()do local bd=ba[bc]==true if not bd
or bc==b then a5[bc]=a9:GetStateEnabled(bc)a9:SetStateEnabled(bc,bd)end end end
local b=function(b,ba,bb,bc)local bd,be=b.Humanoid,b.RootPart a9(bd,bb)if bd:
GetState()~=bb then bd:ChangeState(bb)end local bf=CFrame.new(ba)*be.CFrame.
Rotation be.CFrame=bf b.RenderCFrame=bf be.AssemblyLinearVelocity=Vector3.new(0,
workspace.Gravity*bc,0)b.FallingStarted=ba.Y end local ba=0.8 local bb=0 local
bc=function(bc,bd,be)local bf,bg=pcall(function()local bf={Start=bd,HighGrab=be}
ag.Libraries.Network:Send('Character Vault',ag.Libraries.Packets:Encode('Vault',
bf,bc.PacketKey))end)if not bf then warn('[Onyx] fly:',bg)end end local bd=
function(bd)if os.clock()-bb<ba then return end bb=os.clock()bc(bd,bd.RootPart.
CFrame,0)end local be=function(be)local bf=be.RootPart local bg=bf.CFrame.
LookVector*Vector3.new(1,0,1)local bh=if bg.Magnitude>0.01 then CFrame.lookAt(bf
.Position,bf.Position+bg)else bf.CFrame pcall(function()be.Animator:RunAction(
'Vault',false,1)end)bb=os.clock()bc(be,bh,0)end local bf=ag.Configs.Character
local bg=bf and bf.moveStateSolve if bg then local bh=function(bh,bi,bj,bk,bl,bm
)if aK or aL then bm=nil end return bg(bh,bi,bj,bk,bl,bm)end if pcall(function()
bf.moveStateSolve=bh end)then ad.OnCleanup(function()if bf.moveStateSolve==bh
then bf.moveStateSolve=bg end end)else warn
'[Onyx] fly: the move state rule could not be replaced'end end local bh=function
(bh)local bi=ag.Classes.Players.get()local bj=bi and bi.Character local bk=bj
and bj.RootPart local bl=ah['Misc/Fly/Enabled'].Value if an>0 then aM,aT=nil,nil
return end if aO or not bk or not bk.Parent or bj.Health:Get()<=0 or bj.Sitting
or bj.Vehicle or bj.Climbing then aK,aL=false,false aM=nil aT,aZ,aV,aX,aY=nil,
nil,0,true,false if aP then aP=false if bj then bj.RunningInput=false end end
a8()return end local bm=ah['Misc/Fly/SafeTakeoff'].Value if not a0(bj)then aT=
nil if not aK and not aL then aX=true end elseif bj.Humanoid:GetState()==Enum.
HumanoidStateType.Freefall and bk.AssemblyLinearVelocity.Y>1 then aT=nil else aT
=aT or os.clock()end local bn=aT~=nil and os.clock()-aT>=aQ if bm and bn and aX
and not bl and not aK and not aL then aV=math.min(bk.AssemblyLinearVelocity.Y,0)
ah['Misc/Fly/Enabled']:Set(true)bl=true ad.Notify(
'Safe takeoff: you were falling, so flight has started.','info')end if bl then
if not aK then aY,aZ,a_=false,nil,false end aK,aL=true,false elseif aK then aK,
aL,aX=false,true,false aV=0 end if not aK and not aL then aM=nil a8()return end
if not aM or aN~=bk then aM,aN=bk.Position,bk end local bo=if aL or(bm and not
aY)or aV<0 then a1(bj,aM)else math.huge if aL and ag.WaterFloor then local bp=ag
.WaterFloor(aM)if bp and aM.Y-bp>2 then bo=aM.Y-bp end end if aL and bo<=aJ+1
then aL=false if aP then aP,bj.RunningInput=false,false end bk.CFrame=CFrame.
new(aM)*bk.CFrame.Rotation bk.AssemblyLinearVelocity=Vector3.zero aM=nil a8()bj.
Humanoid:ChangeState(Enum.HumanoidStateType.Running)return end local bp=ah[
'Misc/Fly/Speed'].Value local bq=Vector3.zero local br=ac:GetFocusedTextBox()~=
nil if not br and not ag.FreeCamActive then local bs=bj.MoveVector if bs.
Magnitude>0.01 then bq=workspace.CurrentCamera.CFrame:VectorToWorldSpace(bs.Unit
)end if aK then if a4'Jump'then bq+=Vector3.yAxis end if ac:IsKeyDown(Enum.
KeyCode.LeftControl)then bq-=Vector3.yAxis end if ac:IsKeyDown(Enum.KeyCode.
LeftShift)then bp*=ah['Misc/Fly/Boost'].Value end end end if bq.Magnitude>0.01
then bq=bq.Unit*bp end if aK and bm and not aY and not a_ then a_=true local bs=
bo<=aJ+3 or(ag.OnWater~=nil and ag.OnWater())if not bs or a0(bj)then aY=true
else ad.Notify('Safe takeoff: speed is limited until you are up.','info')be(bj)
end end if aK and bm and not aY then local bs=ah['Misc/Fly/TakeoffSpeed'].Value
if bq.Magnitude>bs then bq=bq.Unit*bs end if bo<aR-0.5 or not a0(bj)then aZ=nil
else aZ=aZ or os.clock()if os.clock()-aZ>=ah['Misc/Fly/TakeoffWait'].Value then
aY=true ad.Notify('Safe takeoff done: full speed.','check')end end end if aK and
aV<0 then aV=if bo<=aJ+3 then 0 else math.min(aV*(1-math.min(bh*3,1)),0)aV=if aV
>-1 then 0 else aV if bh>0 then aV=math.max(aV,-math.max(bo-aJ,0)/bh)end bq+=
Vector3.yAxis*aV end if aL then bq=Vector3.new(bq.X,-aI,bq.Z)end local bs=
Vector3.new(bq.X,0,bq.Z).Magnitude>16 if bs then bj.RunningInput=true elseif aP
then bj.RunningInput=false end aP=bs local bt=aM+bq*bh if bq.X~=0 or bq.Z~=0
then bt=a3(bt)end aM=bt bd(bj)b(bj,bt,Enum.HumanoidStateType.Freefall,bh)end ab:
BindToRenderStep('Onyx Fly Pin',1,function()if aO or an>0 or not aM or not(aK or
aL)then return end local bi=ag.Classes.Players.get()local bj=bi and bi.Character
local bk=bj and bj.RootPart if bk and bk==aN and bk.Parent then local bl=CFrame.
new(aM)*bk.CFrame.Rotation bk.CFrame=bl bj.RenderCFrame=bl end end)ag.FlyResync=
function()aM=nil end af.Connection(ab.Stepped:Connect(function(bi,bj)bh(bj)end))
ag.Flying=function()return aK or aL end ad.OnCleanup(function()if aP then local
bi=ag.Classes.Players.get()if bi and bi.Character then bi.Character.RunningInput
=false end end aK,aL=false,false a8()pcall(ab.UnbindFromRenderStep,ab,
'Onyx Fly Pin')ag.Flying,ag.FlyResync=nil,nil end)local bi=10 local bj local bk=
function(bk)local bl=ag.Classes.Players.get()return bl.Character~=bk or bk.
Health:Get()<=0 end local bl=function(bl,bm)local bn=bm.Position local bo=os.
clock()local bp=ah['Misc/Kill/Speed'].Value local bq bm.CFrame=bm.CFrame+Vector3
.new(0,ah['Misc/Kill/Height'].Value,0)bm.AssemblyLinearVelocity=Vector3.new(0,-
bp,0)bl.FallingStarted=bm.Position.Y while os.clock()-bo<9 do task.wait()if bk(
bl)then return true end if not bm.Parent then local br=os.clock()while os.clock(
)-br<4 do if bk(bl)then return true end task.wait(0.1)end return false end if aF
>=bo then return false end if bm.Position.Y<bn.Y+25 and os.clock()-bo>0.2 then
bq=bq or os.clock()if os.clock()-bq>0.9 then return false end else local br=bm.
AssemblyLinearVelocity if br.Y>-bp then bm.AssemblyLinearVelocity=Vector3.new(br
.X,-bp,br.Z)end end end return false end local bm=function()if aO then return
nil end local bm=ag.Classes.Players.get()local bn=bm and bm.Character local bo=
bn and bn.RootPart if not bo then ad.Notify('Spawn in first.','info')return
false elseif bn.Sitting then ad.Notify('Get out of the vehicle first.','info')
return false end aO=true at,av=bo.Position,true task.delay(150,function()av=
false end)local bp=false for bq=1,bi do bo=bn.RootPart if bk(bn)then bp=true
break end if not bo or not bo.Parent then break end if bq>1 then ad.Notify(`Force kill: try {
bq} of {bi}`,'info')end if bl(bn,bo)then bp=true break end local br=os.clock()
while bn.Rubberbanding and os.clock()-br<5 and not bk(bn)do task.wait(0.1)end if
bk(bn)then bp=true break end task.wait(0.15)end aO=false if not bp then av=false
ad.Notify('Force kill did not work.','info')end return bp end function aw(bn)if
typeof(bn)~='Instance'or not bn.Parent then return nil end local bo=bn:
FindFirstChild'Seats'local bp=bo and bo:FindFirstChild'Driver'local bq=if bp and
bp:IsA'BasePart'then bp else bn.PrimaryPart if not bq then return nil end local
br,bs=bn:GetBoundingBox()local bt=(math.abs(br.RightVector.Y)*bs.X+math.abs(br.
UpVector.Y)*bs.Y+math.abs(br.LookVector.Y)*bs.Z)/2 local bu=bq.Position return
Vector3.new(bu.X,math.clamp(br.Position.Y-bt+9,bu.Y+3,bu.Y+8),bu.Z)end local bn=
{}local bo=function()local bo=workspace:FindFirstChild'Vehicles'local bp,bq,br={
},{},{}if not bo then return bp end for bs in bn do if not bs.Parent then bn[bs]
=nil end end for bs,bt in bo:GetChildren()do if bt:IsA'Model'then table.insert(
br,bt)if bn[bt]then bq[bn[bt] ]=true end end end for bs,bt in br do local bu=bn[
bt]if not bu then local bv=1 while bq[`{bt.Name} {bv}`]do bv+=1 end bu=`{bt.Name
} {bv}`bn[bt],bq[bu]=bu,true end table.insert(bp,{Label=bu,Model=bt})end table.
sort(bp,function(bs,bt)return bs.Label<bt.Label end)return bp end ag.Teleport={
Vehicles=bo,Kill=function()af.NewThread(bm)end,Visit=function(bp)if not bp or bp
.Parent~=aa then ad.Notify('That player is not here anymore.','info')return end
bj={Name=ag.ShownName(bp,true),Gone='They are not in the server anymore.',Where=
function()local bq=bp.Parent==aa and bp.Character and bp.Character:
FindFirstChild'HumanoidRootPart'return bq and bq.Position+Vector3.new(0,3,0)end}
af.NewThread(function()if bm()==false then bj=nil end end)end,VisitVehicle=
function(bp)if not aw(bp)then ad.Notify('That vehicle is gone.','info')return
end bj={Name=`the {bp.Name}`,Gone='That vehicle is gone.',Where=function()return
aw(bp)end}af.NewThread(function()if bm()==false then bj=nil end end)end,
VisitPoint=function(bp,bq)bj={Name=bq,Where=function()return bp end}af.
NewThread(function()if bm()==false then bj=nil end end)end,Hold=function(bp)an+=
if bp then 1 else-1 if not bp and ag.FlyResync then ag.FlyResync()end end}ad.
OnCleanup(function()ag.Teleport=nil ag.SpawnDestination,ag.SpawnMoved=nil,nil
end)af.NewThread(function()local bp while true do task.wait(1)local bq=ag.
VehicleDropdown if bq and ad.Window.Visible then local br={}for bs,bt in bo()do
table.insert(br,bt.Label)end local bs=table.concat(br,'|')if bs~=bp then bp=bs
bq:SetOptions(br)end end end end)local bp=ag.Classes.Players.get()af.Connection(
ab.Heartbeat:Connect(function()local bq=bp.Character local br=bq and bq.RootPart
if not av and br and br.Parent and bq.Health:Get()>0 then at=br.Position end end
))local bq=function(bq)local br=workspace:FindFirstChild'Map'local bs,bt,bu=
pcall(function()local bs=Ray.new(bq,Vector3.new(0,-5E3,0))return ag.Libraries.
Raycasting:CastWithWhiteList(bs,{br.Elements,br.Terrain})end)if not bs or not bt
then return nil end return if bq.Y-bu.Y<=8 then bq else bu+Vector3.new(0,3,0)end
af.Connection(bp.CharacterRemoving:Connect(function(br)if at and br.Health and
br.Health:Get()<=0 then au=bq(at)ar=au~=nil local bs,bt=bj,au ag.SpawnMoved=
false if bs then ag.SpawnDestination=bs.Where elseif ah['Misc/Respawn/Enabled'].
Value and bt then ag.SpawnDestination=function()return bt+Vector3.new(0,1,0)end
end end end))af.Connection(bp.CharacterAdded:Connect(function(br)av=false ag.
SpawnDestination=nil if ag.SpawnMoved then ag.SpawnMoved=false local bs=bj bj,ar
=nil,false ad.Notify(if bs then`Spawned next to {bs.Name}.`else
'Spawned where you died.','info')return end local bs=bj bj=nil local bt if bs
then bt=bs.Where elseif ar and ah['Misc/Respawn/Enabled'].Value and au then bt=
function()return au+Vector3.new(0,1,0)end end ar=false if not bt then return end
local bu=os.clock()aA,aC,aE,aD=true,bu+ax,false,bt af.NewThread(function()while
not aE and(os.clock()-bu<az or os.clock()<aC)do task.wait(0.1)end aA,aD=false,
nil local bv=if bs then bs.Name else nil if aE then ad.Notify(if bv then`Sent to {
bv}.`else'Sent back to where you died.','info')return end if bp.Character~=br or
(not bs and not ah['Misc/Respawn/Enabled'].Value)then return end local bw=bt()if
not bw then ad.Notify(if bs then bs.Gone else
'They are not in the server anymore.','info')return end ad.Notify(if bv then`Teleporting to {
bv}.`else'Teleporting back to where you died.','info')aH(bw)end)end))local br,bs
,bt=0,0 local bu,bv=0,os.clock()local bw=function()if bt then if bt.Parent then
bt.CFrame=bt.CFrame*CFrame.Angles(0,-br,0)end bt,br=nil,0 end end ag.SpinReport=
function()if not ah['Misc/Spin/Enabled'].Value then bv=os.clock()return nil end
local bx=os.clock()local by=(math.rad(ah['Misc/Spin/Speed'].Value)*(bx-bv))%(
math.pi*2)bv=bx if by<math.rad(30)or by>math.rad(330)then by+=math.pi*2/3 end bu
=(bu+by)%(math.pi*2)return bu end af.Connection(ab.PreAnimation:Connect(bw))ab:
BindToRenderStep('Onyx Spin',Enum.RenderPriority.Last.Value+1,function(bx)bw()if
not ah['Misc/Spin/Enabled'].Value then return end local by=ag.Classes.Players.
get()local bz=by and by.Character local bA=bz and bz.RootPart if not bA or not
bA.Parent or bz.Destroyed or bz.Sitting or bz.Climbing or bz.Vehicle then return
end bs=(bs+math.rad(ah['Misc/Spin/Speed'].Value)*bx)%(math.pi*2)bA.CFrame=bA.
CFrame*CFrame.Angles(0,bs,0)bt,br=bA,bs end)ad.OnCleanup(function()pcall(ab.
UnbindFromRenderStep,ab,'Onyx Spin')bw()ag.SpinReport=nil end)local bx=ag.
Libraries.Cameras local by repeat by=bx:GetCamera'Character'if not by then task.
wait(1)end until by local bz local bA=pcall(function()bz=debug.getupvalue(by.
Step,1)assert(typeof(bz)=='function'and typeof(debug.getupvalue(bz,1))==
'function'and rawequal(debug.getupvalue(bz,11),bz)and type(debug.getupvalue(bz,2
))=='boolean'and type(debug.getupvalue(bz,3))=='number'and type(debug.
getupvalue(bz,8))=='number')end)if bA then ab:BindToRenderStep(aj,9,function()if
not ah['Misc/ThirdPerson'].Value or not by.Enabled or by.VehicleBase then return
end local bB=by.Character if not bB or bB.Destroyed then return end bB.
AimSnapRequested=false by.AimSnapped=false local bC=debug.getupvalue(bz,3)if by.
FirstPerson or by.FirstPersonReturn or bC<ai then local bD=debug.getupvalue(bz,8
)by.FirstPerson=false by.FirstPersonReturn=nil debug.setupvalue(bz,3,math.max(bD
,ai))end end)ad.OnCleanup(function()ab:UnbindFromRenderStep(aj)end)else warn
[[[Onyx] third person lock: the camera's setCameraOffsets did not match]]end end
end function a.Z()local aa=game:GetService'RunService'local ab=game:GetService
'UserInputService'local ac=a.load'd'local ad=a.load'F'local ae=a.load'y'local af
=a.load'h'local ag=ac.Flags local ah=1.6666666666666665E-2 local ai=function()
local ai=af.Classes.Players.get()local aj=ai and ai.Character if not aj or not
aj.Sitting or not aj.IsVehicleDriver or not aj.Vehicle then return nil end local
ak=af.Classes.VehicleControler.get(aj.Vehicle)if ak and not ak.Destroyed and ak.
DriverSeat and ak.Config then return ak end return nil end local aj=function(aj,
ak,al)local am=Vector3.new(ak.X,0,ak.Z)if am.Magnitude<1e-3 then am=Vector3.new(
aj.CFrame.LookVector.X,0,aj.CFrame.LookVector.Z)end if am.Magnitude<1e-3 then am
=Vector3.new(0,0,-1)end return CFrame.lookAt(al or Vector3.zero,(al or Vector3.
zero)+am.Unit)end local ak=function(ak,al,am)local an,aq=(al.Rotation*ak.CFrame.
Rotation:Inverse()):ToAxisAngle()if aq~=aq or an.Magnitude<1e-3 then return
Vector3.zero end return an.Unit*aq*am end local al=function(al,am,an,aq,ar)local
as,at=(am.Rotation*al.CFrame.Rotation:Inverse()):ToAxisAngle()if at~=at or as.
Magnitude<1e-3 then return CFrame.identity end local au=at*(1-math.exp(-an*aq))
if ar then au=math.min(au,ar*aq)end local av=al.Position return CFrame.new(av)*
CFrame.fromAxisAngle(as.Unit,au)*CFrame.new(-av)end return function(am)local an,
aq,ar={},0 local as=function(as)if ar~=as.Instance or os.clock()-aq>1 then ar,aq
=as.Instance,os.clock()table.clear(an)local at={}for au,av in as.Instance:
GetDescendants()do if av:IsA'BasePart'and not av.Anchored then local aw=av.
AssemblyRootPart if aw and not at[aw]then at[aw]=true table.insert(an,aw)end end
end end return an end local at={}local au=function(au,av,aw)table.clear(at)local
ax=CFrame.new(av)*aw for az,aA in as(au)do aA.AssemblyLinearVelocity=Vector3.
zero aA.AssemblyAngularVelocity=Vector3.zero aA.CFrame=ax*aA.CFrame at[aA]=aA.
CFrame end end ae.Connection(aa.PostSimulation:Connect(function()if next(at)==
nil then return end for av,aw in at do if av.Parent then av.CFrame=aw av.
AssemblyLinearVelocity=Vector3.zero av.AssemblyAngularVelocity=Vector3.zero end
end table.clear(at)end))local av={}local aw=function(aw,ax,az)local aA=av[aw]if
not aA then aA={}av[aw]=aA end if aA[ax]==nil then aA[ax]=aw[ax]end if aw[ax]~=
az then aw[ax]=az end end local ax=function(ax,az)local aA=av[ax]if aA and aA[az
]~=nil then return aA[az]end return ax[az]end local az=function()for az,aA in av
do for aC,aD in aA do pcall(function()az[aC]=aD end)end end table.clear(av)end
ac.OnCleanup(az)local aA=function(aA)local aC=aA.Config.Physics if type(aC)~=
'table'then return end local aD=ag['Misc/Vehicle/Speed'].Value aw(aC,
'DriveSpeed',ax(aC,'DriveSpeed')*aD)aw(aC,'ReverseSpeed',ax(aC,'ReverseSpeed')*
aD)local aE=ag['Misc/Vehicle/FullSteering'].Value aw(aC,'FullSteeringUntil',if
aE then 1e5 else ax(aC,'FullSteeringUntil'))aw(aC,'NoSteeringAfter',if aE then
100001 else ax(aC,'NoSteeringAfter'))local aF=ag['Misc/Vehicle/Grip'].Value if
type(aC.Wheels)=='table'then for aG,aH in aC.Wheels do if type(aH)=='table'and
type(aH.Friction)=='number'then aw(aH,'Friction',ax(aH,'Friction')*aF)end end
end local aG=ag['Misc/Vehicle/AllTerrain'].Value local aH=aC.MaterialGrip if
type(aH)=='table'and type(aH.Default)=='table'then local aI=aH.Default for aJ,aK
in aH do if aJ~='Default'and type(aK)=='table'then aw(aK,'Friction',if aG then
ax(aI,'Friction')else ax(aK,'Friction'))aw(aK,'Speed',if aG then ax(aI,'Speed')
else ax(aK,'Speed'))end end end if type(aC.Wheels)=='table'then local aI=1 if
type(aH)=='table'then for aJ,aK in aH do if type(aK)=='table'and type(aK.
Friction)=='number'then aI=math.max(aI,aK.Friction)end end end for aJ,aK in aC.
Wheels do if type(aK)=='table'and type(aK.Friction)=='number'and aK.Friction*aI>
2 then aw(aK,'Friction',2/aI)end end end local aI=ag['Misc/Vehicle/Torque'].
Value for aJ,aK in aA.Wheels:GetChildren()do local aL=aK:FindFirstChild
'Drive Motor'if aL and aL:IsA'HingeConstraint'then aw(aL,'MotorMaxTorque',ax(aL,
'MotorMaxTorque')*aI)end end end local aC=function()local aC=ai()if not aC then
ac.Notify("Get in the driver's seat first.",'info')return end local aD=aC.
DriverSeat local aE=aj(aD,aD.CFrame.LookVector,aD.Position+Vector3.new(0,4,0))
local aF=aC.Instance aF:PivotTo(aE*aD.CFrame:ToObjectSpace(aF:GetPivot()))for aG
,aH in as(aC)do aH.AssemblyLinearVelocity=Vector3.zero aH.
AssemblyAngularVelocity=Vector3.zero end end af.Vehicle={FlipUpright=aC}local aD
=function(aD)return not af.FreeCamActive and ab:IsKeyDown(aD)and ab:
GetFocusedTextBox()==nil end local aE,aF=0 ae.Connection(aa.RenderStepped:
Connect(function()local aG=ai()if not aG then aF=nil return end if ag[
'Misc/Vehicle/AlwaysDrivable'].Value then aG.Drivable=true end local aH=os.
clock()if aF~=aG or aH-aE>=0.1 then aF,aE=aG,aH pcall(aA,aG)end end))local aG=60
local aH=function(aH,aI,aJ)local aK=math.max(aG,ag['Misc/Vehicle/Fly/Speed'].
Value/ag['Misc/Vehicle/Fly/Ramp'].Value)local aL=aI-aH local aM=aK*aJ return if
aL.Magnitude<=aM then aI else aH+aL.Unit*aM end local aI,aJ=10,2.5 local aK,aL,
aM,aN=Vector3.zero,false,false,0 local aO=RaycastParams.new()aO.FilterType=Enum.
RaycastFilterType.Exclude local aP,aQ,aR,aT=0,Vector3.zero,(CFrame.identity)
local aV=function(aV,aX)local aY=af.Classes.Players.get()local aZ=aY and aY.
Character aO.FilterDescendantsInstances={aV.Instance,aZ and aZ.Instance or nil}
aO.CollisionGroup=aV.DriverSeat.CollisionGroup local a_=aV.Instance local a0=a_:
GetPivot()local a1=os.clock()if aT~=a_ or a1>aP then local a2,a3=a_:
GetBoundingBox()aT,aP,aQ,aR=a_,a1+2,a3,a0:ToObjectSpace(a2)end local a2,a3=
pcall(workspace.Blockcast,workspace,a0*aR,aQ,aX,aO)return if a2 then a3 else nil
end local aX=function(aX)local aY=aX.Instance:GetPivot()local aZ=(aY*aR).
Position return workspace:Raycast(aZ,Vector3.new(0,-(aQ.Y/2+3),0),aO)~=nil end
local aY,aZ,a_=0 local a0=RaycastParams.new()a0.FilterType=Enum.
RaycastFilterType.Exclude local a1=function(a1,a2)local a3=ag[
'Misc/Vehicle/Fly/Limit']if not a3 or not a3.Value then return a2 end local a4=
a1.DriverSeat local a5=os.clock()if a_~=a1.Instance or a5-aY>0.1 then local a6=
af.Classes.Players.get()local a7=a6 and a6.Character a0.
FilterDescendantsInstances={a1.Instance,a7 and a7.Instance or nil}local a8=
workspace:Raycast(a4.Position,Vector3.new(0,-3E3,0),a0)aZ,aY,a_=if a8 then a8.
Position.Y else nil,a5,a1.Instance end if not aZ then return a2 end local a6=ag[
'Misc/Vehicle/Fly/Height'].Value local a7=a4.Position.Y-aZ local a8=a7-a6 if a8>
2 then return Vector3.new(a2.X,math.min(a2.Y,-math.min(a8,aI)),a2.Z)elseif a2.Y>
0 then return Vector3.new(a2.X,a2.Y*math.clamp(-a8/5,0,1),a2.Z)end return a2 end
local a2=function(a2)local a3=(af.RealView or workspace.CurrentCamera).CFrame
local a4,a5=a3.LookVector,a3.RightVector local a6=Vector3.zero if aD(Enum.
KeyCode.W)then a6+=a4 end if aD(Enum.KeyCode.S)then a6-=a4 end if aD(Enum.
KeyCode.D)then a6+=a5 end if aD(Enum.KeyCode.A)then a6-=a5 end if aD(Enum.
KeyCode.Space)then a6+=Vector3.yAxis end if aD(Enum.KeyCode.LeftControl)then a6
-=Vector3.yAxis end if a6.Magnitude>0 then local a7=ag['Misc/Vehicle/Fly/Speed']
.Value a6=a6.Unit*(if a2 then math.min(a7,a2)else a7)end return a6,a4 end local
a3,a4,a5={},0 local a6={}local a7=0 local a8=function(a8)local a9=a8.Parent if
a9 and a9~=a5 and a9:IsA'Model'then return`{a9.Name}/{a8.Name}`end return a8.
Name end local a9=function()local a9,b=0,0 local ba=0 for bb=2,#a6 do local bc,
bd=a6[bb-1],a6[bb]local be=bd[1]-bc[1]if be>1e-3 then local bf=(bd[2]-bc[2]).
Magnitude/be a9=math.max(a9,bf)if bb>2 then b=math.max(b,math.abs(bf-ba)/be)end
ba=bf end end return a9,b,ba end local b=function(b,ba,bb,bc)local bd=b.
DriverSeat local be,bf,bg=a9()local bh=RaycastParams.new()bh.FilterType=Enum.
RaycastFilterType.Exclude bh.FilterDescendantsInstances={b.Instance}local bi=
workspace:Raycast(bd.Position,Vector3.new(0,-2E3,0),bh)local bj=if bi then math.
round(bd.Position.Y-bi.Position.Y)else nil local bk={}if aT==b.Instance then
local bl=OverlapParams.new()bl.FilterType=Enum.RaycastFilterType.Exclude bl.
FilterDescendantsInstances={b.Instance}local bm=workspace:GetPartBoundsInBox(b.
Instance:GetPivot()*aR,aQ*0.9,bl)for bn,bo in bm do if#bk<4 then table.insert(bk
,bo.Name)end end end local bl=string.format(
[[Vehicle %s lost %d (%d left)  |  %d st/s, %s up, %s, set %d st/s%s]],a8(ba),
math.round(bb-bc),math.round(bc),math.round(bg),if bj then tostring(bj)else
'no ground',if#bk>0 then'inside '..table.concat(bk,', ')else'clear',ag[
'Misc/Vehicle/Fly/Speed'].Value,if ag['Misc/Vehicle/Fly/Safe'].Value then
', safe'else', unsafe')warn(`[Onyx] {bl}  |  peak {math.round(be)} st/s, fly {if
aL then'on'else'off'}, landing {tostring(aM)}`)ac.Notify{Text=bl,Icon='info'}end
local ba=0 local bb=function()local bb,bc=ag['Misc/Vehicle/Fly/LowerOnHit'],ag[
'Misc/Vehicle/Fly/Height']local bd=os.clock()if not bb or not bb.Value or not ag
['Misc/Vehicle/Fly/Enabled'].Value or bd-ba<4 then return end local be=bc.Value
local bf=math.max(5,math.floor(be*0.67))if bf<be then ba=bd ag[
'Misc/Vehicle/Fly/Limit']:Set(true)bc:Set(bf)ac.Notify(`Hurt in the air: height limit lowered to {
bf} st.`,'info')end end ae.Connection(aa.Heartbeat:Connect(function()local bc=
ai()if not bc or not(aL or aM or ag['Misc/Vehicle/Fly/Enabled'].Value)then a5=
nil table.clear(a3)table.clear(a6)return end local bd=os.clock()local be=bc.
DriverSeat table.insert(a6,{bd,be.Position})while#a6>2 and bd-a6[1][1]>1 do
table.remove(a6,1)end if a5~=bc.Instance or bd-a4>3 then if a5~=bc.Instance then
table.clear(a3)end a5,a4=bc.Instance,bd for bf,bg in bc.Instance:GetDescendants(
)do if bg:IsA'BasePart'and typeof(bg:GetAttribute'Health')=='Vector2'and not a3[
bg]then a3[bg]=bg:GetAttribute'Health'.X end end end for bf,bg in a3 do local bh
=bf.Parent and bf:GetAttribute'Health'if not bf.Parent then a3[bf]=nil elseif
typeof(bh)=='Vector2'then if bh.X<bg-0.5 and(aL or aM)and bd-a7>0.5 then a7=bd
b(bc,bf,bg,bh.X)bb()end a3[bf]=bh.X end end end))do local bc=af.Classes.
VehicleControler.Step local bd=bc and ad.FetchUpvalue(bc,'setWheelSpeeds')if bd
then local be be=ad.new(debug.getupvalue(bc,bd),function(bf,...)be(bf,...)if not
ag['Misc/Vehicle/NoTireDamage'].Value then return end for bg,bh in bf.Wheels:
GetChildren()do local bi=bh.PrimaryPart local bj=bh:FindFirstChild'Drive Motor'
local bk=bf.Config.Physics.Wheels[bh.Name]local bl=bi and bi:GetAttribute
'Health'if bj and bk and bk.DoesDrive and typeof(bl)=='Vector2'and bl.Y<0.8 and
bi:FindFirstChild'Attachment'then bj.AngularVelocity/=1-(1-bl.Y/0.8)*0.7 end end
end).Reference else warn
[[[Onyx] ignore tire damage: could not find the wheel speed function]]end end
local bc local bd=function()if bc then rawset(bc,'Step',nil)bc=nil end end local
be=function(be)if bc==be then return end bd()pcall(function()for bf,bg in{be.
ThrottleSolver,be.SteerSolver}do bg.Position,bg.Velocity,bg.Target=0,0,0 end be:
Step(0,Vector3.zero)end)rawset(be,'Step',function()end)bc=be end ac.OnCleanup(bd
)ae.Connection(aa.PreSimulation:Connect(function(bf)local bg=ai()if not bg then
bd()aK,aL,aM=Vector3.zero,false,false return end if ag['Misc/Vehicle/Fly/NoStep'
].Value and(ag['Misc/Vehicle/Fly/Enabled'].Value or aL or aM)then be(bg)else bd(
)end if ag['Misc/Vehicle/AlwaysDrivable'].Value then bg.Drivable=true end local
bh=bg.DriverSeat local bi=ag['Misc/Vehicle/Fly/Enabled'].Value local bj=ag[
'Misc/Vehicle/Fly/Safe'].Value if bi and not bj then local bk,bl=a2()bk=a1(bg,bk
)bf=bf or ah if not aL then aK=bh.AssemblyLinearVelocity end aK=aH(aK,bk,bf)au(
bg,aK*bf,al(bh,aj(bh,bl),8,bf))aL,aM=true,false return end if aL and not bi then
aM,aN=true,os.clock()end if bi and not aL then aK=bh.AssemblyLinearVelocity end
if bi then aM=false end aL=bi if bi or aM then local bk,bl=a2()if aM then bk=
Vector3.new(0,-aI,0)bl=bh.CFrame.LookVector else bk=a1(bg,bk)end aK=aH(aK,bk,bf)
local bm=aK.Magnitude if bm>0.5 then local bn=bm*0.4+2 local bo=aV(bg,aK.Unit*bn
)if bo and bo.Normal.Magnitude>0.5 then local bp=1-math.clamp(bo.Distance/bn,0,1
)local bq=aK:Dot(bo.Normal)if bq<0 then aK-=bo.Normal*bq*bp end end end au(bg,aK
*bf,al(bh,aj(bh,bl),8,bf,aJ))if aM and(aV(bg,Vector3.new(0,-3,0))or aX(bg)or os.
clock()-aN>25)then aM=false end return end if ag['Misc/Vehicle/Upright'].Value
then local bk=bh.CFrame.UpVector if bk.Y<0.5 then bh.AssemblyAngularVelocity=ak(
bh,aj(bh,bh.CFrame.LookVector),4)end end end))end end function a._()local aa={}
local ab=function(ab)local ac={}for ad,ae in ab do ac[ae.Id]={}end return ac end
local ac=function(ac,ad,ae,af,ag,ah,ai)if ae<1 or af<1 or ae+ag-1>ad.Width or af
+ah-1>ad.Height then return false end local aj=ac[ad.Id]for ak=af,af+ah-1 do for
al=ae,ae+ag-1 do local am=aj[(ak-1)*ad.Width+al]if am and am~=ai then return
false end end end return true end local ad=function(ad,ae,af,ag)local ah=ad[ae.
Id]for ai=af.Y,af.Y+af.Height-1 do for aj=af.X,af.X+af.Width-1 do ah[(ai-1)*ae.
Width+aj]=ag end end end local ae=function(ae)local af={Width=ae.Width,Height=ae
.Height,Rotated=ae.Rotated}if not ae.CanTurn or ae.Width==ae.Height then return{
af}end local ag={Width=ae.Height,Height=ae.Width,Rotated=not ae.Rotated}return
if af.Width>af.Height then{af,ag}else{ag,af}end local af=function(af,ag,ah,ai)
local aj=ae(ah)for ak,al in ag do for am=1,al.Height do for an=1,al.Width do for
aq,ar in aj do if ac(af,al,an,am,ar.Width,ar.Height,ah.Id)then local as={
Container=al.Id,X=an,Y=am,Width=ar.Width,Height=ar.Height,Rotated=ar.Rotated}if
not ai or ai(as)then return as,al end end end end end end return nil end local
ag=function(ag,ah)local ai=0 for aj,ak in ah do local al=ag[ak.Id]local am={}for
an=1,ak.Height do for aq=1,ak.Width do am[aq]=if al[(an-1)*ak.Width+aq]then 0
else(am[aq]or 0)+1 end for aq=1,ak.Width do local ar=math.huge for as=aq,ak.
Width do ar=math.min(ar,am[as])ai=math.max(ai,ar*(as-aq+1))end end end end
return ai end local ah={function(ah)return ah.Width*ah.Height end,function(ah)
return math.max(ah.Width,ah.Height)*100+math.min(ah.Width,ah.Height)end,function
(ah)return math.min(ah.Width,ah.Height)*100+math.max(ah.Width,ah.Height)end}
local ai=function(ai,aj,ak)local al=ab(ai)local am={}for an,aq in ai do am[aq.Id
]=aq end local an={}for aq,ar in aj do if ar.Fixed then ad(al,am[ar.Container],
ar,ar.Id)else table.insert(an,ar)end end table.sort(an,function(aq,ar)local as,
at=ak(aq),ak(ar)if as~=at then return as>at end if aq.Group~=ar.Group then
return aq.Group<ar.Group end if aq.Name~=ar.Name then return aq.Name<ar.Name end
return aq.Id<ar.Id end)local aq={}for ar,as in an do local at,au=af(al,ai,as)if
not at then return nil end ad(al,au,at,as.Id)aq[as.Id]=at end return aq,ag(al,ai
)end local aj=function(aj,ak)return aj.Container==ak.Container and aj.X<ak.X+ak.
Width and ak.X<aj.X+aj.Width and aj.Y<ak.Y+ak.Height and ak.Y<aj.Y+aj.Height end
local ak=function(ak,al,am)local an=ab(ak)local aq={}for ar,as in ak do aq[as.Id
]=as end local ar={}local as={}for at,au in al do local av={Container=au.
Container,X=au.X,Y=au.Y,Width=au.Width,Height=au.Height,Rotated=au.Rotated}ar[au
.Id]=av ad(an,aq[av.Container],av,au.Id)local aw=am[au.Id]if aw and not(aw.
Container==av.Container and aw.X==av.X and aw.Y==av.Y and aw.Width==av.Width and
aw.Height==av.Height)then table.insert(as,au)end end local at={}local au=
function(au,av)ad(an,aq[ar[au.Id].Container],ar[au.Id],nil)ad(an,aq[av.Container
],av,au.Id)ar[au.Id]=av table.insert(at,{Id=au.Id,Container=av.Container,X=av.X,
Y=av.Y,Rotated=av.Rotated})end local av=0 while#as>0 do local aw=false for ax=#
as,1,-1 do local az=as[ax]local aA=am[az.Id]if ac(an,aq[aA.Container],aA.X,aA.Y,
aA.Width,aA.Height,az.Id)then au(az,aA)table.remove(as,ax)aw=true end end if aw
then continue end av+=1 if av>#al then return nil end local ax=false for az,aA
in{true,false}do for aC,aD in as do local aE=false for aF,aG in as do if aG~=aD
and aj(ar[aD.Id],am[aG.Id])then aE=true break end end if not aE then continue
end local aF=af(an,ak,aD,function(aF)if aj(aF,ar[aD.Id])then return false end if
aA then for aG,aH in as do if aH~=aD and aj(aF,am[aH.Id])then return false end
end end return true end)if aF then au(aD,aF)ax=true break end end if ax then
break end end if not ax then return nil end end return at end local al=function(
al,am)local an=ab(al)local aq,ar={},{}for as,at in al do aq[at.Id]=at ar[at.Id]=
as end local as={}for at,au in am do local av=table.clone(au)ad(an,aq[av.
Container],av,av.Id)table.insert(as,av)end table.sort(as,function(at,au)local av
,aw=at.Width*at.Height,au.Width*au.Height return if av~=aw then av>aw else at.Id
<au.Id end)local at={}for au=1,10 do local av=false for aw,ax in as do if ax.
Fixed then continue end local az=af(an,al,ax)local aA=az and(ar[az.Container]<ar
[ax.Container]or(az.Container==ax.Container and(az.Y<ax.Y or(az.Y==ax.Y and az.X
<ax.X))))if aA then ad(an,aq[ax.Container],ax,nil)ax.Container,ax.X,ax.Y=az.
Container,az.X,az.Y ax.Width,ax.Height,ax.Rotated=az.Width,az.Height,az.Rotated
ad(an,aq[ax.Container],ax,ax.Id)table.insert(at,{Id=ax.Id,Container=ax.Container
,X=ax.X,Y=ax.Y,Rotated=ax.Rotated})av=true end end if not av then break end end
return at end function aa.Plan(am,an)local aq=table.clone(am)table.sort(aq,
function(ar,as)local at,au=ar.Width*ar.Height,as.Width*as.Height return if at~=
au then at>au else ar.Id<as.Id end)local ar={}for as=#aq,1,-1 do table.insert(ar
,aq[as])end local as={}for at,au in{aq,ar}do for av,aw in ah do local ax,az=ai(
au,an,aw)if ax then table.insert(as,{Layout=ax,Room=az,Rank=#as})end end end
table.sort(as,function(at,au)return if at.Room~=au.Room then at.Room>au.Room
else at.Rank<au.Rank end)for at,au in as do local av=ak(aq,an,au.Layout)if av
then return av end end return al(aq,an),true end return aa end function a.aa()
local aa=game:GetService'Lighting'local ab=game:GetService'RunService'local ac=
game:GetService'CollectionService'local ad=a.load'd'local ae=a.load'y'local af=a
.load'F'local ag=a.load'_'local ah=a.load'h'local ai=ad.Flags local aj=function(
)local aj=ah.Classes.Players.get()return aj and aj.Character end local ak=
function()local ak=aj()return ak,ak and ak.Inventory end local al=ad.Notify
return function(am)local an=ah.Classes.Interactables local aq={}ah.Inventory=aq
local ar=setmetatable({},{__mode='k'})local as=30 local at=function(at)local au=
ar[at]if not au then return end ar[at]=nil pcall(function()at.SightParts=au.
Sight end)end local au=function(au,av)if not ar[au]then ar[au]={Sight=rawget(au,
'SightParts')}end au.SightParts={av}end ae.NewThread(function()while true do
task.wait(0.5)local av=ai['Misc/Interact/Walls'].Value local aw=aj()local ax=aw
and aw.RootPart ax=ax or(aw and aw.Instance and aw.Instance:FindFirstChild
'HumanoidRootPart')if av and ax then for az,aA in ac:GetTagged'__Interactable'do
local aC=an.find(aA)if aC then local aD,aE=pcall(aC.GetPosition,aC)if aD and aE
and(aE-ax.Position).Magnitude<=as then pcall(au,aC,ax)else at(aC)end end end
elseif next(ar)then for az in ar do at(az)end end end end)local av=function()
local av,aw=pcall(function()return getloadedmodules()end)if av and type(aw)==
'table'then for ax,az in aw do if az.Name=='Vicinity'then local aA,aC=pcall(
require,az)if aA and type(aC)=='table'and type(rawget(aC,'Hold'))=='function'
then return aC end end end end return nil end local aw=av()if aw and type(
rawget(aw,'LetGo'))=='function'and type(rawget(aw,'Scan'))=='function'then local
ax,az,aA ax=af.new(aw.Hold,function(aC,aD)if ai['Misc/InstantUse'].Value and
type(aD)=='table'then aD.Seconds=0 end return ax(aC,aD)end).Reference az=af.new(
aw.LetGo,function(aC,...)local aD=aC.Searching if ai['Misc/InstantUse'].Value
and type(aD)=='table'and aC.Entries[aD.Id]==aD then return end return az(aC,...)
end).Reference aA=af.new(aw.Scan,function(aC,...)local aD=table.pack(aA(aC,...))
if ai['Misc/InstantUse'].Value and ai['Misc/Interact/AutoSearch'].Value and not
aC.Searching then for aE,aF in aC.Entries do if aF.State=='Search'and not aF.
Locked and aF.Card then pcall(aC.Hold,aC,aF)break end end end return table.
unpack(aD,1,aD.n)end).Reference else warn
[[[Onyx] instant interact: could not find the inventory's search list (getloadedmodules or the Vicinity module)]]
end local ax local az=function()local az=aa:FindFirstChild'GameMenuBlur'if az
and ax then az.Size=ax end ax=nil end ae.Connection(ab.RenderStepped:Connect(
function()if ai['Misc/Interact/NoBlur'].Value then local aA=aa:FindFirstChild
'GameMenuBlur'if aA and aA.Size~=0 then ax=aA.Size aA.Size=0 end elseif ax then
az()end end))local aA=0 local aC=function(aC,aD,aE)local aF,aG for aH,aI in aC.
Containers do if aI.IsCarried then for aJ,aK in aI.Occupants do local aL=aK.
UseValue and aK.UseValue[aD]local aM=aK.UseRestore and aK.UseRestore[aD]if aK.
ConsumeConfig and(aK.Type=='Consumable'or(aE and aK.Type=='Medical'))then local
aN=(if type(aL)=='number'then aL else 0)+(if type(aM)=='table'and type(aM.Amount
)=='number'then aM.Amount else 0)if aN>0 and(not aF or aN<aG)then aF,aG=aK,aN
end end end end end return aF end local aD={}ae.NewThread(function()while true
do task.wait(1)if not ai['Misc/Consume/Enabled'].Value or os.clock()-aA<4 then
continue end local aE,aF=ak()if not aE or not aF or aE.UsingItem~=false or aE.
Sitting then continue end if not aE.Health or aE.Health:Get()<=0 then continue
end local aG=ai['Misc/Consume/Medical'].Value local aH={{Stat='Hydration',Below=
ai['Misc/Consume/Drink'].Value,Medical=false},{Stat='Energy',Below=ai[
'Misc/Consume/Eat'].Value,Medical=false},{Stat='Health',Below=ai[
'Misc/Consume/Heal'].Value,Medical=aG}}for aI,aJ in aH do local aK=aE[aJ.Stat]if
aK and os.clock()>=(aD[aJ.Stat]or 0)and aK:Get(true)*100<aJ.Below then local aL=
aC(aF,aJ.Stat,aJ.Medical)if aL then aA=os.clock()local aM=aL.UseRestore and aL.
UseRestore[aJ.Stat]if type(aM)=='table'and type(aM.Time)=='number'then aD[aJ.
Stat]=os.clock()+aM.Time end task.spawn(function()local aN,aO=pcall(aE.
EquipOverwriteUseSequence,aE,aL)if aN and aO and ai['Misc/Consume/Notify'].Value
then al(string.format('Used %s (%s at %d%%)',aL.DisplayName or aL.Name,aJ.Stat,
math.round(aK:Get(true)*100)),'check')end end)break end end end end end)local aE
={}local aF=function(aF,aG)local aH=aF.FireConfig if not aH then return 0 end if
aG=='Muzzle Velocity'then return tonumber(aH.MuzzleVelocity)or 0 end local aI=(
tonumber(aH.Damage)or 0)*(tonumber(aH.PelletCount)or 1)if aG=='Damage Per Shot'
then return aI end local aJ=aH.AutoFireRate or aH.SemiFireRate or aH.
BurstFireRate or aH.FireRate return aI*(tonumber(aJ)or 0)/60 end local aG=
function(aG,aH)if not aG.FireConfig or aH.Caliber~=aG.Caliber then return false
end if aG.FireConfig.InternalMag then return aH.Type=='Ammo'and aH.SubType~=
'Magazine'end return aH.SubType=='Magazine'and type(aG.MagazineTypes)=='table'
and table.find(aG.MagazineTypes,aH.Name)~=nil end local aH=function(aH,aI)local
aJ=aH.UseValue and aH.UseValue[aI]local aK=aH.UseRestore and aH.UseRestore[aI]
return(type(aJ)=='number'and aJ or 0)+(type(aK)=='table'and tonumber(aK.Amount)
or 0)>0 end local aI=function(aI)local aJ,aK={},{}local aL=function(aL)if type(
aL)=='table'and aL.Type=='Firearm'then table.insert(aJ,aL)end end for aM,aN in
aI.Equipment do if type(aN)~='table'then continue end local aO=rawget(aN,'Items'
)if type(aO)=='table'then for aP,aQ in aO do aL(aQ)end else aL(aN)end end for aM
,aN in aI.Utilities do table.insert(aK,aN)end for aM,aN in aI.Containers do if
aN.IsCarried then for aO,aP in aN.Occupants do table.insert(aK,aP)end end end
return aJ,aK end local aJ=function(aJ,aK)local aL=0 for aM,aN in aJ do if aK(aN)
then aL+=1 end end return aL end local aK=function(aK,aL,aM,aN)if aL.Type==
'Firearm'then local aO=aL.EquipSlot local aP=aO and aK.Equipment[aO]if aO and
not aK:IsEquipped(aO)then return'Equip'end if ai['Misc/Loot/Upgrade'].Value and
type(aP)=='table'and not rawget(aP,'Items')then local aQ=ai['Misc/Loot/RankBy'].
Value if aF(aL,aQ)>aF(aP,aQ)*1.1 then return'Equip'end end if aJ(aN,function(aQ)
return aQ.Type=='Firearm'end)<ai['Misc/Loot/SpareGuns'].Value then return
'Pickup'end return nil end for aO,aP in aM do if aG(aP,aL)then if aP.FireConfig.
InternalMag then local aQ=0 for aR,aT in aN do if aG(aP,aT)then aQ+=tonumber(aT.
Amount)or 0 end end return if aQ<ai['Misc/Loot/Rounds'].Value then'Pickup'else
nil end local aQ=aJ(aN,function(aQ)return aG(aP,aQ)and(tonumber(aQ.Amount)or 0)>
0 end)return if aQ<ai['Misc/Loot/Mags'].Value and(tonumber(aL.Amount)or 0)>0
then'Pickup'else nil end if aL.Type=='Ammo'and aL.SubType~='Magazine'and aL.
Caliber==aP.Caliber then local aQ=0 for aR,aT in aN do if aT.Type=='Ammo'and aT.
SubType~='Magazine'and aT.Caliber==aP.Caliber then aQ+=tonumber(aT.Amount)or 0
end end return if aQ<ai['Misc/Loot/Rounds'].Value then'Pickup'else nil end end
if aL.Type=='Ammo'then return nil end if aL.ConsumeConfig then local aO=function
(aO,aP)return if aJ(aN,aP)<ai[aO].Value then'Pickup'else nil end if aL.Type==
'Medical'then return aO('Misc/Loot/Meds',function(aP)return aP.Type=='Medical'
end)end for aP,aQ in{['Misc/Loot/Food']='Energy',['Misc/Loot/Drinks']=
'Hydration'}do if aH(aL,aQ)then return aO(aP,function(aR)return aR.ConsumeConfig
~=nil and aH(aR,aQ)end)end end return nil end if not ai['Misc/Loot/Gear'].Value
then return nil end if aL.EquipSlot and not aK:IsEquipped(aL.EquipSlot)then
return'Equip'end if aL.CanSlotAsUtility and not aL.AutoSlottingBlocked and aJ(aN
,function(aO)return aO.Name==aL.Name end)==0 and aK:ItemPickupCheck(aL)then
return'Pickup'end return nil end local aL={}local aM=function(aM)for aN,aO in aM
.Containers do if aO.IsCarried then for aP,aQ in aO.Occupants do aL[aQ.Id]=true
end end end for aN,aO in aM.Equipment or{}do if type(aO)=='table'then local aP=
rawget(aO,'Items')for aQ,aR in if type(aP)=='table'then aP else{aO}do if type(aR
)=='table'and aR.Id then aL[aR.Id]=true end end end end end local aN=function()
local aN,aO=ak()if aO then aM(aO)end if not aN or not aO or aN.UsingItem~=false
or not aN.Health or aN.Health:Get()<=0 then return end local aP,aQ=aI(aO)local
aR=os.clock()for aT,aV in aO.Containers do if aV.IsCarried or(aV==aO.
GroundContainer and not ai['Misc/Loot/Ground'].Value)then continue end for aX,aY
in aV.Occupants do if aY.Destroyed or aL[aY.Id]or aR<(aE[aY.Id]or 0)then
continue end local aZ=aK(aO,aY,aP,aQ)if not aZ or(aZ=='Pickup'and not aO:
ItemPickupCheck(aY))then continue end aE[aY.Id]=aR+15 if aZ=='Equip'then aO:
RequestAndWait('Equip',aY.Id)else aO:RequestAndWait('Pickup',aY.Id,aV.Id)end
return true end end end ae.NewThread(function()while true do task.wait(0.25)if
not ai['Misc/Loot/Enabled'].Value then table.clear(aE)table.clear(aL)continue
end local aO,aP=pcall(aN)if not aO then warn('[Onyx] auto loot: '..tostring(aP))
task.wait(5)elseif aP then task.wait(ai['Misc/Loot/Delay'].Value)end end end)
local aO=false local aP=function(aP,aQ)local aR,aT,aV,aX={},0,0,0 local aY=aP.
RequestFinished:Connect(function(aY,aZ)if aR[aY]then aR[aY]=nil aV+=1 if aZ then
aX+=1 end end end)for aZ,a_ in aQ do local a0,a1=pcall(aP.Request,aP,table.
unpack(a_))if a0 and a1 then aR[a1]=true aT+=1 end end local aZ=os.clock()+5
while aV<aT and os.clock()<aZ do task.wait(0.05)end pcall(aY.Disconnect,aY)
return aX end local aQ=function(aQ)if aO then return end local aR,aT=ak()if not
aT then return end aO=true task.spawn(function()local aV,aX=pcall(aQ,aT)aO=false
if not aV then warn(`[Onyx] inventory: {aX}`)end end)end function aq.DumpAll()
aQ(function(aR)local aT=0 for aV=1,3 do local aX={}for aY,aZ in aR.Containers do
if aZ.IsCarried then for a_,a0 in aZ.Occupants do if not a0.Destroyed then table
.insert(aX,{'Drop',a0.Id,a0.Rotated})end end end end if#aX==0 then break end
local aY=aP(aR,aX)aT+=aY if aY==0 then break end task.wait(0.3)end al(aT..
' items dropped','check')end)end local aR=function(aR)local aT=ah.Libraries.
InventoryModel local aV,aX={},{}for aY,aZ in aR.Containers do if not aZ.
IsCarried or aZ.IsGround or not aT.isOpen(aZ)then continue end table.insert(aV,{
Id=aZ.Id,Width=aZ.Size[1],Height=aZ.Size[2]})for a_,a0 in aZ.Occupants do if not
a0.Destroyed and a0.GridPosition and a0.GridSize then table.insert(aX,{Id=a0.Id,
Name=tostring(a0.Name),Group=`{a0.Type}/{a0.SubType}`,Width=a0.GridSize[1],
Height=a0.GridSize[2],Rotated=a0.Rotated==true,CanTurn=a0.IconRotationDirection
~=0,Fixed=aT.hasContents(a0)==true or aT.isHandCarried(a0)==true,Container=aZ.Id
,X=a0.GridPosition[1],Y=a0.GridPosition[2]})end end end return aV,aX end local
aT=function(aT)local aV={}for aX,aY in aT.Containers do if aY.IsCarried and not
aY.IsGround then for aZ,a_ in aY.Occupants do local a0,a1=tonumber(a_.Amount),
tonumber(a_.Capacity)if not a_.Destroyed and a_.Type=='Ammo'and a_.SubType~=
'Magazine'and a0 and a1 and a0>0 and a0<a1 then aV[a_.Name]=aV[a_.Name]or{}table
.insert(aV[a_.Name],{Id=a_.Id,Amount=a0,Capacity=a1})end end end end local aX,aY
={},0 for aZ,a_ in aV do table.sort(a_,function(a0,a1)return a0.Amount>a1.Amount
end)local a0,a1=1,#a_ while a0<a1 do local a2,a3=a_[a0],a_[a1]local a4=math.min(
a2.Capacity-a2.Amount,a3.Amount)table.insert(aX,{'Craft',a2.Id,a3.Id})a2.Amount
+=a4 a3.Amount-=a4 if a3.Amount<=0 then a1-=1 aY+=1 end if a2.Amount>=a2.
Capacity then a0+=1 end end end if#aX>0 then aP(aT,aX)task.wait(0.2)end return
aY end function aq.Organize()aQ(function(aV)local aX=aj()if not aX or aX.
UsingItem~=false then al('Finish using your item first.','info')return end local
aY=aT(aV)local aZ=0 for a_=1,3 do local a0,a1=aR(aV)local a2,a3=ag.Plan(a0,a1)if
#a2==0 then if a3 and aZ==0 then al(
'Too full to rearrange. Drop something and try again.','info')return end break
end local a4={}for a5,a6 in a2 do table.insert(a4,{'Move',a6.Id,a6.Container,{a6
.X,a6.Y},a6.Rotated})end local a5=aP(aV,a4)aZ+=a5 if a5==#a4 then break end task
.wait(0.3)end al(if aZ==0 and aY==0 then'Your inventory is already organized.'
else'Inventory organized.','check')end)end ad.OnCleanup(function()for aV in ar
do at(aV)end az()end)end end function a.ab()local aa=game:GetService'Players'
local ab=game:GetService'RunService'local ac=game:GetService'GuiService'local ad
=a.load'd'local ae=a.load'b'local af=a.load'y'local ag=a.load'h'local ah=ad.
Flags local ai=aa.LocalPlayer local aj=ad.Notify local ak=function(ak)return if
ak.DisplayName~=ak.Name then`{ak.DisplayName} (@{ak.Name})`else ak.Name end
return function(al)local am local an=false af.NewThread(function()while true do
local aq,ar=pcall(function()local aq=ag.Interface.Hotbar local ar=aq:GetTop()if
not ar then return nil end local as=aq.Gui:FindFirstAncestorWhichIsA'ScreenGui'
return ar+(if as and not as.IgnoreGuiInset then ac:GetGuiInset().Y else 0)end)if
aq then am=ar elseif not an then an=true warn(`[Onyx] notification position: {ar
}`)end task.wait(0.2)end end)ad.Window.NotifyLimit=function()return am end ad.
OnCleanup(function()ad.Window.NotifyLimit=nil end)af.NewThread(function()local
aq=false while true do task.wait(0.25)local ar,as,at=pcall(function()local ar=ag
.Classes.Players.get()local as=ar and ar.Character and ar.Character.Health local
at=as and as:Get()return at and at/math.max(as.Max or 100,1),at end)if ar and as
and as>0 then local au=ah['Misc/LowHealth/Threshold'].Value/100 if as>=au+0.1
then aq=false elseif as<au and not aq and ah['Misc/LowHealth'].Value then aq=
true aj{Text=`Low health: {math.round(at)} left`,Icon='info'}end else aq=false
end end end)af.NewThread(function()local aq,ar={},{}while true do task.wait(0.5)
local as=ai.Character and ai.Character:FindFirstChild'HumanoidRootPart'local at=
ah['Misc/NearbyPlayer/Range'].Value local au=os.clock()for av,aw in aa:
GetPlayers()do local ax=aw~=ai and as and aw.Character and aw.Character:
FindFirstChild'HumanoidRootPart'local az=ax and(ax.Position-as.Position).
Magnitude if az and az<=at then if not aq[aw]then aq[aw]=true local aA=false
pcall(function()aA=ag.Interface.PlayerList:IsSquadCharacter(aw.Character)end)if
ah['Misc/NearbyPlayer'].Value and not aA and au-(ar[aw]or-math.huge)>30 then ar[
aw]=au aj{Text=`{ak(aw)} is nearby  |  {math.round(az)} studs`,Icon='user'}end
end else aq[aw]=nil end end for av,aw in{aq,ar}do for ax in aw do if not ax.
Parent then aw[ax]=nil end end end end end)af.Connection(aa.PlayerAdded:Connect(
function(aq)if ah['Misc/JoinAlerts'].Value then aj(`{ak(aq)} joined`,'user')end
end))af.Connection(aa.PlayerRemoving:Connect(function(aq)if ah['Misc/JoinAlerts'
].Value and aq~=ai then aj(`{ak(aq)} left`,'user')end end))local aq,ar,as,at={},
{},{},{}local au={}local av=4 ag.StaffRanks=aq local aw=function()if not ah[
'Misc/Staff/Alert'].Value then return end for aw,ax in aq do if not at[aw]then
at[aw]=true aj{Text=`Staff in the server: {ak(aw)}, {ax}`,Icon='user'}if ah[
'Misc/Staff/Leave'].Value then ai:Kick(`Left because a staff member is here: {
ak(aw)}, {ax}`)end end end if ah['Misc/Staff/Unload'].Value and next(aq)then ad.
Unload()end end local ax=function(ax)local az,aA,aC=false,false task.spawn(
function()aA,aC=pcall(ag.Configs.Staff,ax)az=true end)while not az do task.wait(
)end return aA,aC end local az=function(az)if az==ai or ar[az]or as[az]or os.
clock()-(au[az]or-math.huge)<av then return end as[az]=true local aA,aC=ax(az)as
[az]=nil if not aA or not az.Parent then au[az]=os.clock()return end ar[az]=true
if aC then aq[az]=aC local aD=ag.StaffList if aD then aD:SetTag(az,aC,true,true)
aD:Refresh()end end aw()end ag.StaffCheck=function()table.clear(at)for aA,aC in
aa:GetPlayers()do task.spawn(az,aC)end aw()end ad.OnCleanup(function()ag.
StaffCheck=nil end)af.Connection(aa.PlayerAdded:Connect(function(aA)task.spawn(
az,aA)end))af.Connection(aa.PlayerRemoving:Connect(function(aA)ar[aA],as[aA],aq[
aA],at[aA],au[aA]=nil,nil,nil,nil,nil end))af.NewThread(function()while true do
for aA,aC in aa:GetPlayers()do if not ar[aC]and aC~=ai then task.spawn(az,aC)end
end aw()task.wait(1)end end)af.NewThread(function()while true do task.wait(0.25)
local aA=ag.StaffList if aA then local aC=false for aD,aE in aq do if aD.Parent
and aA:SetTag(aD,aE,true,true)then aC=true end end if aC then aA:Refresh()end
end end end)local aA=ag.Interface.DeathScreen local aC=aA.Start local aD,aE=15,
45 local aF local aG local aH,aI local aJ={}local aK=function(aK)if _P.cfg==
'Debug'then table.insert(aJ,`{os.date'%X'}  {aK}`)while#aJ>60 do table.remove(aJ
,1)end pcall(writefile,'Onyx/spawnlog.txt',table.concat(aJ,'\n'))end end local
aL=0 local aM=function(aM,aN)local aO,aP=pcall(function()local aO=ag.Classes.
Players.get()local aP=aO and aO.Character local aQ=aN:FindFirstChild
'HumanoidRootPart'return`character {aM}: in the world {aN:IsDescendantOf(
workspace)}, `..`anchored {aQ and aQ.Anchored}, the one you hold {aP~=nil and aP
.Instance==aN}, `..`the one Roblox says is yours {ai.Character==aN}`end)aK(if aO
then aP else`character {aM}: could not look: {aP}`)end local aN for aO,aP in ae.
GetUpvalues(ag.Libraries.Network.Add)do if type(aP)=='table'and type(rawget(aP,
'Load Character'))=='function'then aN=aP break end end if aN then local aO=aN[
'Load Character']local function aP(aQ)aG=os.clock()if aH and os.clock()-aH<aE
then aK[[another character arrived while one is being built: it waits its turn]]
aI=aQ task.delay(aE,function()if aI==aQ then aI,aH=nil,nil aP(aQ)end end)return
end while aQ do aH,aI=os.clock(),nil aL+=1 local aR,aT=aL,aQ.Instance aK(`character {
aR} arrived`)local aV,aX=pcall(aO,aQ)if aV then pcall(function()local aY=ag.
Libraries.Interface if aY:IsVisible'DeathScreen'then aY:Hide'DeathScreen'aK(`character {
aR}: took the death screen away`)end end)end aK(if aV then`character {aR} built`
else`character {aR} failed to build: {aX}`)task.delay(5,aM,aR,aT)task.delay(40,
aM,aR,aT)aQ=aI if not aV then warn('[Onyx] loading your character:',aX)end end
aH=nil end aN['Load Character']=aP ad.OnCleanup(function()if aN['Load Character'
]==aP then aN['Load Character']=aO end end)else warn
"[Onyx] respawn: the game's load message was not found"end local aO=function()
local aO,aP=pcall(ag.Libraries.Cameras.GetCamera,ag.Libraries.Cameras,'Corpse')
return if aO then aP else nil end local aP=function()local aP=ag.Classes.Players
.get()return aP~=nil and aP.Character~=nil end local aQ=function(aQ)local aR=os.
clock()task.spawn(function()pcall(function()ag.Interface.DamageCorners:Clear()
end)pcall(function()ag.Libraries.Network:Fetch'Death Sequence Complete'end)if aF
==aQ and not aP()then local aT,aV=pcall(ag.Classes.Players.playButtonPress)if
not aT then warn('[Onyx] instant respawn:',aV)end end end)while aF==aQ and not
aP()do if aG and aG>=aR then if os.clock()-aG>=aE then break end elseif os.
clock()-aR>=aD then break end task.wait(0.1)end if aF==aQ and not aP()then aF=
nil aK'no character in time: showing the death screen'aj(
'The server did not respawn you, here is the death screen.','info')aC(aA)end end
aA.Start=function(aR,...)local aT=aO()if ah['Misc/FastRespawn'].Value and aT and
aF==aT.StartTime then return end return aC(aR,...)end af.Connection(ab.Heartbeat
:Connect(function()if not ah['Misc/FastRespawn'].Value then return end local aR=
aO()if aR and aR.Enabled and aR.StartTime and aF~=aR.StartTime and os.clock()-aR
.StartTime>=ah['Misc/FastRespawn/Delay'].Value then aF=aR.StartTime task.spawn(
aQ,aF)end end))ad.OnCleanup(function()aF=nil aA.Start=aC end)ag.FixRespawn=
function()pcall(function()ag.Interface.Fade:SetText''end)pcall(function()ag.
Interface.Fade:Fade(1,0.3)end)local aR=ag.Classes.Players.get()if aR and aR.
Character then pcall(function()ag.Libraries.Cameras:SetCurrent'Character'end)aj(
'You are in the world. The loading screen is cleared.','info')return end local
aT,aV=pcall(function()ag.Interface.MainMenu:Start('Home',ag.Classes.Players.
playButtonPress)end)if aT then aj('No character yet. Press Play to spawn again.'
,'info')else warn('[Onyx] fix respawn screen:',aV)aj(
'The loading screen is cleared, but the menu would not open.','info')end end ad.
OnCleanup(function()ag.FixRespawn=nil end)local aR,aT=2.5,14 local aV,aX=false
local aY=function()local aY,aZ=pcall(function()local aY=ag.Interface.Fade.Gui.
Cover return if aY.Visible and aY.GroupTransparency<0.9 then aY.TextCanvas.Label
.Text else''end)return if aY then aZ else''end af.NewThread(function()while true
do task.wait(0.5)if not ah['Misc/AutoFixLoading'].Value or aY()~=
'LOADING CHARACTER...'then aX,aV=nil,false continue end aX=aX or os.clock()local
aZ=os.clock()-aX local a_=ag.Classes.Players.get()if a_ and a_.Character then if
aZ>=aR then ag.FixRespawn()aX,aV=nil,false end elseif aZ>=aT and not aV and not
aH then aV=true ag.FixRespawn()end end end)local aZ=aN and aN[
'Prompt Invite To Squad']local a_,a0=pcall(function()local a_=debug.getupvalue(
aZ,1)assert(type(debug.getupvalue(a_,1))=='table')assert(type(debug.getupvalue(
a_,2))=='boolean')assert(type(debug.getupvalue(a_,3))=='table')return a_ end)if
a_ then local a1=false local a2=function(a2)local a3,a4=debug.getupvalue(a0,1),
debug.getupvalue(a0,2)local a5=debug.getupvalue(a0,3)if a4 or(a3[a2]and os.
clock()-a3[a2]<30)then return false end for a6,a7 in a5 do if a7.Player==a2 then
return false end end table.insert(a5,{Player=a2,ExpiresAt=0})return true end
local a3=function(a3,...)if not a1 and a3 and ah['Misc/InviteBlocker'].Value
then local a4,a5=pcall(a2,a3)if a4 and a5 then return elseif not a4 then warn(
'[Onyx] invite blocker:',a5)end end return aZ(a3,...)end aN[
'Prompt Invite To Squad']=a3 ad.OnCleanup(function()a1=true if aN[
'Prompt Invite To Squad']==a3 then aN['Prompt Invite To Squad']=aZ end end)else
warn[[[Onyx] invite blocker: the game's invite handling was not found]]end end
end function a.ac()game:GetService'Players'local aa=game:GetService'RunService'
local ab=game:GetService'UserInputService'local ac=game:GetService
'CollectionService'local ad=a.load'd'local ae=a.load'b'local af=a.load'y'local
ag=a.load'h'local ah=ad.Flags return function(ai)local aj=function()local aj=ag.
Classes.Players.get()local ak=aj and aj.Character if ak and not ak.Destroyed
then return ak end return nil end local ak=function(ak)if typeof(ak)~='EnumItem'
then return false end if ak.EnumType==Enum.KeyCode then return ab:IsKeyDown(ak)
end return ab:IsMouseButtonPressed(ak)end local al=function()return ag.Libraries
.Interface:IsVisible'MainMenu'==true end local am=false local an=0 local aq=
function(aq)local ar=aq.EquippedItem local as=ar and ar.Type=='Firearm'and ar.
KickbackWalk local at=aq.MoveImpulses if not as or not at then return end for au
=#at,1,-1 do if math.abs(at[au].Direction.Magnitude-as.Speed)<1e-3 then table.
remove(at,au)end end end local ar=function(ar)local as=ar.EquippedItem return
not(as and as.CanTurnCharacter and not ar.AtEaseInput and ar.MoveVector.Z>-0.707
)end local as=function(as)return ah['Misc/Actions/ShootSprint'].Value and am and
os.clock()-an<0.4 and not(as.Zooming or as.CrouchingInput or as.Climbing or as.
Sitting)and not(as.Shoving or as.Staggered or as.FallImpacting or as.UsingItem==
true and as.EquippedItem and as.EquippedItem.ConsumeConfig)and as.MoveVector.
Magnitude>0.01 and ar(as)end local at=function(at)local au=at.EquippedItem local
av=at.MoveState=='Falling'and ah['Misc/Actions/JumpAim'].Value local aw=(at.
MoveState=='Climbing'or at.MoveState=='Sitting')and ah[
'Misc/Actions/LadderEquip'].Value if not((av or aw)and at.AimingInput and au and
au.AimFieldOfView)then return false end if at.RunningInput and not(au.
CanTurnCharacter and not at.AtEaseInput and at.MoveVector.Z>-0.707)then return
false end if au.FireRateReloadingDisablesADS then local ax=workspace:
GetServerTimeNow()if(au.FireRateReloadDisablesADSDelay or 0)<ax-au.LastShot and
ax<au.NextShotValid then return false end end return true end local au=0 local
av=function(av,aw,...)local ax=rawget(av,'Unequip')rawset(av,'Unequip',function(
)end)local az,aA=pcall(aw,...)rawset(av,'Unequip',ax)if not az then error(aA,0)
end return aA end local aw=function(aw,ax,...)local az,aA=aw.Climbing,aw.
Mounting local aC,aD=aw.Dismounting,aw.Sitting aw.Climbing,aw.Mounting,aw.
Dismounting,aw.Sitting=false,false,false,false local aE,aF=pcall(ax,...)aw.
Climbing,aw.Mounting=az,aA aw.Dismounting,aw.Sitting=aC,aD if not aE then error(
aF,0)end return aF end local ax=function(ax)return ah['Misc/Actions/LadderEquip'
].Value and(ax.Climbing or ax.Mounting or ax.Dismounting or ax.Sitting)end local
az local aA=function()local aA=az if not aA then return end az=nil rawset(aA.
Spring,'StepTo',nil)rawset(aA.Falling,'Fire',nil)rawset(aA.Character,'Equip',nil
)rawset(aA.Character,'TryClimbing',nil)rawset(aA.Character,'TryVaulting',nil)
rawset(aA.Character,'SetSitting',nil)aA.Actions.Reload=aA.Reload pcall(function(
)aA.Sprinting:Disconnect()end)end local aC=function(aC)aA()local aD=aC.
MoveSpeedSpring local aE=aC.Falling local aF=aD.StepTo local aG=aE.Fire rawset(
aD,'StepTo',function(aH,aI,...)local aJ=ag.Configs.Character.MoveSpeeds if at(aC
)then aC.Zooming=true end if ag.FreeCamActive then aI=0 elseif not aC.
Rubberbanding then if ah['Misc/Actions/InventoryMove'].Value and al()and not(aC.
Shoving or aC.Staggered or aC.FallImpacting)then local aK=if aC.CrouchingInput
then'Crouching'elseif aC.RunningInput then'Running'else'Walking'aI=aJ[aK]end if
ah['Misc/Actions/AimSprint'].Value and aC.Zooming and am and aC.MoveVector.
Magnitude>0.01 then aI=aJ.Running end if as(aC)and not al()then aI=math.max(aI,
aJ.Running)aq(aC)end end return aF(aH,aI,...)end)rawset(aE,'Fire',function(aH,
...)if ah['Misc/Actions/UseFalling'].Value or(ag.Flying and ag.Flying())then
return end return aG(aH,...)end)local aH=aC.Equip rawset(aC,'Equip',function(aI,
aJ,...)if not ax(aI)then return aH(aI,aJ,...)end local aK=aw(aI,aH,aI,aJ,...)if
aK then aI.ClimbingReEquip=nil end return aK end)local aI=aC.TryClimbing rawset(
aC,'TryClimbing',function(aJ,...)if ag.Flying and ag.Flying()then return false
end if not ah['Misc/Actions/LadderEquip'].Value then return aI(aJ,...)end local
aK=av(aJ,aI,aJ,...)if aK then aJ.ClimbingReEquip=nil end return aK end)local aJ=
aC.TryVaulting rawset(aC,'TryVaulting',function(aK,...)if ag.Flying and ag.
Flying()then return false end return aJ(aK,...)end)local aK=aC.SetSitting
rawset(aC,'SetSitting',function(aL,...)if not ah['Misc/Actions/LadderEquip'].
Value then return aK(aL,...)end return av(aL,aK,aL,...)end)local aL=aC.Actions
local aM=aL.Reload aL.Reload=function(aN,...)if not ax(aN)then return aM(aN,...)
end return aw(aN,aM,aN,...)end am=aC.RunningInput==true az={Character=aC,Spring=
aD,Falling=aE,Actions=aL,Reload=aM,Sprinting=aC.SprintInputChanged:Connect(
function(aN)am=aN==true end)}end local aD=ag.Libraries.Vaulting local aE=aD.
GetVaultSequence aD.GetVaultSequence=function(aF,aG,aH,aI,aJ,aK,aL,...)if ah[
'Misc/Actions/InstantVault'].Value then aL=(aL or 1)*0.15 end return aE(aF,aG,aH
,aI,aJ,aK,aL,...)end local aF={}local aG=function(aG)if not aF[aG]then aF[aG]=
true ac:RemoveTag(aG,'Swim Surface')end end local aH=function()for aH in aF do
ac:AddTag(aH,'Swim Surface')end table.clear(aF)end local aI=function()local aI=
aj()if not aI or not aI.IsVehicleDriver or not aI.Vehicle then return false end
local aJ=ag.Classes.VehicleControler.get(aI.Vehicle)return aJ~=nil and aJ.Config
~=nil and aJ.Config.Physics~=nil and aJ.Config.Physics.BoatMode==true end local
aJ=function()if ah['Misc/Actions/NoSwim'].Value and not aI()then for aJ,aK in ac
:GetTagged'Swim Surface'do aG(aK)end elseif next(aF)then aH()end end local aK={}
local aL=function(aL,aM,aN)local aO=table.isfrozen(aL)if aO and not ae.Readonly
then return end if aO then setreadonly(aL,false)end aL.AimSpeed,aL.CameraZoom=aM
,aN if aO then setreadonly(aL,true)end end local aM=function()for aM,aN in aK do
pcall(aL,aM,aN[1],aN[2])end table.clear(aK)end local aN=function(aN)if not ah[
'Misc/Actions/InstantAim'].Value then if next(aK)then aM()pcall(aN.Animator.
RunAction,aN.Animator,'Refresh Tool Data')end return end local aO=aN.
EquippedItem local aP=aO and aO.Handling if not aP or aK[aP]or not(aP.AimSpeed
and aP.CameraZoom)then return end local aQ={aP.AimSpeed,aP.CameraZoom}aL(aP,{60,
1},{60,1})aK[aP]=aQ aN.Animator:RunAction'Refresh Tool Data'local aR=ag.
Libraries.Cameras:GetCamera'Character'if aR and aR.FovSpring then aR.FovSpring:
Retune(60,1)end end local aO={0,-1.4,-2.6}local aP=function(aP)local aQ=aP.
RootPart local aR=workspace.CurrentCamera if aP.MoveVector.Z>=0 or aP.Climbing
or aP.Sitting or aP.Vehicle or aP.Vaulting then return end local aT=aR.CFrame.
LookVector local aV=Vector3.new(aT.X,0,aT.Z)if aV.Magnitude<1e-3 then return end
local aX=RaycastParams.new()aX.FilterType=Enum.RaycastFilterType.Exclude aX.
FilterDescendantsInstances={aP.Instance,workspace:FindFirstChild'Effects'}aX.
RespectCanCollide=true for aY,aZ in aO do if workspace:Raycast(aQ.Position+
Vector3.new(0,aZ,0),aV.Unit*2.5,aX)then local a_=aP.Humanoid if a_:GetState()==
Enum.HumanoidStateType.Running then a_:ChangeState(Enum.HumanoidStateType.
Freefall)end local a0=aQ.AssemblyLinearVelocity aQ.AssemblyLinearVelocity=
Vector3.new(a0.X,ah['Misc/Spider/Speed'].Value,a0.Z)return end end end af.
Connection(aa.Stepped:Connect(function()local aQ=aj()if aQ and aQ.RootPart and
ah['Misc/Spider/Enabled'].Value then aP(aQ)end end))local aQ=false ag.
SprintReport=function()return aQ end local aR=function()local aR=aj()aJ()if not
aR then aQ=false aA()return end if not az or az.Character~=aR then aC(aR)end aN(
aR)local aT=ag.Configs.Keybinds.Character local aV=al()local aX=aR.Climbing or
aR.Sitting or aR.Vehicle if ah['Misc/Actions/InventoryMove'].Value and aV and
not ab:GetFocusedTextBox()then local aY=(if ak(aT.MoveRight.Key)then 1 else 0)-(
if ak(aT.MoveLeft.Key)then 1 else 0)local aZ=(if ak(aT.MoveBackwards.Key)then 1
else 0)-(if ak(aT.MoveForwards.Key)then 1 else 0)aR.MoveVector=Vector3.new(aY,0,
aZ)if aT.Sprint.Mechanism.Value=='Hold'then aR.RunningInput=ak(aT.Sprint.Key)end
end local aY,aZ=aR.UseItemInput,aR.AimingInput local a_=aR.EquippedItem if aY
and a_ and a_.Type=='Firearm'then an=os.clock()end if aT.Sprint.Mechanism.Value
=='Hold'then am=ak(aT.Sprint.Key)end local a0=ah['Misc/Actions/AlwaysSprint'].
Value if a0 then am=not aR.CrouchingInput end local a1=aR.MoveVector.Magnitude>
0.01 if not aX and not aR.CrouchingInput then if aZ then if ah[
'Misc/Actions/AimSprint'].Value then aR.RunningInput=false end elseif am and ah[
'Misc/Actions/ShootSprint'].Value then aR.RunningInput=true elseif a0 and a1 and
not aY then aR.RunningInput=true end end if as(aR)then aq(aR)end aQ=as(aR)or ah[
'Misc/Actions/AimSprint'].Value and aR.Zooming and am and a1 if ah[
'Misc/Actions/BunnyHop'].Value and not ag.FreeCamActive and not aX and not aV
and not(aR.Mounting or aR.Vaulting or aR.Rubberbanding)and not ab:
GetFocusedTextBox()and ak(aT.Jump.Key)then local a2=aR.Humanoid:GetState()local
a3=a2==Enum.HumanoidStateType.Running or a2==Enum.HumanoidStateType.
RunningNoPhysics or a2==Enum.HumanoidStateType.Landed if a3 and os.clock()-au>
0.2 then au=os.clock()aR.JumpDebounce=0 aR.JumpCharges=0 local a4,a5=pcall(aR.
Actions.Jump,aR,'Begin')if not a4 then warn('[Onyx] bunny hop: '..tostring(a5))
end end end if ag.FreeCamActive then aR.JumpDebounce=1 elseif ah[
'Misc/Actions/NoJumpCooldown'].Value then aR.JumpDebounce=0 aR.JumpCharges=0 end
end af.Connection(aa.Heartbeat:Connect(aR))local aT,aV=false local aX={[Enum.
HumanoidStateType.Running]=true,[Enum.HumanoidStateType.RunningNoPhysics]=true,[
Enum.HumanoidStateType.Landed]=true,[Enum.HumanoidStateType.Climbing]=true,[Enum
.HumanoidStateType.Seated]=true,[Enum.HumanoidStateType.Swimming]=true}af.
Connection(aa.Heartbeat:Connect(function()local aY=aj()if not aY or aX[aY.
Humanoid:GetState()]then aV,aT=nil,false else aV=aV or os.clock()end end))local
aY=function(aY)local aZ=aY.EquippedItem if not aZ then return true end if aZ.
BlocksJumpWhileHeld then return false end return not(aZ.BlocksJumpWhileUsed and(
aY.UsingItem or aZ.Reloading))end local aZ=function()local aZ=aj()if not aZ or
aT or not ah['Misc/Actions/AirJump'].Value then return end if not aV or os.
clock()-aV<0.15 then return end if ag.FreeCamActive or(ag.Flying and ag.Flying()
)or aZ.Sitting or aZ.Vehicle or aZ.Climbing or aZ.Vaulting or aZ.Mounting or aZ.
Rubberbanding or(al()and not ah['Misc/Actions/InventoryMove'].Value)or ab:
GetFocusedTextBox()or not aY(aZ)then return end local a_=aZ.Humanoid if a_:
GetState()~=Enum.HumanoidStateType.Freefall then return end local a0=ag.Configs.
Character.Jump.JumpPower local a1,a2=pcall(function()return aZ:HasPerk
'Athletic Gear'and ag.Configs.PerkTuning'Athletic Gear'.JumpPowerBoost end)if a1
and type(a2)=='number'then a0+=a2 end aT=true a_.JumpPower=a0 a_.UseJumpPower=
true a_:ChangeState(Enum.HumanoidStateType.Jumping)pcall(function()aZ.Animator:
RunAction('Jump',aZ.MoveState)end)end af.Connection(ab.InputBegan:Connect(
function(a_)if a_.KeyCode~=Enum.KeyCode.Unknown and a_.KeyCode==ag.Configs.
Keybinds.Character.Jump.Key then aZ()end end))af.Connection(ab.InputBegan:
Connect(function(a_)if a_.KeyCode==Enum.KeyCode.Unknown or not ah[
'Misc/Actions/InventoryMove'].Value then return end local a0=aj()if not a0 or a_
.KeyCode~=ag.Configs.Keybinds.Character.Jump.Key then return end if not al()or
ab:GetFocusedTextBox()or a0.Sitting or a0.Climbing then return end local a1=ag.
Libraries.Interface local a2=a1.IsVisible a1.IsVisible=function(a3,a4,...)if a4
=='MainMenu'then return false end return a2(a3,a4,...)end local a3,a4=pcall(
function()a0.Actions.Jump(a0,'Begin')a0.Actions.Jump(a0,'End')end)a1.IsVisible=
a2 if not a3 then warn('[Onyx] inventory jump: '..tostring(a4))end end))ad.
OnCleanup(function()ag.SprintReport=nil aA()aD.GetVaultSequence=aE aH()aM()end)
end end function a.ad()local aa=game:GetService'GuiService'local ab=game:
GetService'UserInputService'local ac=a.load'd'local ad=a.load'y'local ae=a.load
'h'local af=ac.Flags local ag=Enum.UserInputType.MouseButton2 local ah,ai=6,0.5
local aj=3 local ak=5000 local al,am='Onyx Map Teleport',100 local an=15 return
function()local aq,ar=false,false local as,at,au local av=function(av,...)local
ax task.spawn(function(...)ax=table.pack(pcall(av,...))end,...)if not ax then
return nil end if not ax[1]then warn(`[Onyx] map teleport: {ax[2]}`)return nil
end return table.unpack(ax,2,ax.n)end local ax=function()local ax=ae.Classes.
Players.get()return ax and ax.Character end local az=function(az)return ax()==az
and az.Health:Get()>0 end local aA=function(aA,aC)local aD,aE=aA.
AbsolutePosition,aA.AbsoluteSize return aC.X>=aD.X and aC.Y>=aD.Y and aC.X<=aD.X
+aE.X and aC.Y<=aD.Y+aE.Y end local aC=function(aC)return av(function()local aD=
ae.Interface.Map local aE=aD:GetWorldPointAt(aC)if not aE then return nil end
local aF=aC-aa:GetGuiInset()local aG=aD.Gui:FindFirstChild('DragBin',true)local
aH,aI,aJ=(math.huge)for aK,aL in(if aG then aG:GetChildren()else{})do local aM=
aL:FindFirstChild'TextLabel'if aM and aM:FindFirstChild'Bright'and aL.Visible
and(aA(aL,aF)or aA(aM,aF))then local aN=(aL.AbsolutePosition+aL.AbsoluteSize*aL.
AnchorPoint-aF).Magnitude if aN<aH then aI,aJ,aH=aL,aM.Text,aN end end end if
not aI then return aE,nil end local aK,aL=aD.getMapPos(Vector3.zero),aD.
getMapPos(Vector3.new(10000,0,10000))local aM=aI.Position local aN=Vector3.new((
aM.X.Scale-aK.X)/(aL.X-aK.X)*10000,0,(aM.Y.Scale-aK.Y)/(aL.Y-aK.Y)*10000)aJ=
string.gsub(string.gsub(aJ,'<[^>]->',''),'%s+',' ')return aN,string.match(aJ,
'^%s*(.-)%s*$')end)end local aD=function(aD)local aE=workspace.Map local aF=
RaycastParams.new()aF.FilterType=Enum.RaycastFilterType.Include aF.
FilterDescendantsInstances={aE.Elements,aE.Terrain}aF.RespectCanCollide=true
local aG,aH=Vector3.new(aD.X,ak,aD.Z),Vector3.new(0,-2*ak,0)local aI=workspace:
Raycast(aG,aH,aF)if not aI then return nil,'There is no ground there.'end local
aJ=aE:FindFirstChild'Water'if aJ then local aK=RaycastParams.new()aK.FilterType=
Enum.RaycastFilterType.Include aK.FilterDescendantsInstances={aJ}local aL=
workspace:Raycast(aG,aH,aK)if aL and aL.Position.Y>aI.Position.Y+aj then return
nil,'That spot is water.'end end if aI.Normal.Y<0.6 then return nil,
'That spot is too steep to stand on.'end return aI.Position+Vector3.new(0,aj,0)
end local aE=function(aE,aF)local aG=false local aH=function(aH)if aG then
return end aG=true local aI,aJ=pcall(aF,aH)if not aI then warn(`[Onyx] map teleport: {
aJ}`)end end local aI=av(function()ae.Libraries.World:Set(aE,al,am,true):
Connect(function()aH(true)end)return true end)if aI then task.delay(an,aH,false)
else aH(false)end return function()while not aG do task.wait()end end end local
aF=function()local aF=au if not aF then return nil end au=nil local aG=function(
)if aF.Root.Parent then aF.Root.Anchored=aF.Anchored end aF.Teleport.Hold(false)
end if not az(aF.Character)then aG()return nil end return aE(aF.Root.Position,aG
)end local aG=function(aG,aH,aI)local aJ,aK=ax(),ae.Teleport if ar or aq or not
af['Misc/MapTeleport'].Value then return end if not aK then ac.Notify(
'The teleport is not ready yet.','info')return elseif not aJ or not aJ.RootPart
or aJ.Health:Get()<=0 then ac.Notify('Spawn in first.','info')return elseif aJ~=
aI then ac.Notify('You died since you asked, pick the spot again.','info')return
elseif aJ.Sitting or aJ.Vehicle then ac.Notify('Get out of the vehicle first.',
'info')return end ar=true ac.Notify('Looking at that spot. Nothing is lost yet.'
,'info')local aL=aJ.RootPart au={Character=aJ,Teleport=aK,Root=aL,Anchored=aL.
Anchored}aK.Hold(true)aL.Anchored=true aL.AssemblyLinearVelocity=Vector3.zero
local aM,aN,aO=false aE(aG,function(aP)aM=aP if aP then aN,aO=aD(aG)end end)()
local aP=aF()if aP then aP()end ar=false if aq or not af['Misc/MapTeleport'].
Value then return end if not az(aJ)then ac.Notify(
'You died first, the teleport is off.','info')elseif not aM then ac.Notify(
'The map there did not load, nothing was done.','info')elseif not aN then ac.
Notify(`{aO or'That spot could not be read.'} Nothing was done.`,'info')else aK.
VisitPoint(aN,if aH then`the {aH}`else'that spot')end end local aH=function(aH,
aI)av(function()if aI and(ae.Libraries.Interface:IsVisible'MainMenu'or(aH.
BinocularsEnabled or'')~='')then return end aH:RunInputActionIf('MapToggle',true
,aI)end)end local aI=function(aI,aJ)local aK=ax()if aq or not aK or not aK.
RootPart then return end if at then at.Close()at=nil end local aL=(aI-aK.
RootPart.Position)*Vector3.new(1,0,1)aH(aK,false)ac.Window:SetVisible(true)at=ac
.Window:Dialog{Title=if aJ then'Teleport To Event'else'Teleport To Map Spot',
Text=(if aJ then`{aJ}, `else'The spot you clicked, ')..`{math.floor(aL.Magnitude
+0.5)} studs away.\n\n`..
[[This kills you first (it keeps trying until the fall counts), and you lose what you carry. Once you have respawned you are taken there, on top of whatever is there, a roof included. Respawn yourself if you are not on Instant Respawn.]]
,Confirm='Kill And Teleport',Cancel='Cancel',Callback=function(aM)at=nil ac.
Window:SetVisible(false)if aM then task.spawn(aG,aI,aJ,aK)elseif az(aK)then aH(
aK,true)end end}end local aJ=function()if not af['Misc/MapTeleport'].Value or ar
or ac.Window.Visible or aa.MenuIsOpen or(ac.Window.ActiveDialog and ac.Window.
ActiveDialog~=at)or ab:GetFocusedTextBox()or ab:IsMouseButtonPressed(Enum.
UserInputType.MouseButton1)then return false end return av(function()local aJ=ae
.Configs.Keybinds.Character.Ping if aJ and aJ.Key==ag and not ab:IsKeyDown(Enum.
KeyCode.LeftControl)then return false end return ae.Libraries.Interface:
IsVisible'Map'and not ae.Interface.RadialMenu:IsBusy()end)==true end ad.
Connection(ab.InputBegan:Connect(function(aK)if aK.UserInputType==ag then as=if
aJ()then{At=ab:GetMouseLocation(),Time=os.clock()}else nil end end))ad.
Connection(ab.InputEnded:Connect(function(aK)local aL=as if aK.UserInputType~=ag
or not aL then return end as=nil local aM=ab:GetMouseLocation()if(aM-aL.At).
Magnitude>ah or os.clock()-aL.Time>ai or not aJ()then return end local aN,aO=aC(
aM)if aN then task.defer(aI,aN,aO)end end))ac.OnCleanup(function()aq,as=true,nil
aF()if at then at.Close()at=nil end end)end end function a.ae()local aa=game:
GetService'Players'local ab=game:GetService'CoreGui'local ac=game:GetService
'RunService'local ad=game:GetService'ReplicatedStorage'local ae=a.load'd'local
af=a.load'y'local ag=a.load'h'local ah=ae.Flags local ai=aa.LocalPlayer local aj
='Player'local ak='Hidden'return function()local al=ai.Name local am=ai.
DisplayName local an=ai.UserId local aq={}local ar={}local as={}local at={}local
au={}local av=0 local ax={Name=false,Avatar=false,Others=false,Faces=false,
Server=false}local az=aj local aA={}local aC={}local aD={}local aE={}local aF={}
local aG=0 local aH={}local aI=false local aJ=function(aJ,aK,aL)if not string.
find(aJ,aK,1,true)then return aJ end local aM={}local aN=1 local aO=1 while true
do local aP,aQ=string.find(aJ,aK,aO,true)if not aP then break end if not string.
find(string.sub(aJ,aP-1,aP-1),'[%w_]')and not string.find(string.sub(aJ,aQ+1,aQ+
1),'[%w_]')then table.insert(aM,string.sub(aJ,aN,aP-1))table.insert(aM,aL)aN=aQ+
1 end aO=aQ+1 end table.insert(aM,string.sub(aJ,aN))return table.concat(aM)end
local aK=function(aK,aL)local aM=string.match((string.gsub(aK,'<[^<>]*>','')),
'^%s*(.-)%s*$')return aM==aL or aM=='@'..aL end local aL=function(aL,aM)for aN,
aO in aD do aL=aJ(aL,aO[1],aO[2])end if aM~='Game'then for aN,aO in if aM==
'Menu'then aF else aC do local aP=aO[1]if string.find(aL,aP,1,true)and(aM==
'Roblox'or aK(aL,aP)or string.find(aL,aP..' (@',1,true))then aL=aJ(aL,aP,aO[2])
end end end return(string.gsub(aL,'[%w_]+',if aM=='Menu'then aE else aA))end
local aM=function()table.clear(aA)table.clear(aC)local aM=function(aM,aN,aO)aA[
aM]=aO if aN~=aM and aN~=''then table.insert(aC,{aN,aO})end end if ax.Others
then for aN,aO in au do aM(aO.Name,aO.DisplayName,aO.Alias)end end if ax.Name
then aM(al,am,az)end table.sort(aC,function(aN,aO)return#aN[1]>#aO[1]end)table.
clear(aE)table.clear(aF)for aN,aO in{string.upper,string.lower}do for aP,aQ in
aA do aE[aO(aP)]=aO(aQ)end end for aN,aO in aA do aE[aN]=aO end for aN,aO in aC
do table.insert(aF,aO)for aP,aQ in{string.upper,string.lower}do if aQ(aO[1])~=aO
[1]then table.insert(aF,{aQ(aO[1]),aQ(aO[2])})end end end end local aN=function(
aN)local aO=tonumber(string.match(aN,'[Ii]d=(%d+)'))return aO~=nil and((ax.
Avatar and aO==an)or(ax.Faces and au[aO]~=nil))end local aO=function(aO,aP,aQ,aR
)if aO[aP]then return end local aT={}aO[aP]=aT function aT.Look(aV)local aX=aP[
aQ]if aX~=aT.Shown then aT.Real=aX elseif not aV then return end aT.Shown=aR(aT.
Real)at[aT]=if aT.Shown~=aT.Real then true else nil if aX~=aT.Shown then aP[aQ]=
aT.Shown end end aT.Changed=aP:GetPropertyChangedSignal(aQ):Connect(aT.Look)aT.
Destroying=aP.Destroying:Connect(function()aT.Changed:Disconnect()aT.Destroying:
Disconnect()aO[aP]=nil at[aT]=nil end)aT.Look()end local aP=function()aM()for aP
,aQ in{aq,ar}do for aR,aT in aQ do pcall(aT.Look,true)end end end local aQ=
function(aQ,aR)for aT,aV in aQ do aV.Changed:Disconnect()aV.Destroying:
Disconnect()at[aV]=nil pcall(function()if aT[aR]==aV.Shown and aV.Shown~=aV.Real
then aT[aR]=aV.Real end end)end table.clear(aQ)end local aR={}for aT,aV in{
'Menu','Roblox','Game'}do aR[aV]=function(aX)return aL(aX,aV)end end local aT=
function(aT)return if aN(aT)then''else aT end local aV=function(aV,aX)local aY=
aV.ClassName if aY=='TextLabel'or aY=='TextButton'or(aY=='TextBox'and not aV.
TextEditable)then local aZ=ae.Window.Screen local a_=if aZ and aV:
IsDescendantOf(aZ)then'Menu'elseif aX==ab then'Roblox'else'Game'aO(aq,aV,'Text',
aR[a_])elseif(ax.Avatar or ax.Faces)and(aY=='ImageLabel'or aY=='ImageButton')
then aO(ar,aV,'Image',aT)end end local aX=function(aX,aY)pcall(aV,aX,aY)end
local aY=function(aY,aZ)for a_,a0 in aY:GetDescendants()do if a_%1500==0 then
task.wait()end if aG~=aZ then return end aX(a0,aY)end end local aZ=function()aG
+=1 for aZ,a_ in as do a_:Disconnect()end table.clear(as)table.clear(aH)aQ(aq,
'Text')aQ(ar,'Image')end local a_=function()local a_=aG local a0={ab,ai:
FindFirstChildOfClass'PlayerGui'}local a1=ae.Window.Screen if a1 and not a1:
IsDescendantOf(ab)then table.insert(a0,a1)end aM()for a2,a3 in a0 do table.
insert(aH,a3)table.insert(as,a3.DescendantAdded:Connect(function(a4)aX(a4,a3)end
))aY(a3,a_)if aG~=a_ then return end end end local a0=function()task.spawn(
function()local a0,a1=pcall(function()local a0=ag.Libraries.ServerNames local a1
=game.JobId local a2={}if a1~=''then local a3=a0:ForJob(a1)table.insert(a2,{a1,
ak})table.insert(a2,{a3,ak})table.insert(a2,{string.upper(a3),string.upper(ak)})
table.insert(a2,{a0:ShortId(a1),ak})end local a3=ad:FindFirstChild
'Server Location'if a3 then local a4=a3:GetAttribute'Area'local a5=if a4 then`{
a4} | {a3:GetAttribute'City'or'?'}, {a3:GetAttribute'State'or'?'}, {a3:
GetAttribute'CountryCode'or'?'}`else a3.Value if type(a5)=='string'and a5~=''
then table.insert(a2,{a5,ak})end end table.clear(aD)for a4,a5 in a2 do table.
insert(aD,a5)end aI=true end)if not a0 then warn(`[Onyx] hide server name: {a1}`
)end end)end local a1=function(a1)local a2=string.match((string.gsub(a1,'[<>&]',
'')),'^%s*(.-)%s*$')return if a2==''then aj else a2 end local a2=function(a2)if
a2==ai or au[a2.UserId]then return end av+=1 au[a2.UserId]={Name=a2.Name,
DisplayName=a2.DisplayName,Alias=`{aj} {av}`}end for a3,a4 in aa:GetPlayers()do
a2(a4)end af.Connection(aa.PlayerAdded:Connect(function(a3)a2(a3)if ax.Others
then aP()end end))local a3=ag.ShownName ag.ShownName=function(a4,a5)if a4==ai
then if ax.Name then return az end elseif ax.Others then a2(a4)return au[a4.
UserId].Alias end return a3(a4,a5)end af.Connection(ac.PreRender:Connect(
function()for a4 in at do pcall(a4.Look)end end))ae.OnCleanup(function()ag.
ShownName=a3 aZ()end)local a4=''af.NewThread(function()while true do local a5=ah
['Misc/Privacy'].Value==true local a6=a5 and ah['Misc/Privacy/Avatar'].Value==
true local a7=ah['Misc/Privacy/Others'].Value==true local a8=a7 and ah[
'Misc/Privacy/Faces'].Value==true local a9=ah['Misc/Privacy/Server'].Value==true
local b=a1(tostring(ah['Misc/Privacy/Name'].Value or''))local ba=`{a5} {a6} {a7} {
a8} {a9} {b}`if ba~=a4 then a4=ba local bb=(a6 and not ax.Avatar)or(a8 and not
ax.Faces)local bc=a9 and(not ax.Server or#aD==0)ax.Name,ax.Avatar,ax.Others,ax.
Faces,ax.Server=a5,a6,a7,a8,a9 az=b if not a9 then table.clear(aD)elseif bc then
a0()end local bd,be=pcall(function()if not(a5 or a7 or a9)then aZ()elseif#as==0
then a_()else aP()if bb then for bd,be in table.clone(aH)do aY(be,aG)end end end
end)if not bd then warn(`[Onyx] hide names: {be}`)end elseif aI then aI=false
aP()end task.wait(0.2)end end)end end function a.af()local aa=game:GetService
'Players'local ab=game:GetService'RunService'local ac=game:GetService
'UserInputService'local ad=game:GetService'HttpService'local ae=a.load'd'local
af=a.load'b'local ag=a.load'y'local ah=a.load'h'local ai=ae.Flags local aj=aa.
LocalPlayer local ak=0.004 return function(al)local am,an=0,-0.25 local aq local
ar local as={}local at=function()local at=ah.Libraries.Cameras:GetCurrent()
return at and at.Instance end local au=function()if ar then local au=ar.Camera
au.CFrame,au.Focus,au.FieldOfView=ar.CFrame,ar.Focus,ar.FieldOfView ar=nil ah.
RealView=nil end end local av=0.25 local ax,az=0 local aA=function()for aA in as
do aA.LocalTransparencyModifier=0 end table.clear(as)az=nil end local aC=
function(aC)if aC:IsA'BasePart'or aC:IsA'Decal'or aC:IsA'ParticleEmitter'then as
[aC]=true if aC.LocalTransparencyModifier~=1 then aC.LocalTransparencyModifier=1
end end end local aD=function(aD)aC(aD)for aE,aF in aD:GetDescendants()do aC(aF)
end end local aE=function(aE,aF)local aG=os.clock()if az==aE and aG-ax<av then
return end az,ax=aE,aG aC(aF)local aH=aF:FindFirstChild'Face'if aH then aC(aH)
end local aI,aJ=aE:FindFirstChild'Hair',aE:FindFirstChild'Equipment'if aI then
aD(aI)end for aK,aL in if aJ then aJ:GetChildren()else{}do local aM=aL:
GetAttribute'EquipSlot'if aM=='Hat'or aM=='Accessory'then aD(aL)elseif aL:
GetAttribute'Is3DClothing'then local aN=aL:FindFirstChild'Head'if aN then aD(aN)
end end end end local aF,aG=(Vector3.zero)local aH,aI=false,'Onyx Free Cam'ah.
FreeCamActive=false local aJ=function()aG,aF=nil,Vector3.zero ah.FreeCamActive=
false au()ah.SpectatePosition=nil local aJ=at()if aJ then pcall(ah.Libraries.
World.Set,ah.Libraries.World,aJ.CFrame.Position,'Camera',1)end end local aK=
function(aK,aL)if not aH then local aM=ah.Libraries.Cameras:GetCamera'Character'
if aM and aM.AddPanningBlockCase then aH=true aM:AddPanningBlockCase(function()
return not ah.FreeCamActive end,aI)end end if not aG then local aM=aK.CFrame
local aN,aO=aM:ToOrientation()aG,an,am=aM.Position,aN,aO end ah.FreeCamActive=
true local aM=CFrame.fromOrientation(an,am,0)local aN=Vector3.zero if not ac:
GetFocusedTextBox()then local aO=function(aO,aP)return(if ac:IsKeyDown(aO)then 1
else 0)-(if ac:IsKeyDown(aP)then 1 else 0)end aN=aM.LookVector*aO(Enum.KeyCode.W
,Enum.KeyCode.S)+aM.RightVector*aO(Enum.KeyCode.D,Enum.KeyCode.A)+Vector3.yAxis*
aO(Enum.KeyCode.Space,Enum.KeyCode.LeftControl)if aN.Magnitude>0 then aN=aN.Unit
*ai['Misc/FreeCam/Speed'].Value if ac:IsKeyDown(Enum.KeyCode.LeftShift)then aN*=
ai['Misc/FreeCam/Boost'].Value end end end local aO=ai['Misc/FreeCam/Smoothing']
.Value aF=if aO>0 then aF:Lerp(aN,1-math.exp(-aL/(aO*0.3)))else aN aG+=aF*aL if
not ar then ar={Camera=aK,CFrame=aK.CFrame,Focus=aK.Focus,FieldOfView=aK.
FieldOfView}ah.RealView=ar end ah.SpectatePosition=aG aK.CFrame=aM+aG end local
aL=function()aA()au()aq=nil ah.SpectatePosition=nil local aL=at()if aL then
pcall(ah.Libraries.World.Set,ah.Libraries.World,aL.CFrame.Position,'Camera',1)
end end ag.Connection(ac.InputChanged:Connect(function(aM)if aM.UserInputType~=
Enum.UserInputType.MouseMovement or not(aq or aG)then return end am-=aM.Delta.X*
ak an=math.clamp(an-aM.Delta.Y*ak,-1.4,1.4)end))ab:BindToRenderStep(
'Onyx Spectate Restore',Enum.RenderPriority.First.Value,au)ab:BindToRenderStep(
'Onyx Spectate',Enum.RenderPriority.Last.Value,function(aM)local aN=ah.
SpectateTarget if not aN and not aq and not aG and not ai['Misc/FreeCam/Enabled'
].Value then return end local aO=at()if aN and aN.Parent~=aa then aN,ah.
SpectateTarget=nil,nil end if ai['Misc/FreeCam/Enabled'].Value and not aN and aO
then if aq then aL()end aK(aO,aM)return end if aG then aJ()end local aP=aN and
aN~=aj and aN.Character local aQ=aP and aP:FindFirstChild'HumanoidRootPart'local
aR=aP and aP:FindFirstChild'Head'if not aO or not aQ or not aR then if aq then
aL()end return end if aq~=aN then aA()aq=aN local aT,aV=aQ.CFrame:ToOrientation(
)am,an=aV,-0.25 end local aT,aV if ai['Misc/Spectate/View'].Value==
'First Person'then aE(aP,aR)aT=aR.CFrame*CFrame.new(0,0.15,-0.6)aV=80 else aA()
local aX=aQ.Position+Vector3.new(0,1.5,0)local aY=CFrame.fromOrientation(an,am,0
)local aZ=ai['Misc/Spectate/Distance'].Value local a_=RaycastParams.new()a_.
FilterType=Enum.RaycastFilterType.Exclude a_.FilterDescendantsInstances={aP,aj.
Character,workspace:FindFirstChild'Effects'}local a0=workspace:Raycast(aX,aY.
LookVector*-aZ,a_)if a0 then aZ=math.max(1,(a0.Position-aX).Magnitude-0.5)end aT
=CFrame.new(aX)*aY*CFrame.new(0,0,aZ)aV=70 end if not ar then ar={Camera=aO,
CFrame=aO.CFrame,Focus=aO.Focus,FieldOfView=aO.FieldOfView}ah.RealView=ar end ah
.SpectatePosition=aQ.Position aO.CFrame=aT aO.FieldOfView=aV end)local aM={Root=
nil}local aN={}local aO={}do local aP for aQ,aR in af.GetUpvalues(ah.Libraries.
Network.Add)do if type(aR)=='table'and rawget(aR,'Replication Update')then aP=aR
break end end local aQ=function(aQ,aR)local aT=aP and aP[aQ]if type(aT)~=
'function'then warn(`[Onyx] spectate panel: no handler for "{aQ}"`)return end
local aV=function(...)local aV=table.pack(aT(...))pcall(aR,...)return table.
unpack(aV,1,aV.n)end aP[aQ]=aV ae.OnCleanup(function()if aP[aQ]==aV then aP[aQ]=
aT end end)end aQ('Replication Update',function(aR,aT,aV,aX,aY)if aR==aM.Root
then aM.CFrame,aM.Velocity,aM.Ping=aV,aX,aY end end)aQ('Replicate Shot',function
(aR,aT)local aV=aR and aR.Character if aV then local aX=aN[aV]aN[aV]={Count=(aX
and aX.Count or 0)+1,At=os.clock(),Weapon=aT}end end)aQ('Inspect Watch Changed',
function(aR,aT)aO[aR]=aT==true or nil end)end local aP={EquippedItem='Item',
AtEase='At Ease',FirstPerson='First Person',ShoulderSwap='Shoulder Swap',
InventorySearch='Searching',CleanGun='Gun Cleaning Kit',Ninja='Padded Soles',
LookDirection='Looking',GroundMaterial='Standing On',GroundSoundLoop=
'Ground Sound',GroundVelocity='Ground Speed',MoveState='Move State',UserId=
'User ID'}local aQ={'MoveState','LookDirection','AtEase','FirstPerson',
'ShoulderSwap','Zooming','Binoculars','Light','InventorySearch','CleanGun',
'Ninja','GroundMaterial','GroundSoundLoop','GroundVelocity'}local aR={'N','NE',
'E','SE','S','SW','W','NW'}local aT=function(aT)return aP[aT]or(string.gsub(
tostring(aT),'(%l)(%u)','%1 %2'))end local aV=function(aV)local aX=ah.Configs.
ItemData[aV]return if type(aX)=='table'and aX.DisplayName then aX.DisplayName
else aV end local function aX(aY)local aZ=typeof(aY)if aY==nil or aY==''or aY==
'__NIL,'then return'None'elseif aZ=='boolean'then return if aY then'Yes'else'No'
elseif aZ=='number'then return tostring(math.round(aY*100)/100)elseif aZ==
'string'then return aV(aY)elseif aZ=='Vector3'then return`{math.round(aY.X)}, {
math.round(aY.Y)}, {math.round(aY.Z)}`elseif aZ=='CFrame'then return aX(aY.
Position)elseif aZ=='table'then local a_={}for a0,a1 in aY do table.insert(a_,`{
a0}: {aX(a1)}`)end table.sort(a_)return if#a_>0 then table.concat(a_,', ')else
'None'end return tostring(aY)end local aY=function(aY)local aZ=math.deg(math.
atan2(aY.X,-aY.Z))%360 local a_=math.round(math.deg(math.asin(math.clamp(aY.Unit
.Y,-1,1))))local a0=if a_>0 then`{a_} up`elseif a_<0 then`{-a_} down`else'level'
return`{aR[math.floor((aZ+22.5)/45)%8+1]} {math.round(aZ)}, {a0}`end local aZ=
function(aZ)local a_={}local a0=aZ:FindFirstChild'Animator'for a1,a2 in if a0
then a0:GetChildren()else{}do local a3,a4=pcall(function()if a2:GetAttribute
'IsTable'then return if a2.Value=='__NIL,'then nil else ad:JSONDecode(a2.Value)
end return a2.Value end)if a3 then a_[a2.Name]=if a4==nil then''else a4 end end
return a_ end local a_=function(a_)local a0=ah.Interface.PlayerList and ah.
Interface.PlayerList.IsSquadCharacter if typeof(a0)~='function'then return nil
end local a1,a2=pcall(debug.getupvalue,a0,1)return if a1 and type(a2)=='table'
then a2[a_.UserId]else nil end local a0=function(a0,a1)local a2=a1:
GetAttributes()local a3={}for a4 in a2 do table.insert(a3,a4)end table.sort(a3)
for a4,a5 in a3 do table.insert(a0,{aT(a5),aX(a2[a5])})end end local a1=function
(a1,a2,a3)local a4=aZ(a2)local a5={}local a6=function(a6)table.insert(a5,{a6})
end local a7=function(a7,a8,a9)table.insert(a5,{a7,a8,a9})end local a8=a4.
EquippedItem a4.EquippedItem=nil a6'Holding'if type(a8)=='table'and a8.ItemName
and a8.ItemName~=''then a7('Item',aV(a8.ItemName))local a9={}for b in a8 do if b
~='ItemName'then table.insert(a9,b)end end table.sort(a9)for b,ba in a9 do local
bb=a8[ba]if ba=='Attachments'and type(bb)=='table'then for bc,bd in bb do if bd
~=''then a7(aT(bc),aX(bd))end end else a7(aT(ba),aX(bb))end end else a7('Item',
'Nothing')end a6'State'local a9=function(a9)local b=a4[a9]if b==nil then return
end a4[a9]=nil if a9=='LookDirection'and typeof(b)=='Vector3'then a7(aT(a9),aY(b
))elseif a9=='GroundVelocity'and typeof(b)=='Vector3'then a7(aT(a9),`{math.
round(b.Magnitude)} st/s`)else a7(aT(a9),aX(b))end end for b,ba in aQ do a9(ba)
end local b={}for ba in a4 do table.insert(b,ba)end table.sort(b)for ba,bb in b
do a9(bb)end a6'Movement'if aM.Ping then a7('Ping',`{math.round(aM.Ping*1000)} ms`
)end a7('Speed',`{math.round((aM.Velocity or a3.AssemblyLinearVelocity).
Magnitude)} st/s`)a7('Position',aX(if aM.CFrame then aM.CFrame.Position else a3.
Position))local ba=aj.Character and aj.Character:FindFirstChild
'HumanoidRootPart'if ba then a7('Distance',`{math.round((a3.Position-ba.Position
).Magnitude)} st`)end a6'Player'local bb=a_(a1)if bb and type(bb.Health)==
'table'then local bc,bd=bb.Health[1],bb.Health[2]a7('Health',if bb.Dead then
'Dead'else`{math.round(bc or 0)}`)a7('Bonus Health',`{math.round(bd or 0)}`)a7(
'Squad Leader',aX(bb.Leader==true))else a7('Health','Squad only')end local bc=aN
[a2]a7('Shots Seen',tostring(bc and bc.Count or 0))if bc then a7('Last Shot',`{
math.floor(os.clock()-bc.At)}s ago`)a7('Shot With',aX(bc.Weapon))end a7(
'Inspecting You',aX(aO[a1]==true),if aO[a1]then Color3.fromRGB(255,110,110)else
nil)a7('Account Age',`{a1.AccountAge} days`)a7('User ID',tostring(a1.UserId))a0(
a5,a1)a0(a5,a2)return{UserId=a1.UserId,Name=a1.DisplayName,Sub=`@{a1.Name}`,Tag=
if bb then'SQUAD'else'',Rows=a5}end ag.NewThread(function()local a2=false while
true do local a3=ae.SpectateCard local a4=ah.SpectateTarget local a5=a4 and a4.
Parent==aa and a4.Character local a6=a5 and a5:FindFirstChild'HumanoidRootPart'
if aM.Root~=a6 then table.clear(aM)aM.Root=a6 end for a7 in aN do if not a7.
Parent then aN[a7]=nil end end for a7 in aO do if a7.Parent~=aa then aO[a7]=nil
end end if a3 then local a7 if a6 and ai['Misc/Spectate/Info'].Value then local
a8,a9=pcall(a1,a4,a5,a6)if a8 then a7=a9 elseif not a2 then a2=true warn(
'[Onyx] spectate panel:',a9)end end a3:Set(a7)end task.wait(0.2)end end)ae.
OnCleanup(function()ab:UnbindFromRenderStep'Onyx Spectate'ab:
UnbindFromRenderStep'Onyx Spectate Restore'ah.FreeCamActive=false aL()if aH then
ah.Libraries.Cameras:GetCamera'Character':RemovePanningBlockCase(aI)end end)end
end function a.ag()local aa=game:GetService'RunService'local ab=game:GetService
'CollectionService'local ac=a.load'd'local ad=a.load'y'local ae=a.load'h'local
af=ac.Flags local ag=8 local ah=0.6 local ai=5 local aj=0.6 local ak=4 local al=
0.25 return function(am)local an local aq={}local ar local as local at=-math.
huge local au local av=false local ax=function()if not an or not an.Parent then
return end an.Parent=nil for ax,az in aq do az:Destroy()end table.clear(aq)end
local az=RaycastParams.new()az.FilterType=Enum.RaycastFilterType.Include local
aA=RaycastParams.new()aA.FilterType=Enum.RaycastFilterType.Exclude aA.
RespectCanCollide=true aA.IgnoreWater=true local aC=OverlapParams.new()aC.
FilterType=Enum.RaycastFilterType.Include local aD,aE=0 local aF=function(aF)if
aE==aF and os.clock()-aD<al then return end aE,aD=aF,os.clock()local aG=ab:
GetTagged'Water Part'local aH=table.clone(aG)table.insert(aG,workspace.Terrain)
local aI=workspace:FindFirstChild'Map'local aJ=aI and aI:FindFirstChild'Water'if
aJ then table.insert(aG,aJ)end az.FilterDescendantsInstances=aG table.insert(aH,
aF.Instance)for aK,aL in{'Effects','Characters','Zombies','Corpses'}do local aM=
workspace:FindFirstChild(aL)if aM then table.insert(aH,aM)end end aA.
FilterDescendantsInstances=aH end local aG=function(aG)local aH=aG+Vector3.new(0
,8,0)for aI=1,4 do local aJ=workspace:Raycast(aH,Vector3.new(0,-500,0),az)if not
aJ then return nil end if aJ.Material==Enum.Material.Water or aJ.Instance:HasTag
'Water Part'or aJ.Instance.Name=='Water'then return aJ.Position.Y end if aJ.
Instance==workspace.Terrain then return nil end aH=Vector3.new(aH.X,aJ.Position.
Y-0.05,aH.Z)end return nil end local aH=function(aH,aI)return workspace:Raycast(
aH,aI,aA)end local aI=function(aI,aJ)local aK=aI-af['Misc/WaterWalk/Sink'].Value
return if aJ then math.max(aK,aJ+0.1)else aK end local aJ=function()local aJ=
workspace:FindFirstChild'Vehicles'if not aJ then return end aC.
FilterDescendantsInstances={aJ}for aK,aL in workspace:GetPartBoundsInBox(an.
CFrame,an.Size+Vector3.new(4,4,4),aC)do if not aq[aL]then local aM=Instance.new
'NoCollisionConstraint'aM.Part0=an aM.Part1=aL aM.Parent=an aq[aL]=aM end end
end local aK=function(aK,aL,aM)local aN=workspace:FindFirstChild'Effects'if not
aN then return ax()end if not an then an=Instance.new'Part'an.Name='Water'an.
Size=Vector3.new(ag,1,ag)an.Anchored=true an.CanCollide=true an.CanTouch=false
an.CastShadow=false an.Transparency=1 end local aO=if aM then aM.CollisionGroup
else'Default'if an.CollisionGroup~=aO then an.CollisionGroup=aO end an.CFrame=
CFrame.new(aK.X,aL-0.5,aK.Z)an.Parent=aN aJ()end local aL=function()if not af[
'Misc/WaterWalk/Enabled'].Value then as,av=nil,false return ax()end local aL=ae.
Classes.Players.get()local aM=aL and aL.Character local aN=aM and aM.RootPart if
aM~=ar then ar,as,at,av=aM,nil,-math.huge,false end if not aN or not aN.Parent
or aM.Health:Get()<=0 then as=nil return ax()end if aM.Rubberbanding then if not
av and os.clock()-at<ak then av=true local aO=if au then string.format(
' You were %.1f studs above the floor under the water.',au)else''ac.Notify(`Walk On Water: the server put you back.{
aO} A higher Sink may pass. It starts again once you have stood on land.`,'info'
)end as=nil return ax()end if aN.Anchored or aM.Sitting or aM.Vehicle or aM.
Climbing or aM.Mounting or aM.Dismounting or aM.Vaulting or(ae.Flying and ae.
Flying())then as,at=nil,-math.huge return ax()end local aO=aM.Humanoid.HipHeight
+aN.Size.Y/2 local aP=aN.Position local aQ=aP.Y-aO aF(aM)local aR=aH(aP,Vector3.
new(0,-500,0))local aT=aR and aR.Instance local aV=aR and aR.Position.Y local aX
=aV~=nil and aQ-aV<0.5 local aY=workspace:FindFirstChild'Vehicles'if aT and aY
and aT:IsDescendantOf(aY)then if aX then as=nil return ax()end aT,aV=nil,nil end
local aZ=aG(aP)if not aZ or(aV and aV>=aZ-0.1)then if aX then av=false end as=
nil return ax()end if av then return ax()end local a_=aI(aZ,aV)local a0=ae.
Configs.Globals.FallDamageStart if a0 and aM.MoveState=='Falling'and aM.
FallingStarted-(a_+aO)>a0 then as=nil return ax()end local a1=an~=nil and an.
Parent~=nil if aQ<a_-0.05 and not(a1 and aQ>=a_-ah)then local a2=a_+ai-aP.Y if
a2>0 and aH(aP,Vector3.new(0,a2,0))then as=nil return ax()end if aQ<a_-ah then
if not aX then as=nil return ax()end as=as or os.clock()if os.clock()-as<aj then
return ax()end local a3=aN.CFrame+Vector3.new(0,a_+aO+0.05-aP.Y,0)aN.CFrame=a3
aM.RenderCFrame=a3 aN.AssemblyLinearVelocity*=Vector3.new(1,0,1)aM.
FallingStarted=a3.Position.Y aP,aQ=a3.Position,a_+0.05 end end as=nil if math.
abs(aQ-a_)<ah then at,au=os.clock(),aV and a_-aV end aK(aP,a_,aT)end ad.
Connection(aa.Heartbeat:Connect(aL))ae.OnWater=function()return os.clock()-at<
0.25 end ae.WaterFloor=function(aM)if not af['Misc/WaterWalk/Enabled'].Value or
av or not ar then return nil end aF(ar)local aN=aG(aM)local aO=aN and aH(aM,
Vector3.new(0,-500,0))local aP=aO and aO.Position.Y if not aN or(aP and aP>=aN-
0.1)then return nil end return aI(aN,aP)end ac.OnCleanup(function()ae.OnWater,ae
.WaterFloor=nil,nil ax()if an then an:Destroy()an=nil end end)end end function a
.ah()return{Interface={{Category='Combat',Name='Aim',Load=a.load'i'},{Category=
'Combat',Name='AimAssist',Load=a.load'j'},{Category='Visuals',Name='Players',
Load=a.load'k'},{Category='Visuals',Name='Zombies',Load=a.load'm'},{Category=
'Visuals',Name='Loot',Load=a.load'n'},{Category='Visuals',Name='World',Load=a.
load'o'},{Category='Visuals',Name='View',Load=a.load'p'},{Category='Visuals',
Name='Effects',Load=a.load'q'},{Category='Visuals',Name='Skins',Load=a.load's'},
{Category='Visuals',Name='Extras',Load=a.load't'},{Category='Misc',Name=
'Movement',Load=a.load'u'},{Category='Misc',Name='Driving',Load=a.load'v'},{
Category='Misc',Name='Inventory',Load=a.load'w'},{Category='Misc',Name='Utility'
,Load=a.load'x'}},Features={{Category='Combat',Name='Aim',Load=a.load'A'},{
Category='Combat',Name='Players',Load=a.load'B'},{Category='Combat',Name=
'AimAssist',Load=a.load'C'},{Category='Combat',Name='Grenades',Load=a.load'D'},{
Category='Combat',Name='Guns',Load=a.load'E'},{Category='Combat',Name=
'HitNotify',Load=a.load'G'},{Category='Combat',Name='Hitbox',Load=a.load'H'},{
Category='Combat',Name='Ragebot',Load=a.load'I'},{Category='Combat',Name=
'Threats',Load=a.load'J'},{Category='Combat',Name='Tracers',Load=a.load'K'},{
Category='Visuals',Name='Players',Load=a.load'N'},{Category='Visuals',Name=
'Zombies',Load=a.load'O'},{Category='Visuals',Name='Loot',Load=a.load'P'},{
Category='Visuals',Name='World',Load=a.load'Q'},{Category='Visuals',Name=
'Cosmetics',Load=a.load'R'},{Category='Visuals',Name='Crosshair',Load=a.load'S'}
,{Category='Visuals',Name='Extras',Load=a.load'T'},{Category='Visuals',Name=
'KillFeed',Load=a.load'U'},{Category='Visuals',Name='Map',Load=a.load'V'},{
Category='Visuals',Name='Radar',Load=a.load'W'},{Category='Visuals',Name=
'Vehicles',Load=a.load'X'},{Category='Misc',Name='Movement',Load=a.load'Y'},{
Category='Misc',Name='Driving',Load=a.load'Z'},{Category='Misc',Name='Inventory'
,Load=a.load'aa'},{Category='Misc',Name='Utility',Load=a.load'ab'},{Category=
'Misc',Name='Actions',Load=a.load'ac'},{Category='Misc',Name='MapTeleport',Load=
a.load'ad'},{Category='Misc',Name='Privacy',Load=a.load'ae'},{Category='Misc',
Name='Spectate',Load=a.load'af'},{Category='Misc',Name='WaterWalk',Load=a.load
'ag'}}}end function a.ai()local aa=a.load'd'local ab=a.load'b'local ac=a.load'e'
local ad=a.load'F'local ae=a.load'g'local af=a.load'f'local ag=a.load'y'local ah
=game:GetService'RunService'game:GetService'Players'local ai=game:GetService
'CollectionService'local aj=a.load'h'local ak=aa.Flags return function(al)local
am=aj.Libraries.Bullets local an if ab.Upvalues then local aq=ad.FetchUpvalue(am
.Fire,'getSpredAngle')or 3 local ar=ad.FetchUpvalue(am.Fire,'getSpreadVector')or
5 local as=debug.getupvalue(am.Fire,aq)local at=debug.getupvalue(am.Fire,ar)
local au=function(au,av)local ax=math.sqrt(av.Y^2+av.Z^2)if math.abs(au.Y)>ax
then return au end local az=math.atan2(av.Z,av.Y)local aA=math.acos(math.clamp(
au.Y/ax,-1,1))local aC=math.asin(math.clamp(au.Y,-1,1))local aD for aE,aF in{aA-
az,-aA-az}do aF=math.atan2(math.sin(aF),math.cos(aF))if math.cos(aF)>0 and(not
aD or math.abs(aF-aC)<math.abs(aD-aC))then aD=aF end end if not aD then return
au end local aE=av.Y*math.sin(aD)+av.Z*math.cos(aD)local aF=math.atan2(au.X,au.Z
)-math.atan2(av.X,aE)return Vector3.new(-math.cos(aD)*math.sin(aF),math.sin(aD),
-math.cos(aD)*math.cos(aF))end if typeof(at)=='function'then debug.setupvalue(am
.Fire,ar,function(av,ax,az)local aA=an if not aA then return at(av,ax,az)end if
not aA.Direction then local aC=av:Clone()local aD,aE=(math.huge)for aF=1,aA.
Pellets do local aG=aC:NextNumber(0,az)local aH=aC:NextNumber(-math.pi,math.pi)
if aG<aD then aD=aG aE=(CFrame.Angles(0,0,aH)*CFrame.Angles(aG,0,0)).LookVector
end end aA.Direction=au(ax.Unit,aE)*ax.Magnitude end return at(av,aA.Direction,
az)end)aa.OnCleanup(function()pcall(debug.setupvalue,am.Fire,ar,at)end)else warn
[[[Onyx] no spread: could not find getSpreadVector in Bullets.Fire]]end if
typeof(as)=='function'then aj.Spread=function(av,ax)return as(av,aj.Libraries.
Cameras:GetCamera'Character',ax)end aa.OnCleanup(function()aj.Spread=nil end)end
if typeof(as)=='function'then local av av=ad.new(as,function(ax,az,aA,aC)if not
an and false and aA and aA.FireConfig and(aA.FireConfig.PelletCount or 1)<=1
then return 0 end return av(ax,az,aA,aC)end).Reference end end local aq=aj.
Libraries.Raycasting local ar='Bullets Penetrate'local as={}local at={}aj.Walled
=at local au=function(au)for av,ax in au do if not as[ax]then continue end as[ax
]-=1 if as[ax]<=0 then as[ax]=nil pcall(ai.RemoveTag,ai,ax,ar)end end end aa.
OnCleanup(function()for av in as do pcall(ai.RemoveTag,ai,av,ar)end table.clear(
as)end)local av=8 local ax={'Characters','Zombies'}local az=function(az,aA,aC,aD
)local aE local aF=aC:Dot(aC)for aG,aH in ax do local aI=workspace:
FindFirstChild(aH)if aI then for aJ,aK in aI:GetChildren()do local aL=aK~=az.
Instance and aK:FindFirstChild'HumanoidRootPart'if aL then local aM=aL.Position
local aN=math.max((aM-aA):Dot(aC)/aF,0)for aO=1,3 do local aP=aC+2*aD*aN local
aQ=aA+aC*aN+aD*aN^2 aN=math.max(aN+(aM-aQ):Dot(aP)/math.max(aP:Dot(aP),1),0)end
local aO=aA+aC*aN+aD*aN^2 if(aM-aO).Magnitude<av and(not aE or aN>aE)then aE=aN
end end end end end return aE end local aA=function(aA)for aC,aD in aA do if at[
aD]then at[aD]-=1 if at[aD]<=0 then at[aD]=nil end end end au(aA)end local aC=
function(aC,aD,aE,aF,aG)local aH=aj.Configs.Globals local aI=aF.Unit*aj.
MuzzleSpeed(aD)local aJ=Vector3.new(0,aH.ProjectileGravity,0)local aK=aH.
ShotMaxDistance or 3000 local aL=ak['Combat/Guns/Wallbang/Max'].Value local aM=
az(aC,aE,aI,aJ)if aG then aM=math.max(aM or 0,(aG-aE).Magnitude/math.max(aI.
Magnitude,1))end if not aM then return end local aN=math.min(aM+0.25,aK/math.
max(aI.Magnitude,1))local aO=RaycastParams.new()aO.FilterType=Enum.
RaycastFilterType.Exclude aO.FilterDescendantsInstances={aC.Instance,workspace:
FindFirstChild'Effects'}if typeof(aC.Vehicle)=='Instance'then aO:AddToFilter(aC.
Vehicle)end local aP={}local aQ=false local aR,aT=aE,0 while not aQ and aT<aN do
aT+=1.6666666666666665E-2 local aV=aE+aI*aT+aJ*aT^2 local aX=false local aY=aV-
aR if aG and aY.Magnitude>0 then local aZ=math.clamp((aG-aR):Dot(aY)/aY:Dot(aY),
0,1)local a_=aR+aY*aZ if aZ<1 and(aG-a_).Magnitude<3 then aV,aX=a_,true end end
for aZ=1,32 do local a_=workspace:Raycast(aR,aV-aR,aO)if not a_ then break end
local a0=a_.Instance if aq:IsHitCharacter(a0)or aq:IsHitZombie(a0)then aQ=true
break end if a0==workspace.Terrain then return end if at[a0]or(not aq.
bulletCastLightFilter(a0,true)and not aj.IsWindow(a0))then if#aP>=aL then return
end table.insert(aP,a0)end aO:AddToFilter(a0)end aR=aV aQ=aQ or aX end if not aQ
or#aP==0 then return end for aV,aX in aP do at[aX]=(at[aX]or 0)+1 as[aX]=(as[aX]
or 0)+1 if as[aX]==1 then ai:AddTag(aX,ar)end end task.delay(aT+0.5,aA,aP)end
local aD,aE,aF={},0 local aG=function()local aG=aj.Classes.Players.get()local aH
=aG and aG.Character local aI=aH and aH.Vehicle return if typeof(aI)=='Instance'
and aI.Parent then aI else nil end ag.Connection(ah.Heartbeat:Connect(function()
local aH=aG()if aH~=aF then au(aD)aF,aD,aE=aH,{},-math.huge ac.Vehicle=aH end if
not aH or os.clock()-aE<1 then return end aE=os.clock()for aI,aJ in aH:
GetDescendants()do if not as[aJ]and aJ:IsA'BasePart'and not aq.
bulletCastLightFilter(aJ,true)then table.insert(aD,aJ)as[aJ]=(as[aJ]or 0)+1 ai:
AddTag(aJ,ar)end end end))aa.OnCleanup(function()ac.Vehicle=nil end)local aH,aI=
0 local aJ=0.3 local aK=function(aK)local aL=aK[1]local aM=ak[
'Combat/Rage/Enabled'].Value and aj.Rage if not aM then if ak[
'Combat/Shots/AimOnly'].Value and not(type(aL)=='table'and(aL.Zooming==true or
aL.AimingInput==true))then return end if ak['Combat/Selection/Target'].Value==
'Hit Chance'then local aN=ak['Combat/Selection/Chance'].Value local aO=aN[1]+
math.random()*(aN[2]-aN[1])if math.random()*100>=aO then return end end end
local aN,aO,aP if aM then aN,aO,aP=aM.Select()else aN,aO=aj.GetTarget(true)end
if not aN or not aO then return end local aQ=aK[4]local aR=aP or aO.Position if
not aM and(aR-aQ).Magnitude<ak['Combat/Shots/MinRange'].Value then return end
local aT=aM or ak['Combat/Silent/Prediction'].Value local aV=aM or ak[
'Combat/Silent/Drop'].Value local aX=aj.Configs.Globals local aY=aj.MuzzleSpeed(
aK[3])local aZ=false local a_=if aT and not aZ then aj.GetLead(aN,type(aK[1])==
'table'and aK[1].Instance or nil)else nil local a0=false if aM and type(aL)==
'table'and aL.Instance then local a1=aL.Instance:FindFirstChild'Head'if aj.
Arrives(aQ,aR,a_,aY,0)then a0=true elseif a1 and aj.Arrives(a1.Position,aR,a_,aY
,0)then aQ,aK[4]=a1.Position,a1.Position a0=true end end if not a0 and ak[
'Combat/Guns/Manipulation'].Value and type(aL)=='table'and aL.Instance and not(
aI==aN and os.clock()-aH<aJ)then local a1,a2,a3=pcall(function()local a1=aL.
Instance:FindFirstChild'Head'if not a1 then return nil end local a2=if aM then
aM.Names()else aj.AimNames local a3=if ak['Combat/Guns/Wallbang'].Value and not
aM then ak['Combat/Guns/Wallbang/Max'].Value else 0 return aj.ManipulateShot(aQ,
a1.Position,aj.PartsOf(aN,aO,a2),a_,aY,a3)end)if not a1 then warn(
'[Onyx] manipulation:',a2)elseif a2 then aQ,aK[4]=a2,a2 aR=a3 else aI,aH=aN,os.
clock()end end local a1=(aR-aQ).Unit local a2=aR if aT or aV then local a3=if aV
then Vector3.new(0,aX.ProjectileGravity,0)else Vector3.zero local a4,a5,a6=ae.
Solve(aQ,aR,a_,aY,a3)if a4 then a1,a2=a4,a6+a3*a5^2 end end aK[5]=a1 return a2
end do local aL={'Characters','Zombies'}ag.Connection(ah.Heartbeat:Connect(
function()local aM=ak['Combat/Silent/Enabled'].Keybind if not(ak[
'Combat/Silent/Enabled'].Value or(aM and aM.Key)or ak['Combat/Aim/Enabled'].
Value or ak['Combat/Aim/PredictionPoint'].Value or ak['Combat/Grenades/ThrowAim'
].Value or ak['Combat/Rage/Enabled'].Value)then return end local aN=ak[
'Combat/Selection/Checks'].Value local aO=type(aN)=='table'and aN[
'Include Zombies']local aP=ak['Combat/Selection/Distance'].Value+50 local aQ=
workspace.CurrentCamera.CFrame.Position for aR,aT in aL do if aT=='Zombies'and
not aO then continue end local aV=workspace:FindFirstChild(aT)if aV then for aX,
aY in aV:GetChildren()do local aZ=aY:FindFirstChild'HumanoidRootPart'local a_=aZ
and aZ.Position local a0=a_ and(a_-aQ).Magnitude if a0 and(aT~='Zombies'or a0<aP
)then af.Record(aY,a_,if a0>500 then 0.5 else nil)end end end end end))end local
aL do local aM=aj.Libraries.World local aN={}local aO=3 local aP=math.rad(3)
local aQ={'Characters','Zombies'}local aR=function(aR,aT,aV)local aX=Vector3.
new(aV.X,0,aV.Z)if aX.Magnitude<1e-3 then return nil end aX=aX.Unit local aY=aM:
GetDistance'ElementDetail'local aZ,a_=aP for a0,a1 in aQ do local a2=workspace:
FindFirstChild(a1)for a3,a4 in(if a2 then a2:GetChildren()else{})do local a5=a4
~=aR.Instance and a4:FindFirstChild'HumanoidRootPart'if not a5 then continue end
local a6=a5.Position-aT local a7=Vector3.new(a6.X,0,a6.Z)if a6.Magnitude<aY then
local a8=a6:Dot(aV.Unit)if a8>0 and(a6-aV.Unit*a8).Magnitude<4 then return nil
end continue end if a7.Magnitude<1e-3 then continue end local a8=math.acos(math.
clamp(aX:Dot(a7.Unit),-1,1))local a9=math.abs(math.asin(math.clamp(a6.Unit.Y,-1,
1))-math.asin(math.clamp(aV.Unit.Y,-1,1)))if a8<aZ and a9<math.rad(10)then a_,aZ
=a4,a8 end end end return a_ end local aT=function()pcall(aM.Set,aM,workspace.
CurrentCamera.CFrame.Position,'Camera',1)end local aV=function(aV,aX,aY,aZ)if
not ak['Combat/Guns/LoadTargets'].Value or type(aV)~='table'or typeof(aY)~=
'Vector3'or typeof(aZ)~='Vector3'then return end local a_=aR(aV,aY,aZ)if not a_
then return end local a0=aN[a_]==nil aN[a_]=os.clock()+ak[
'Combat/Guns/LoadTargets/Time'].Value if not a0 then return end local a1,a2=0
for a3,a4 in aN do a1+=1 if not a2 or a4<aN[a2]then a2=a3 end end if a1>aO then
aN[a2]=nil end aT()end aL=function(...)local aX,aY=pcall(aV,...)if not aX then
warn('[Onyx] load far target:',aY)end end ag.Connection(ah.Heartbeat:Connect(
function()for aX,aY in aN do if os.clock()>aY or not aX.Parent or not ak[
'Combat/Guns/LoadTargets'].Value then aN[aX]=nil end end end))if ab.Upvalues and
ab.Hooks then local aX=ad.FetchUpvalue(aM.GetNearChunkNames,'getChunkNames')or 1
local aY aY=ad.new(debug.getupvalue(aM.GetNearChunkNames,aX),function(aZ,a_,a0)
local a1=aY(aZ,a_,a0)if a0~=nil or type(a1)~='table'or next(aN)==nil then return
a1 end local a2={}for a3,a4 in a1 do a2[a4]=true end for a3 in aN do local a4=a3
:FindFirstChild'HumanoidRootPart'for a5,a6 in(if a4 then aY(a4.Position,1)else{}
)do if not a2[a6]then a2[a6]=true table.insert(a1,a6)end end end return a1 end).
Reference end local aX=aj.Configs.Animators local aY=aX.canSleep local aZ=
function(aZ)local a_=table.isfrozen(aX)if a_ and not ab.Readonly then return end
if a_ then setreadonly(aX,false)end aX.canSleep=aZ if a_ then setreadonly(aX,
true)end end aZ(function(a_,a0,...)if aN[a0]then return false,0,true end return
aY(a_,a0,...)end)aa.OnCleanup(function()table.clear(aN)aZ(aY)end)end do local aM
aM=ad.new(am.Fire,function(aN,...)local aO=ak['Combat/Rage/Enabled'].Value local
aP=ak['Combat/Silent/Enabled'].Value or aO local aQ=ak['Combat/Guns/Suppressed']
.Value local aR=ak['Combat/Guns/Wallbang'].Value local aT,aV,aX=...an=nil if not
aP and not aQ and not aR then local aY=aM(aN,...)an=nil local aZ,a_,a0,a1,a2=...
aL(aZ,aX,a1,a2)return aY end local aY=table.pack(...)local aZ if aP then aZ=aK(
aY)end if aR and type(aY[1])=='table'and type(aY[3])=='table'and typeof(aY[4])==
'Vector3'and typeof(aY[5])=='Vector3'then local a0,a1=pcall(aC,aY[1],aY[3],aY[4]
,aY[5],aZ)if not a0 then warn('[Onyx] wallbang:',a1)end end local a0,a1=(aY[3])
if aQ and type(a0)=='table'then a1=a0.SuppressedByDefault pcall(function()a0.
SuppressedByDefault=true end)end local a2=table.pack(pcall(aM,aN,table.unpack(aY
,1,aY.n)))an=nil if a2[1]then aL(aY[1],aY[3],aY[4],aY[5])end if aQ and type(a0)
=='table'then pcall(function()a0.SuppressedByDefault=a1 end)end if not a2[1]then
error(a2[2],0)end return table.unpack(a2,2,a2.n)end).Reference end do local aM=
aj.Libraries.Raycasting local aN aN=ad.new(aM.CastWithWhiteList,function(aO,aP,
aQ)if(ak['Combat/Guns/AlwaysHead'].Value or(ak['Combat/Rage/Enabled'].Value and
ak['Combat/Rage/Head'].Value))and type(aQ)=='table'then local aR=aQ[1]if typeof(
aR)=='Instance'and aR.Name=='Head'and aR:IsA'BasePart'then local aV,aY,aZ,a0=aN(
aO,aP,aQ)if aV==aR then return aV,aY,aZ,a0 end local a1=aP.Direction local a2=
math.clamp((aR.Position-aP.Origin):Dot(a1)/a1:Dot(a1),0,1)local a3=aP.Origin+a1*
a2 local a4=a3-aR.Position local a5=aR.Size.Y/2.5 if a4.Magnitude>a5 then a4=a4.
Unit*a5 end return aR,aR.Position+a4,-a1.Unit,a0 or Enum.Material.Plastic end
end return aN(aO,aP,aQ)end).Reference end do local aM=aj.Libraries.World local
aN aN=ad.new(aM.Set,function(aO,aP,aQ,...)if aQ=='Camera'and aj.SpectatePosition
then aP=aj.SpectatePosition end if aQ=='Spawn'and aj.SpawnDestination and
typeof(aP)=='Vector3'then local aR=aj.SpawnDestination aj.SpawnDestination=nil
local aV=aR()local aY=workspace:FindFirstChild'Characters'if aV and aY then
local aZ,a0=1 for a1,a2 in aY:GetChildren()do local a3=a2:FindFirstChild
'HumanoidRootPart'local a4=a3 and(a3.Position-aP).Magnitude if a4 and a4<aZ then
a0,aZ=a3,a4 end end if a0 then a0.CFrame=CFrame.new(aV)*a0.CFrame.Rotation aP=a0
.Position aj.SpawnMoved=true end end end return aN(aO,aP,aQ,...)end).Reference
end do local aM=aj.Libraries.UserSettings local aN aN=ad.new(aM.GetSetting,
function(aO,aP,...)if aP=='Crosshair Behavior'and ak['Visuals/Crosshair/Enabled'
].Value and ak['Visuals/Crosshair/HideGame'].Value then return'Hidden'end return
aN(aO,aP,...)end).Reference end local aM=aj.Classes.Animators do local aN local
aO=function(aO)local aP=aj.Classes.Players.get()local aQ=aP and aP.Character
return aQ~=nil and aQ.Animator==aO end local aP={Stagger=
'Misc/Actions/NoStagger',['Fall Impact']='Misc/Actions/NoFallStun',Flinch=
'Misc/Actions/NoFlinch'}aN=ad.new(aM.RunAction,function(aQ,aR,...)local aV=aP[aR
]if aV and ak[aV].Value and aO(aQ)then return end if aR=='FireImpulse'then if ak
['Combat/Guns/NoRecoil'].Value then return aN(aQ,aR,Vector2.zero,0,0,0,0)end
local aY=ak['Combat/Guns/RecoilReduction'].Value if aY>0 then local aZ=1-aY/100
local a0=table.pack(...)for a1=1,a0.n do local a2=a0[a1]local a3=typeof(a2)if a3
=='number'or a3=='Vector2'or a3=='Vector3'then a0[a1]=a2*aZ end end return aN(aQ
,aR,table.unpack(a0,1,a0.n))end end if aR=='Play Firearm Reload'and aj.
CaptureReload then local aY,aZ=select(2,...)if type(aZ)=='function'then aj.
CaptureReload(aY,aZ)return end end if aR=='Stop Firearm Reload'and aj.
StopSilentReload and aO(aQ)then aj.StopSilentReload()end if aR==
'Play Firearm Reload'and ak['Combat/Guns/InstantReload'].Value then local aY,aZ=
select(2,...)if type(aZ)=='function'then for a0=1,(type(aY)=='table'and aY.
LoopCount or 0)+1 do aZ('Commit','Load')end aZ('Commit','End')aZ('Stopped',
'Natrually')return end end return aN(aQ,aR,...)end).Reference end local aN=aj.
Classes.Interactables do local aO aO=ad.new(aN.inputPrompt,function(...)local aP
=aO(...)if ak['Misc/InstantUse'].Value then aP.Time=0 end return aP end).
Reference end local aO=aj.Libraries.Packets do local aP aP=ad.new(aO.Encode,
function(aQ,aR,aV,aY)if aR=='BulletImpact'and type(aV)=='table'and aj.ShotSent
then pcall(aj.ShotSent,aV.Position)end return aP(aQ,aR,aV,aY)end).Reference end
end end function a.aj()local aa=a.load'd'local ab=a.load'b'local ac=a.load'ah'
local ad=a.load'h'local ae=a.load'ai'local af=aa.Window local ag={Combat=
'Combat',Visuals='Visuals',Misc='Miscellaneous'}local ah={['Combat/AimAssist']=
true,['Visuals/Extras']=true}local ai=function(ai)return not ad.Missing or ah[`{
ai.Category}/{ai.Name}`]==true end return function(aj)local ak for al,am in ac.
Interface do if not ai(am)then continue end if am.Category~=ak then ak=am.
Category af:Category(ag[ak]or ak)end local an,aq=pcall(am.Load,aj)if not an then
warn(`[Onyx] menu {am.Category}/{am.Name}: {aq}`)aa.Notify(
'Part of the menu failed to load, see the console (F9).','info')end end aa.
AddSettings()af:Prune()local al={}for am,an in{{'Hooks','hookfunction'},{
'Upvalues','debug upvalue functions'},{'Readonly','setreadonly'},{'Modules',
'getloadedmodules'},{'Draws','drawing functions'}}do if not ab[an[1] ]then table
.insert(al,an[2])end end if#al>0 then aa.Notify{Text=`Some options are hidden, your executor has no {
table.concat(al,', ')}`,Icon='info',Duration=10}end local am=function(am,an)
local aq=task.spawn(function()local aq,ar=xpcall(an,debug.traceback,aj)if aq and
_P.cfg=='Test'then print(`[Onyx test] loaded {am}`)end if not aq then warn(`[Onyx] {
am}: {ar}`)aa.Notify('Part of the script failed to load, see the console (F9).',
'info')end end)aa.OnCleanup(function()pcall(task.cancel,aq)end)end if not ad.
Missing then am('hooks',ae)end for an,aq in ac.Features do if ai(aq)then am(`{aq
.Category}/{aq.Name}`,aq.Load)end end end end end local aa=game:GetService
'Players'local ab=a.load'a'local ac={{Name='Apocalypse Rising 2',Load=function()
return a.load'aj'end,UniverseId=358276974}}for ad,ae in ac do if _P.cfg=='Test'
or(ae.UniverseId and ae.UniverseId==game.GameId)then ab.WaitForCharacter()local
af='Onyx/accepted.txt'if not(typeof(isfile)=='function'and isfile(af))then local
ag,ah=ab.Ask{Title='Onyx is detected',Text=`{ae.Name}'s anti-cheat can detect this script, and using it can get this account banned. Use an account you are willing to lose.\n\nPress Continue to load it, or Cancel to stop now. Nothing has been changed in the game yet.`
,Confirm='Continue',Cancel='Cancel',Delay=3,Remember=true}if not ag then return
end if ah then pcall(function()if not isfolder'Onyx'then makefolder'Onyx'end
writefile(af,'Continue')end)end end local ag=ae.Load()(ae)return ag end end aa.
LocalPlayer:Kick'Onyx does not support this game.'
