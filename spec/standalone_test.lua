-- Zero-dependency standalone LuaJIT unit tests for bopomofo.koplugin
-- Covers pure/stubbable modules in CI without requiring full KOReader runtime.
local passed = 0
local failed = 0

local function test(name, fn)
    local ok, err = xpcall(fn, debug.traceback)
    if ok then
        passed = passed + 1
        io.write("  ✓ " .. name .. "\n")
    else
        failed = failed + 1
        io.write("  ✗ " .. name .. "\n" .. tostring(err) .. "\n")
    end
end

local function makeSettings(initial)
    local data = {}
    for k, v in pairs(initial or {}) do
        data[k] = v
    end
    local s = {}
    function s:readSetting(k) return data[k] end
    function s:saveSetting(k, v) data[k] = v; return self end
    function s:delSetting(k) data[k] = nil; return self end
    function s:has(k) return data[k] ~= nil end
    function s:isFalse(k) return data[k] == false end
    function s:isTrue(k) return data[k] == true end
    function s:nilOrTrue(k) return data[k] == nil or data[k] == true end
    function s:flipNilOrTrue(k) data[k] = not self:nilOrTrue(k); return self end
    function s:flush() return self end
    return s
end

package.loaded["gettext"] = function(s) return s end
_G.G_reader_settings = makeSettings({ language = "zh_TW" })

local L = dofile("bopomofo_l10n.lua")
package.loaded["ui/data/keyboardlayouts/bopomofo_l10n"] = L
local History = dofile("bopomofo_history.lua")
package.loaded["ui/data/keyboardlayouts/bopomofo_history"] = History
package.loaded["ui/data/keyboardlayouts/bopomofo_composition"] = {
    new = function(__, kb, keys) return { kb = kb, keys = keys } end,
}

test("bopomofo_l10n resolves zh_TW, zh_CN, and English fallback", function()
    _G.G_reader_settings = makeSettings({ language = "zh_TW" })
    assert(L("Bopomofo (Zhuyin) keyboard") == "注音鍵盤")
    assert(L("First tone") == "一聲")

    _G.G_reader_settings = makeSettings({ language = "zh_HK" })
    assert(L("Bopomofo (Zhuyin) keyboard") == "注音鍵盤")

    _G.G_reader_settings = makeSettings({ language = "zh_CN" })
    assert(L("Bopomofo (Zhuyin) keyboard") == "注音键盘")

    _G.G_reader_settings = makeSettings({ language = "en" })
    assert(L("Bopomofo (Zhuyin) keyboard") == "Bopomofo (Zhuyin) keyboard")
end)

test("_meta.lua reflects active language and valid semver", function()
    _G.G_reader_settings = makeSettings({ language = "zh_TW" })
    local meta_tw = dofile("_meta.lua")
    assert(meta_tw.fullname == "注音鍵盤")
    assert(meta_tw.version:match("^%d+%.%d+%.%d+$"))

    _G.G_reader_settings = makeSettings({ language = "en" })
    local meta_en = dofile("_meta.lua")
    assert(meta_en.fullname == "Bopomofo (Zhuyin) keyboard")
end)

test("bopomofo_history isolates Traditional/Simplified choices and caps at 200 entries", function()
    _G.G_reader_settings = makeSettings({})
    History.remember("ㄊㄞˊㄨㄢ", false, "臺灣")
    History.remember("ㄊㄞˊㄨㄢ", true, "台湾")
    assert(History.get("ㄊㄞˊㄨㄢ", false) == "臺灣")
    assert(History.get("ㄊㄞˊㄨㄢ", true) == "台湾")

    -- Disabled setting ignores reads and writes
    _G.G_reader_settings:saveSetting("keyboard_bopomofo_remember_choices", false)
    assert(History.get("ㄊㄞˊㄨㄢ", false) == nil)
    History.remember("ㄅㄚ", false, "八")
    _G.G_reader_settings:saveSetting("keyboard_bopomofo_remember_choices", true)
    assert(History.get("ㄅㄚ", false) == nil)

    -- Evicts oldest entry past MAX_ENTRIES (200)
    _G.G_reader_settings = makeSettings({})
    for i = 1, 205 do
        History.remember("code_" .. i, false, "字" .. i)
    end
    local raw = _G.G_reader_settings:readSetting("keyboard_bopomofo_choice_history")
    assert(raw.count == 200)
    assert(History.get("code_1", false) == nil)
    assert(History.get("code_205", false) == "字205")
end)

test("bopomofo_keyboard defines 8 layers and 41 phonetic keys", function()
    local kb = dofile("bopomofo_keyboard.lua")
    assert(kb.min_layer == 1 and kb.max_layer == 8)
    assert(#kb.keys == 5 and #kb.other_keys == 5)
    local comp = kb.newComposition({})
    local phonetic_count = 0
    for _ in pairs(comp.keys) do
        phonetic_count = phonetic_count + 1
    end
    assert(phonetic_count == 41, "expected 41 phonetic keys, got " .. phonetic_count)
end)

test("bopomofo_composition handles syllable assembly, tone replacement, first-tone space, and commit", function()
    local noopWidget = { new = function(__, o) return o or {} end }
    package.loaded["ui/font"] = { getFace = function() return {} end }
    package.loaded["ui/widget/textwidget"] = noopWidget
    package.loaded["ui/widget/verticalgroup"] = noopWidget
    package.loaded["ui/widget/verticalspan"] = noopWidget
    package.loaded["ui/geometry"] = noopWidget
    package.loaded["ui/widget/horizontalgroup"] = noopWidget
    package.loaded["ui/widget/horizontalspan"] = noopWidget
    package.loaded["ui/size"] = { line = { thin = 1 }, padding = { tiny = 1, small = 2 } }
    package.loaded["ui/uimanager"] = { setDirty = function() end }
    package.loaded["util"] = {
        splitToChars = function(s) return { s } end,
        wrapMethod = function(obj, name, before_fn, after_fn)
            local orig = obj[name]
            local wrapper = setmetatable({
                raw_method_call = function(__, ...)
                    if orig then return orig(obj, ...) end
                end,
                unwrap = function()
                    obj[name] = orig
                end,
            }, {
                __call = function(__, self_obj, ...)
                    if before_fn then
                        return before_fn(self_obj, ...)
                    end
                    local res = orig and orig(self_obj, ...)
                    if after_fn then
                        after_fn(self_obj, ...)
                    end
                    return res
                end,
            })
            obj[name] = wrapper
            return wrapper
        end,
    }

    local dict_entries = {
        ["ㄊㄞˊㄨㄢˉ"] = { "臺灣", "台灣" },
        ["ㄅㄚˉ"] = { "八", "巴" },
    }
    package.loaded["ui/data/keyboardlayouts/bopomofo_dictionary"] = {
        hasExact = function(code) return dict_entries[code] ~= nil end,
        lookup = function(code) return dict_entries[code] or {} end,
    }

    local Composition = dofile("bopomofo_composition.lua")
    package.loaded["ui/data/keyboardlayouts/bopomofo_composition"] = Composition
    local kb_def = dofile("bopomofo_keyboard.lua")
    local committed = {}
    local mock_kb = {
        keyboard_layer = 1,
        inputbox = {
            addChars = function(__, txt) table.insert(committed, txt) end,
        },
        addKeys = function() end,
        isVisible = function() return false end,
    }
    _G.G_reader_settings = makeSettings({})
    local comp = kb_def.newComposition(mock_kb)

    -- Assemble ㄊ + ㄞ + ˊ (then replace tone with ˋ, then back to ˊ) + ㄨ + ㄢ
    assert(comp:addChar("ㄊ") == true)
    assert(comp:addChar("ㄞ") == true)
    assert(comp:addChar("ˋ") == true)
    assert(comp.syllables[1].tone == "ˋ")
    assert(comp:addChar("ˊ") == true)
    assert(comp.syllables[1].tone == "ˊ")
    assert(comp:addChar("ㄨ") == true)
    assert(comp:addChar("ㄢ") == true)
    assert(#comp.syllables == 2)

    -- Space marks explicit first tone ˉ when exact match exists
    assert(comp:addChar(" ") == true)
    assert(comp.syllables[2].tone == "ˉ")
    assert(table.concat(comp.parts) == "ㄊㄞˊㄨㄢˉ")

    -- Backspace removes tone first without deleting the whole syllable
    mock_kb.inputbox:delChar()
    assert(comp.syllables[2].tone == nil)
    assert(table.concat(comp.parts) == "ㄊㄞˊㄨㄢ")
    assert(comp:addChar(" ") == true)
    assert(comp.syllables[2].tone == "ˉ")

    -- Simulate candidates populated and choose candidate #2 ("台灣"), verifying commit & History memory
    comp.candidates = { "臺灣", "台灣" }
    comp.active_code = "ㄊㄞˊㄨㄢˉ"
    comp.candidate_consume = 2
    assert(comp:choose(2, true) == true)
    assert(committed[1] == "台灣")
    assert(#comp.syllables == 0)
    assert(History.get("ㄊㄞˊㄨㄢˉ", false) == "台灣")
end)

io.write(string.format("\nResult: %d passed, %d failed\n", passed, failed))
if failed > 0 then
    os.exit(1)
end
