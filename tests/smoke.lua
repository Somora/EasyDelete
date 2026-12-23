-- Lua 5.1 mock regression: run from the addon root; never deletes an actual item.
local hook,shift; IsShiftKeyDown=function() return shift end
StaticPopupDialogs={DELETE_GOOD_ITEM={OnShow=function()end}}
hooksecurefunc=function(_,_,cb) hook=cb end
DELETE_ITEM_CONFIRM_STRING="DELETE"
assert(loadfile("EasyDelete.lua"))()
local box={SetText=function(self,text) self.value=text end,HighlightText=function()end}
local dialog={GetEditBox=function() return box end}
hook(dialog); assert(box.value=="DELETE")
hook(dialog,"ItemName"); assert(box.value=="ItemName")
shift=true; hook(dialog,"Other"); assert(box.value=="ItemName")
shift=false; StaticPopupDialogs.DELETE_GOOD_ITEM.editBoxSecureText=true; hook(dialog,"Other"); assert(box.value=="ItemName")
StaticPopupDialogs.DELETE_GOOD_ITEM.editBoxSecureText=false
local secret={}; issecretvalue=function(x) return x==secret end
hook(dialog,secret); assert(box.value=="ItemName")
print("PASS: standard/item-specific text, Shift bypass, secure/secret bypass")
