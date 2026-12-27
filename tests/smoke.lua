-- Lua 5.1 mock regression: run from addon root. Never deletes actual items.
local hook, shift, checks = nil, false, 0
local function check(value, label) assert(value, label); checks=checks+1 end
IsShiftKeyDown=function() return shift end
StaticPopupDialogs={DELETE_GOOD_ITEM={OnShow=function()end}}
hooksecurefunc=function(_,_,cb) hook=cb end
DELETE_ITEM_CONFIRM_STRING="DELETE"
SlashCmdList={}
local secret={}
issecretvalue=function(x) return x==secret end
local cursorKind,cursorID,location,classID,guidID = "item", 42, nil, 2, nil
GetCursorInfo=function() return cursorKind,cursorID end
C_Cursor={GetCursorItem=function() return location end}
C_Item={
    GetItemID=function(loc) assert(loc==location);return cursorID end,
    GetItemIDByGUID=function(guid) assert(guid=="Item-123");return guidID end,
    GetItemInfoInstant=function(id) return id,"Weapon","Sword","",0,classID,0 end,
}
local box={SetText=function(self,text) self.value=text end,HighlightText=function()end}
local dialog={GetEditBox=function() return box end}
local function show(data, other)
    dialog.data=other
    box.value=nil
    hook(dialog,data)
    return box.value
end
local function reload()
    assert(loadfile("EasyDelete.lua"))()
    return SlashCmdList.EASYDELETE
end
local slash=reload()
check(show()=="DELETE","Default")
check(show("ItemName")=="ItemName","Specific confirmation")
check(show(nil,"Specific")=="Specific","Dialog data")
shift=true;check(show("Other")==nil,"Shift");shift=false
StaticPopupDialogs.DELETE_GOOD_ITEM.editBoxSecureText=true
check(show("Other")==nil,"Secure popup");StaticPopupDialogs.DELETE_GOOD_ITEM.editBoxSecureText=false
check(show(secret)==nil,"Secret data")
check(show(nil,secret)==nil,"Secret dialog data")
dialog.IsForbidden=function()return true end
check(show()==nil,"Forbidden dialog");dialog.IsForbidden=nil
box.IsForbidden=function()return true end
check(show()==nil,"Forbidden edit box");box.IsForbidden=nil

slash("protect 42")
check(show()==nil,"Protected cursor item")
cursorID=43;check(show()=="DELETE","Unprotected cursor item")
slash("protect |cffffffff|Hitem:43:0|h[Item]|h|r")
check(show()==nil,"Protected item link")
slash=reload()
check(show()==nil,"Persisted protection")
slash("unprotect 43")
check(show()=="DELETE","Specific removal")
slash("protect -10")
check(EasyDeleteDB.items[-10]==nil,"Invalid ID ignored")
-- Unknown identity is not assumed to be safe with active protection.
cursorKind="spell";check(show()==nil,"Non-item cursor")
cursorKind="item";cursorID=secret;check(show()==nil,"Secret ID")
cursorID=43
location={};check(show()=="DELETE","Modern cursor item")
cursorID=42;check(show()==nil,"Modern cursor protected")
location=nil
-- Explicit GUID is authoritative even when the cursor holds a different ID.
cursorID=43;guidID=42
check(show({itemGUID="Item-123"})==nil,"Protected GUID")
guidID=43;cursorID=42
check(show({itemGUID="Item-123"})=="DELETE","Unprotected GUID")
guidID=nil;cursorID=43
check(show({itemGUID="Item-123"})==nil,"Unresolved GUID fails closed")
guidID=43
check(show({itemGUID=secret})==nil,"Secret GUID")
check(show({itemGUID="Item-123"},{itemGUID="Item-456"})==nil,"Conflicting GUID")
slash("unprotect 42")
slash("type equipment on")
classID=2;check(show()==nil,"Weapon class")
classID=4;check(show()==nil,"Armor class")
classID=0;check(show()=="DELETE","Unprotected consumable")
slash("type consumables on")
check(show()==nil,"Class zero")
classID=secret;check(show()==nil,"Unknown class")
classID=2;C_Item.GetItemInfoInstant=function()error("unavailable")end
check(show()==nil,"Lookup error")
slash("type equipment off");slash("type consumables off")
cursorKind=nil;check(show()=="DELETE","No protections keeps previous behavior")
slash("type nonsense on")
check(next(EasyDeleteDB.types)==nil,"Invalid class ignored")
check(show("Specific")=="Specific","Text fill still works")
print("PASS: "..checks.." EasyDelete checks")
