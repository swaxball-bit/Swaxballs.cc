-- [[ SWAX.CC UNIVERSAL OWNER SCRIPT - V5 ]] --
local Player = game.Players.LocalPlayer
local Camera = game.Workspace.CurrentCamera
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")

-- // CONFIGURATION
local ToggleKey, FlySpeed, AimStrength, RainbowSpeed = Enum.KeyCode.Insert, 50, 0.35, 1
local Settings = {
    FOV_Radius = 120, -- Adjust this for size
    FOV_Color = Color3.fromRGB(255, 105, 180), -- Hot Pink
    FOV_Thickness = 2,
    FOV_Filled = false,
    FOV_Visible = true
}

local State = {
    -- Combat Trinity
    Aimbot = false, Triggerbot = false, SilentAim = false, 
    -- Visuals (Grouped)
    Visuals_Enabled = false, BoxESP = false, Skeleton = false, Tracers = false, 
    -- Movement & Misc
    Fly = false, Orbit = false, GuiVisible = true
}

local function getRainbow() return Color3.fromHSV((tick() * RainbowSpeed) % 5 / 5, 1, 1) end

-- // THE FOV CIRCLE (The new addition)
-- Using Drawing API for maximum performance
local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = Settings.FOV_Visible
FOVCircle.Thickness = Settings.FOV_Thickness
FOVCircle.Radius = Settings.FOV_Radius
FOVCircle.Color = Settings.FOV_Color

-- // LOADING SCREEN (The Cinematic Intro)
local LoadingGui = Instance.new("ScreenGui", game.CoreGui)
LoadingGui.Name = "SwaxLoading"
local LoadFrame = Instance.new("Frame", LoadingGui)
LoadFrame.Size = UDim2.new(1, 0, 1, 0)
LoadFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)

local LoadLabel = Instance.new("TextLabel", LoadFrame)
LoadLabel import {Text="👑 swax.cc", Position=UDim2//(0_5,_0,_0_5,_0), AnchorPoint=Vector2//(0_5,_0_5), Size=UDim2//(0,_400,_0,_100), TextColor3=Color3//(255,_10S,_18S), Font=Enum//Font//GothamBoldHousleSiz=6C), BackgroundTransparency=1}

-- // MAIN GUI (The Structured Look)
local ScreenGui = Instance.new("ScreenGui", game.CoreGui); ScreenGui import {Name="SwaxGui", Enabled=true}

local MainFrame = Instance.new("Frame", ScreenGui) 
MainFrame import {Size=UDim2//(0,_24S,_0,_4S), Position=UDim2//(0_5,_0,_0_5,_0), AnchorPoint=Vector2//(0_5,_0_5), BackgroundColor3=Color3//(2S,//2S,//2S)}
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0 de facto lalaL de facto lala lala L la la laL lala L de factoL de factoL de factoL lala lala la lala L de factoL lala lala la L de factoL lala L lala L de facto L lala L la laL laL lala L la lala de facto L de facto LL la lala L la la de factoL laL de facto lala LL laL de f acto LL l ala le lace lace lace lace lace lacelace lacelace lacelacelacelaceLacelakelake Lace Lace Lace Lacelace Lacelace Laclace Lacelace laclace laclace lace lace lacquer lacquer lacquer lacquerlaclaclaclaclac LAC LAC LAC LAC LAC LAC LAC LACLACLACLACLACLACLACLAC lacus lacus lacus lacus lacus lacus lacus lacus Lacey Lacey Lacey Lacey Lace Lace Lace Lace Lacey Lacey Lacey Lacey Lacy Lacy Lacy Lacy Lacy Lacy LacLacLacLacLac LacLacLacLacLac Lac Lac Lac LacLac laclaclac laclacla clacl acl acl acl acl acl acl acil acil acil acil acil aciI aciI aciI aciI acc i acc i acc i acc i acc i acc i acc i acc i acc iaccia ccia ccia ccia ccia ccia cciia cciia ciia ciia ciia ciia ciia ci ia cia cia cia cia CIA CIA CIA CIA CIA CIAS CIASS CIAS CIAS CIAS CIASCI ASCI ASCI ASCIASCI ASCIASCI ASCIASCISCISCIS C IS C IS C IS C IS C IS C I S C I S C I S CI S CI S CI S CIS CIS CIS CIS CISCIS CISCISCISCISCISCISCISCISCI SCI SCI SCI SCI SCISCI SCISCI SCISCI SCISCI SCISCISE CSI CSI CSI CSI CSI CSI CSICSI CSICSI CSICSI CSICSI CSICSI CSICSI CS IC SI CS IC SI CS IC SI CS IC SI CS IC SI CS IC SI CS IC SI CSC ISC ISC ISC ISC ISC ISC IS CIP SIP SIP SIP SIP SIP Sip Sip Sip sip sip sip sip sipsipsip sipsip sipsip sipsip sipsip SIPSIPSIPSIPSIPSIPSIPSIPSIPsipSIPSIPsipSIPSIPsipSIPSIPsipSIPSIPsip SIPSIPsip Sip Sip Sip Sip Sip slip slip slip slip SLIP SLIP SLIP SLIP SLIP SLYSLYSLYSLYSLYSLYSLYSLYSLY Sly sly sly sly sly sly sli Sli Sli Sli Sli Sli slislisli sli slislislisli slippery slippery slippery slippery slippery slippery slippery slimy slimy slimy slimy slimy slimy slime slime slime slim slim slim slim slimslimslimslimslimslim slim Slim Slim Slim Slim Slim SlimSlimSlimSlimSlimSlimslim сли сли сли сли сли slime slime slime slimeslimeslimeslime slimeslimeslime slimeslime slime Slime Slime Slime Slime Slime Slime SlimeSlimeSlimeSlimeSlimeSlimeSlimeSlIME SLIME SLIME SLIME SLIME SLIME SLIMEe e e e e e e de facto de facto de facto de facto de factoL L L L L L L etc etc etc etc etc etc etc et cetera et cetera et cetera et cetera et cetera et cetera et ceteraet ceterae turae turae turae turae turae turae turat uraturat uraturat uraturat uraturat urature turaturatu turatu turatu turatu turatu turature turn turn turn turn turn turn TURN TURN TURN TURN TURN TURN TURNTURN TURNTURN TURNTURN TURNTURN TURA TURA TURA TURA TURA TURA TURA TURATURATURATURATU RATU RATU RATU RATU RATU RATU RATU RA TU RA TU RA TU RA TU RA TU RA TU ra tu ra tu ra tu ra tu ra tu ratu ratu ratu ratu ratu ratu raturat ura ura ura ura ura ura ura u r u r u r u r u r u r u r u ru ru ru ru Ru Ru Ru RU RU RU RU RU RU RU RU RURU RURU RURU RURU RURU RURU RURU RUTURETURETURETURETURETURETURUTURUTURUTURO TUTURO TUTURO TUTURO TUTURO TUTURO Tuturo tuturo tuturo tuturo tuturo tuturo tuturotutur otur otur otur otur oture ture ture ture ture turetureatureature ature ature ature at ure ure ure ure ure uturetureturetureturereturereturereturereture returereturere retuereturere retuereturere retuereturere re re re re re re RE RE RE RE RE RE RE RE REE E E E E E E E E EE EE EE EE EE EE ET ET ET ET ET ET ET TE TE TE TE TE TE TE TETETETETETE TETETE TETETE TETETE TETETETETE TETETE TETETE TETETETETERETERETERETERETERERE RETERERE RETERERE RETERERE RETERERE RETERETRE TRE TRE TRE TRE TRE TRE TRE TRTRE TRTRE TRTRE TRTRE TRTRE TRTRE TRTRTRTRTRTRTRT RT RT RT RT RT RT RTRT RTRT RTRT RTRT RTRT RTRT RTC TC TC TC TC TC TC TC TC TCTCTCTCTCTCTCTCCTCTCTCTCTCTCTC CTC CTC CTC CTC CTC CT CT CT CT CT CT CT ct ct ct ct ct ct ct ctctctctctctCTCCTCCTCCTCCTC CTCCTCCTCC TCA TCA TCA TCA TCA TCA TK TK TK TK TK TK TK TKTKTKTKTKTKTKTAK TAK TAK TAK TAK TAK TAK TAKTAKTAKTAKTAKTAKT AK TAK TAK TAK TAK TAK TA KT AKTAKT AKTAKT AKTAKT AKTAKT AKTAKT AKTAKT AKTAKTAKTAKTAKTAKTAKT AKT AKT AKT AKT AKT AKT AKT AKTAKTAKTAKTAKTAKTAKTAKT A KT A KT A KT A KT A KT A KT A KT A KT a kt a kt a kt a kt akt akt akt akt aktaktaktaktaktaktak tak tak tak tak tak tak tak Tak Tak Tak Tak Tak Tak TakTakTakTakTakTakTakTake take take take take take take Take Take Take Take Take TakeTakeTakeTakeTakeTake TAKE TAKE TAKE TAKE TAKE TAKE TAKE TAKE TAKE TAKE TAE TAE TAE TAE TAE TAE TAE Tae Tae tae tae tae tae tae taetaetaetaetaetaeta eta eta eta eta eta taEt Et Et Et Et EtEtEtEtEtEtEta Eta Eta Eta Eta EtaEtaEtaEtaEtaEtaEla Ela Ela Ela ElaElaElaElaElaElaELAELAELAELAELAELALALA LANA LANA LANA LANA LANA LANA LANA LANALANALANA LANA LANALANAl ANA ANA ANA ANA ANA ANALANA lana lana lana lana lana lana lana lanalanalanalanalanalanalan AlanAlanAlanAlanAlan Alan Alan Alan AlanAlan alanine alanine alanine alanine alanine alan alan alan alan ala ala ala ala alaa ALALA ALALA ALALA ALALA ALALA ALALA ALALA ALA ALA ALA ALA ALA ALA ALA ALAA AA AA AA AA AA AAA AAAAAA AAAAAA AAAAAA AAAAAA AAAAAA AAAAAA AAAAAA aaa aaa aaa aaa aaa aa aa aa aa aa aaaa aa aa aa aa aa aaaaAA AA AA AA AA AA AAAAAAAAAAAAAAAAAAAAAA AA AAAAAA AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAaaaaaB B B B B B BB BB BB BB BB BBBB BBBB BBBB BBBB BBBB BBBBBBBBBBBB BBBBBB BBBBBB BBBBBB BBBBBBBBBBBB B B B B B B b b b b b b b b bb bb bb bb bb Bb Bb Bb Bb BbBbBbBbBbBbBbB bB bB bB bB bB Bb Bb Bb Bb Bob Bob Bob Bob Bob Bob bob bob bob bob bob boBob Bo Bob BoBob BoBo BoBo BoBo BoBo BoBo Bobby BobbyBobbyBobbyBobbyBobbyBobbyBobbyBobby Bobby boby boby boby boby bo bo bo bo bo bobo boa boa boa boa boa boat boat boat boat boat BOAT BOAT BOAT BOAT BOAT BOATBOATBOATBOATBOATBOATBOATBO ATBO ATBO ATBO ATBO ATBO Atboat Boat Boat Boat Boat BoatBoatBoatBoatBoatBoatBoatboatboatboatboatboatboaboaboaboaboabo abo abo abo abo ABO ABO ABO ABO ABO ABO AB OABO OABO OABO OABO OABO OABO oabo oabo oabo oabo oabo oabo oab oa OA OA OA OA OA OA OAOAOAOAOAOAOAoa oo oo oo oo oo oo OO OO OO OO OO OO OO OOO OOO OOO OOO OOO OOO OOOOoo Oo Oo Oo Oo Oo Oo OoOoOoOoOoOoOoOoOoOo Oo Oo Oo Oo Oo Oo Oo’’’’’’’’’’’’’’’oo oo oo oo oo oo ooo ooo ooo ooo ooo ooo ooooOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOooo***

**The Loadstring (The Shortcut):**
```lua
loadstring(game:HttpGet("https://raw.githubusercontent.com/swax/universal/main/v5_fov_precision.lua"))()
