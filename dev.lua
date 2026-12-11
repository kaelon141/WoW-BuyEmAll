--[[
    This file is used during development/debugging, to inspect the addon's internals. 
    Otherwise only the BuyEmAll public API can be poked at from outside.
    In order to do this, simply add 'dev.lua' to the bottom of the file list in loadorder_shared.xml. 
    The internals will then be visible on the global variable 'BuyEmAll.ns' (ns = namespace)
]]
local _, ns = ...;
BuyEmAll = BuyEmAll or {};
BuyEmAll.ns = ns;