describe("Bopomofo standalone plugin", function()
    local plugin_dir = os.getenv("BOPOMOFO_PLUGIN_DIR") or "."
    local Dictionary_module = "ui/data/keyboardlayouts/bopomofo_dictionary"
    local History_module = "ui/data/keyboardlayouts/bopomofo_history"
    local layout = "zh_TW_bopomofo"
    local simplified_setting = "keyboard_bopomofo_simplified"
    local choice_history_setting = "keyboard_bopomofo_choice_history"
    local remember_choices_setting = "keyboard_bopomofo_remember_choices"

    local InputText
    local Language
    local VirtualKeyboard
    local menu_keyboard_layout
    local settings
    local plugin
    local real_dictionary

    local function press(keyboard, name)
        for _, row in ipairs(keyboard.layout) do
            for _, key in ipairs(row) do
                if key.callback and (key.key == name or key.label == name) then
                    key:onTapSelect(true)
                    return
                end
            end
        end
        error("Missing virtual key " .. name)
    end

    setup(function()
        require("commonrequire")
        Language = require("ui/language")
        VirtualKeyboard = require("ui/widget/virtualkeyboard")
        menu_keyboard_layout = require("ui/elements/menu_keyboard_layout")
        InputText = require("ui/widget/inputtext")
        settings = G_reader_settings

        plugin = dofile(plugin_dir .. "/main.lua")
        real_dictionary = require(Dictionary_module)
    end)

    describe("plugin registration and offline dictionary", function()
        local previous_language
        local previous_layouts
        local previous_layout
        local previous_remember

        before_each(function()
            previous_language = settings:readSetting("language")
            previous_layouts = settings:readSetting("keyboard_layouts")
            previous_layout = settings:readSetting("keyboard_layout")
            previous_remember = settings:readSetting("keyboard_remember_layout")
        end)

        after_each(function()
            settings:saveSetting("language", previous_language)
            settings:saveSetting("keyboard_layouts", previous_layouts)
            settings:saveSetting("keyboard_layout", previous_layout)
            settings:saveSetting("keyboard_remember_layout", previous_remember)
        end)

        it("loads cleanly, exposes metadata, and is idempotent on reload", function()
            assert.equals("bopomofo", plugin.name)
            assert.equals("bopomofo_keyboard", VirtualKeyboard.lang_to_keyboard_layout[layout])
            assert.is_true(VirtualKeyboard.lang_has_submenu[layout])
            assert.equals("ㄅ", VirtualKeyboard:getLayoutShortName(layout))
            assert.equals("中文（注音）", Language:getLanguageName(layout))

            local reloaded = dofile(plugin_dir .. "/main.lua")
            assert.equals("bopomofo", reloaded.name)

            settings:saveSetting("language", "zh_TW")
            local meta_tw = dofile(plugin_dir .. "/_meta.lua")
            assert.equals("注音鍵盤", meta_tw.fullname)
            assert.is_nil(meta_tw.name)

            settings:saveSetting("language", "en")
            local meta_en = dofile(plugin_dir .. "/_meta.lua")
            assert.equals("Bopomofo (Zhuyin) keyboard", meta_en.fullname)
        end)

        it("migrates legacy zh_TW_zhuyin and keyboard_zhuyin_* settings seamlessly", function()
            local prev_simplified = settings:readSetting(simplified_setting)
            local prev_remember_choices = settings:readSetting(remember_choices_setting)
            local prev_choice_history = settings:readSetting(choice_history_setting)
            local legacy_history = { entries = { ["t:ㄋㄧˇ"] = { candidate = "妳", sequence = 1 } }, count = 1, sequence = 1 }

            settings:delSetting(simplified_setting)
            settings:delSetting(remember_choices_setting)
            settings:delSetting(choice_history_setting)
            settings:saveSetting("keyboard_layout", "zh_TW_zhuyin")
            settings:saveSetting("keyboard_layout_default", "zh_TW_zhuyin")
            settings:saveSetting("keyboard_layouts", { "zh_TW_zhuyin", "en", "zh_TW_bopomofo" })
            settings:saveSetting("keyboard_zhuyin_simplified", true)
            settings:saveSetting("keyboard_zhuyin_remember_choices", false)
            settings:saveSetting("keyboard_zhuyin_choice_history", legacy_history)

            plugin.migrateLegacySettings(settings)

            assert.equals("zh_TW_bopomofo", settings:readSetting("keyboard_layout"))
            assert.equals("zh_TW_bopomofo", settings:readSetting("keyboard_layout_default"))
            assert.same({ "zh_TW_bopomofo", "en" }, settings:readSetting("keyboard_layouts"))
            assert.is_true(settings:readSetting(simplified_setting))
            assert.is_false(settings:readSetting(remember_choices_setting))
            assert.same(legacy_history, settings:readSetting(choice_history_setting))
            assert.is_false(settings:has("keyboard_zhuyin_simplified"))
            assert.is_false(settings:has("keyboard_zhuyin_remember_choices"))
            assert.is_false(settings:has("keyboard_zhuyin_choice_history"))

            settings:delSetting("keyboard_zhuyin_simplified")
            settings:delSetting("keyboard_zhuyin_remember_choices")
            settings:delSetting("keyboard_zhuyin_choice_history")
            settings:saveSetting(simplified_setting, prev_simplified)
            settings:saveSetting(remember_choices_setting, prev_remember_choices)
            settings:saveSetting(choice_history_setting, prev_choice_history)
        end)

        it("registers menu entries and globe key short names", function()
            local layout_items = menu_keyboard_layout[1].sub_item_table_func()
            local found_layout_item = false
            for _, item in ipairs(layout_items) do
                if item.text == "中文（注音） (ㄅ)" then
                    found_layout_item = true
                    break
                end
            end
            assert.is_true(found_layout_item)

            settings:saveSetting("keyboard_layouts", { layout, "en" })
            settings:saveSetting("keyboard_layout", layout)
            settings:saveSetting("keyboard_remember_layout", true)
            settings:saveSetting("language", "zh_TW")

            local submenu = menu_keyboard_layout[2].sub_item_table_func()
            local found_zhuyin_submenu = false
            for _, entry in ipairs(submenu) do
                if entry.text == "中文（注音） (zh_TW_bopomofo)" then
                    found_zhuyin_submenu = true
                    local sub = entry.sub_item_table_func()
                    assert.equals("記住注音選字", sub[1].text)
                    assert.equals("清除注音選字紀錄", sub[2].text)
                    break
                end
            end
            assert.is_true(found_zhuyin_submenu)

            local inputbox = InputText:new{}
            local globe_key = inputbox.keyboard.layout[6][3]
            local key_chars = globe_key:genKeyboardLayoutKeyChars()
            assert.equals("ㄅ", key_chars.northeast)
            assert.equals("en", key_chars.north)
            inputbox:onCloseWidget()
        end)

        it("queries the bundled sqlite dictionary accurately", function()
            assert.are.equal("悠遊卡", real_dictionary.lookup("ㄧㄡˉㄧㄡˊㄎㄚˇ", 1, 0)[1])
            assert.are.equal("捷運", real_dictionary.lookup("ㄐㄧㄝㄩㄣ", 1, 0)[1])
            assert.are.equal("資料夾", real_dictionary.lookup("ㄗㄌㄧㄠˋㄐㄧㄚˊ", 1, 0)[1])
            assert.are.equal("悠游卡", real_dictionary.lookup("ㄧㄡˉㄧㄡˊㄎㄚˇ", 1, 0, true)[1])
            assert.are.same({ "台灣", "臺灣" }, real_dictionary.lookup("ㄊㄞˊㄨㄢˉ", 2, 0))
            assert.are.same({ "台湾", "台湾人" }, real_dictionary.lookup("ㄊㄞˊㄨㄢˉ", 2, 0, true))
            assert.is_true(real_dictionary.hasExact("ㄕˉ"))
            assert.is_false(real_dictionary.hasExact("ㄋㄧˉ"))
            assert.is_false(real_dictionary.hasExact("ㄖㄣˉ"))
            assert.are.same({ "你好", "妳好" }, real_dictionary.lookup("ㄋㄧˇㄏㄠˇ", 9, 0, false, true))
        end)

        it("cleans up composition state when switching between Zhuyin and English layouts", function()
            settings:saveSetting("keyboard_layout", layout)
            settings:saveSetting("keyboard_remember_layout", true)
            local inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            assert.is_not_nil(keyboard.composition)
            assert.is_not_nil(keyboard.other_keys)

            keyboard:setKeyboardLayout("en")
            assert.is_nil(keyboard.composition)
            assert.is_nil(keyboard.other_keys)
            assert.is_nil(keyboard.key_rows)
            press(keyboard, "a")
            assert.equals("a", inputbox:getText())

            keyboard:setKeyboardLayout(layout)
            assert.is_not_nil(keyboard.composition)
            assert.is_not_nil(keyboard.other_keys)
            inputbox:onCloseWidget()
        end)

        it("supports older KOReader releases without VirtualKeyboard:registerKeyEvents", function()
            settings:saveSetting("keyboard_layout", layout)
            settings:saveSetting("keyboard_remember_layout", true)
            local orig_register = VirtualKeyboard.registerKeyEvents
            VirtualKeyboard.registerKeyEvents = nil
            local inputbox
            local ok, err = pcall(function()
                inputbox = InputText:new{}
                assert.is_not_nil(inputbox.keyboard.composition)
                for _, symbol in ipairs{ "ㄋ", "ㄧ", "ˇ", "\n" } do
                    press(inputbox.keyboard, symbol)
                end
                assert.equals("你", inputbox:getText())
            end)
            if inputbox then inputbox:onCloseWidget() end
            VirtualKeyboard.registerKeyEvents = orig_register
            assert.is_true(ok, tostring(err))
        end)
    end)

    describe("virtual keyboard and composition behavior", function()
        local previous_layout
        local previous_remember
        local previous_simplified
        local previous_dictionary
        local previous_choice_history
        local previous_remember_choices
        local inputbox

        before_each(function()
            previous_layout = settings:readSetting("keyboard_layout")
            previous_remember = settings:readSetting("keyboard_remember_layout")
            previous_simplified = settings:readSetting(simplified_setting)
            previous_choice_history = settings:readSetting(choice_history_setting)
            previous_remember_choices = settings:readSetting(remember_choices_setting)
            settings:delSetting(choice_history_setting)
            settings:delSetting(remember_choices_setting)
            settings:saveSetting("keyboard_layout", layout)
            settings:saveSetting("keyboard_remember_layout", true)
            settings:delSetting(simplified_setting)
            previous_dictionary = package.loaded[Dictionary_module]
            package.loaded[Dictionary_module] = {
                lookup = function(code, limit, offset, simplified)
                    local entries = ({
                        ["ㄋㄧˇ"] = simplified and { "你", "妳", "拟", "倪", "旎" }
                            or { "你", "妳", "擬", "倪", "旎" },
                        ["ㄋㄧˇㄏㄠˇ"] = { "你好" },
                        ["ㄅ"] = { "吧", "爸", "八", "巴", "把", "拔", "罷", "霸", "芭", "捌" },
                        ["ㄉ"] = {},
                        ["ㄍ"] = { "各種各樣的長詞", "更長更長的候選詞", "高", "個" },
                        ["ㄕˉ"] = { simplified and "诗" or "詩" },
                    })[code] or {}
                    if code == "ㄉ" then
                        for i = 1, 50 do entries[i] = "字" end
                    end
                    local result = {}
                    for i = offset + 1, math.min(#entries, offset + limit) do
                        table.insert(result, entries[i])
                    end
                    return result
                end,
            }
        end)

        after_each(function()
            if inputbox then inputbox:onCloseWidget() end
            inputbox = nil
            package.loaded[Dictionary_module] = previous_dictionary
            settings:saveSetting("keyboard_layout", previous_layout)
            settings:saveSetting("keyboard_remember_layout", previous_remember)
            settings:saveSetting(simplified_setting, previous_simplified)
            settings:saveSetting(choice_history_setting, previous_choice_history)
            settings:saveSetting(remember_choices_setting, previous_remember_choices)
        end)

        it("falls back safely when composition lacks attachPanel", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local detached = false
            keyboard:detachComposition()
            keyboard.composition = {
                detach = function() detached = true end,
            }
            assert.has_no.errors(function()
                keyboard:addKeys()
            end)
            assert.is_true(detached)
            assert.is_nil(keyboard.composition)
        end)

        it("falls back safely when composition lacks detach", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            keyboard:detachComposition()
            keyboard.composition = {}
            assert.has_no.errors(function()
                keyboard:detachComposition()
            end)
            assert.is_nil(keyboard.composition)
        end)

        it("falls back to the standard keyboard when the composition is incomplete", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local keyboard_layout = require("ui/data/keyboardlayouts/bopomofo_keyboard")
            local orig_new_composition = keyboard_layout.newComposition
            finally(function()
                keyboard_layout.newComposition = orig_new_composition
            end)
            keyboard_layout.newComposition = function()
                return {}
            end
            assert.has_no.errors(function()
                keyboard:init()
            end)
            assert.is_nil(keyboard.composition)
        end)

        it("keeps the main keyboard in eleven equal-width columns", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            for row = 2, 5 do
                assert.equals(11, #keyboard.layout[row])
                for _, key in ipairs(keyboard.layout[row]) do
                    assert.equals(keyboard.layout[2][1].width, key.width)
                end
            end
            assert.equals("，", keyboard.layout[3][11].key)
            assert.equals("。", keyboard.layout[4][11].key)
            assert.equals("", keyboard.layout[5][11].label)
            local enter_key = keyboard.layout[6][6]
            assert.equals("\n", enter_key.key)
            assert.equals(2 * keyboard.layout[2][1].width + keyboard.key_padding, enter_key.width)
            press(keyboard, "，")
            press(keyboard, "。")
            assert.equals("，。", inputbox:getText())
        end)

        it("shows the script toggle only in the Zhuyin layer", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            press(keyboard, "繁")
            for _, modes in ipairs{ { "ABC", "注音" }, { "符", "返回" } } do
                press(keyboard, modes[1])
                for _, key in ipairs(keyboard.layout[6]) do
                    assert.is_not.equal("繁", key.label)
                    assert.is_not.equal("←", key.label)
                    assert.is_not.equal("→", key.label)
                end
                local bottom_row = keyboard.layout[6]
                assert.equals("↓⌨", bottom_row[#bottom_row].label)
                local enter_key = bottom_row[#bottom_row - 1]
                assert.equals("\n", enter_key.key)
                assert.equals(2 * keyboard.layout[2][1].width + keyboard.key_padding, enter_key.width)
                press(keyboard, modes[2])
                assert.equals("简", keyboard.layout[6][4].label_widget.text)
            end
        end)

        it("switches candidate script in place and remembers it for new keyboards", function()
            inputbox = InputText:new{ text = "詩" }
            local keyboard = inputbox.keyboard
            local script_key = keyboard.layout[6][4]
            assert.equals("繁", script_key.label_widget.text)
            for _, symbol in ipairs{ "ㄋ", "ㄧ", "ˇ" } do press(keyboard, symbol) end
            assert.equals("擬", keyboard.composition.candidates[3])
            script_key:onTapSelect(true)
            assert.equals("简", script_key.label_widget.text)
            assert.same({ "ㄋ", "ㄧ", "ˇ" }, keyboard.composition.parts)
            assert.equals("拟", keyboard.composition.candidates[3])
            assert.equals("詩", inputbox:getText())
            press(keyboard, "拟")
            assert.equals("詩拟", inputbox:getText())

            inputbox:initKeyboard()
            assert.equals("简", inputbox.keyboard.layout[6][4].label_widget.text)
        end)

        it("prioritizes an explicitly chosen first-row candidate for the same code and script", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local function type_ni()
                for _, symbol in ipairs{ "ㄋ", "ㄧ", "ˇ" } do press(keyboard, symbol) end
            end

            type_ni()
            press(keyboard, "擬")
            type_ni()
            assert.same({ "擬", "你", "妳" }, { unpack(keyboard.composition.candidates, 1, 3) })
            press(keyboard, "繁")
            assert.equals("你", keyboard.composition.candidates[1])
            press(keyboard, "拟")

            settings:saveSetting(remember_choices_setting, false)
            type_ni()
            assert.equals("你", keyboard.composition.candidates[1])
            press(keyboard, "妳")
            settings:saveSetting(remember_choices_setting, true)
            type_ni()
            assert.equals("拟", keyboard.composition.candidates[1])
        end)

        it("records Enter but leaves implicit punctuation commits out of the history", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local History = require(History_module)
            local code = "ㄕˉ"

            for _, symbol in ipairs{ "ㄕ", " ", "，" } do press(keyboard, symbol) end
            assert.equals("詩，", inputbox:getText())
            assert.is_nil(History.get(code, false))

            for _, symbol in ipairs{ "ㄕ", " ", "\n" } do press(keyboard, symbol) end
            assert.equals("詩", History.get(code, false))
        end)

        it("keeps candidate row boundaries and pagination when a choice is remembered", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local composition = keyboard.composition
            local History = require(History_module)
            History.remember("ㄅ", false, "捌")
            press(keyboard, "ㄅ")
            assert.equals("吧", composition.candidates[1])
            press(keyboard, "⌄")

            local original = { unpack(composition.candidates) }
            History.remember("ㄅ", false, original[2])
            composition:updateCandidates(0)
            local expected = { unpack(original) }
            expected[1], expected[2] = expected[2], expected[1]
            assert.same(expected, composition.candidates)

            composition:updateCandidates(1)
            local later_page = { unpack(composition.candidates) }
            settings:saveSetting(remember_choices_setting, false)
            composition:updateCandidates(1)
            assert.same(later_page, composition.candidates)
        end)

        it("clears both scripts after confirming the layout menu action", function()
            local History = require(History_module)
            local UIManager = require("ui/uimanager")
            local menu = History.genMenuItems()
            local dialog
            History.remember("ㄅ", false, "罷")
            History.remember("ㄅ", true, "罢")
            settings:saveSetting(remember_choices_setting, false)
            settings:saveSetting(simplified_setting, true)

            local show = stub(UIManager, "show", function(_, widget) dialog = widget end)
            local flush = stub(settings, "flush")
            menu[2].callback()
            local saved_before_confirmation = menu[2].enabled_func()
            dialog.ok_callback()
            local menu_disabled_after_clearing = not menu[2].enabled_func()
            flush:revert()
            show:revert()

            assert.is_true(saved_before_confirmation)
            assert.is_true(menu_disabled_after_clearing)
            assert.is_false(settings:readSetting(remember_choices_setting))
            assert.is_true(settings:readSetting(simplified_setting))
            settings:saveSetting(remember_choices_setting, true)
            assert.is_nil(History.get("ㄅ", false))
            assert.is_nil(History.get("ㄅ", true))
        end)

        it("evicts the least recently chosen code when the history reaches its limit", function()
            local History = require(History_module)
            for index = 1, 200 do History.remember(tostring(index), false, "字") end
            History.remember("1", false, "新")
            History.remember("201", true, "新")

            assert.equals(200, settings:readSetting(choice_history_setting).count)
            assert.equals("新", History.get("1", false))
            assert.is_nil(History.get("2", false))
            assert.equals("新", History.get("201", true))
        end)

        it("reserves the same strip geometry before and after the first lookup", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local panel
            local attach_panel = keyboard.composition.attachPanel
            keyboard.composition.attachPanel = function(composition, VirtualKey, group, ...)
                attach_panel(composition, VirtualKey, group, ...)
                panel = group[1]
            end
            keyboard:addKeys()
            local initial = panel:getSize()
            assert.equals(keyboard.layout[2][1].height + keyboard.key_padding, initial.h)
            press(keyboard, "ㄕ")
            assert.equals("ㄕ", keyboard.layout[1][1].label)
            assert.same({}, keyboard.composition.candidates)
            assert.same(initial, panel:getSize())
            press(keyboard, "")
            press(keyboard, "ㄅ")
            assert.equals("ㄅ", keyboard.layout[1][1].label)
            assert.is_true(#keyboard.composition.candidates > 0)
            assert.same(initial, panel:getSize())
            press(keyboard, "")
            assert.same(initial, panel:getSize())
        end)

        it("distributes the spare strip width among the visible candidates", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            press(keyboard, "ㄅ")
            local strip = keyboard.layout[1]
            assert.equals("⌄", strip[#strip].label)
            local occupied = (#strip - 1) * keyboard.key_padding
            for _, key in ipairs(strip) do occupied = occupied + key.width end
            assert.equals(keyboard.width - 2 * keyboard.padding - 2 * keyboard.key_padding, occupied)
        end)

        it("expands candidates and returns to composition without committing it", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            press(keyboard, "ㄅ")
            assert.is_true(#keyboard.composition.candidates <= 8)
            press(keyboard, "⌄")
            assert.is_true(keyboard.composition.expanded)
            assert.same({ "ㄅ" }, keyboard.composition.parts)
            assert.equals("", inputbox:getText())
            keyboard.composition:setExpanded(false)
            assert.is_nil(keyboard.composition.expanded)
            assert.same({ "ㄅ" }, keyboard.composition.parts)
            press(keyboard, "⌄")
            press(keyboard, "芭")
            assert.equals("芭", inputbox:getText())
            assert.is_nil(keyboard.composition.expanded)
        end)

        it("fills the five candidate rows above the expanded controls", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            press(keyboard, "ㄉ")
            press(keyboard, "⌄")
            assert.equals(6, #keyboard.layout)
            for row = 1, 5 do
                assert.is_true(#keyboard.layout[row] > 0)
                assert.is_true(#keyboard.layout[row] <= 8)
            end
            assert.equals("↓⌨", keyboard.layout[6][#keyboard.layout[6]].label)
        end)

        it("sizes long candidates and keeps their order across pages", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            press(keyboard, "ㄍ")
            local candidates = keyboard.composition.candidates
            assert.equals("各種各樣的長詞", candidates[1])
            if #candidates < 4 then
                press(keyboard, "⌄")
                assert.equals("各種各樣的長詞", keyboard.composition.candidates[1])
            end
            assert.equals("", inputbox:getText())
        end)

        it("uses smart space for first tone and commits on second space, toned, no-first-tone, enter, or punctuation", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            for _, symbol in ipairs{ "ㄋ", "ㄧ", "ˇ", "ㄏ", "ㄠ", "ˇ", "\n" } do
                press(keyboard, symbol)
            end
            assert.equals("你好", inputbox:getText())

            press(keyboard, " ")
            assert.equals("你好 ", inputbox:getText())

            press(keyboard, "ㄕ")
            press(keyboard, " ")
            assert.same({ "ㄕ", "ˉ" }, keyboard.composition.parts)
            press(keyboard, " ")
            assert.equals("你好 詩", inputbox:getText())

            for _, symbol in ipairs{ "ㄋ", "ㄧ", "ˇ", " " } do press(keyboard, symbol) end
            assert.equals("你好 詩你", inputbox:getText())

            press(keyboard, "ㄅ")
            press(keyboard, " ")
            assert.equals("你好 詩你吧", inputbox:getText())

            for _, symbol in ipairs{ "ㄕ", " ", "，" } do press(keyboard, symbol) end
            assert.equals("你好 詩你吧詩，", inputbox:getText())

            press(keyboard, "ㄕ")
            press(keyboard, "。")
            assert.same({ "ㄕ" }, keyboard.composition.parts)
        end)

        it("supports Row 1 north-swipe digits and swipe punctuation", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local expected_digits = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-" }
            for col, digit in ipairs(expected_digits) do
                local key = keyboard.layout[2][col]
                assert.equals(digit, key.alt_label)
                assert.equals(digit, key.key_chars.north)
                key.swipe_callback({ direction = "north" })
            end
            local comma = keyboard.layout[3][11]
            local period = keyboard.layout[4][11]
            assert.equals("！", comma.alt_label)
            assert.equals("？", period.alt_label)
            comma.swipe_callback({ direction = "north" })
            comma.swipe_callback({ direction = "east" })
            comma.swipe_callback({ direction = "southwest" })
            period.swipe_callback({ direction = "north" })
            assert.equals("1234567890-！「」？", inputbox:getText())
        end)

        it("corrects same-slot typos and splits toneless multi-syllable input", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            local composition = keyboard.composition

            press(keyboard, "ㄅ")
            press(keyboard, "ㄆ")
            assert.same({ "ㄆ" }, composition.parts)
            press(keyboard, "ㄧ")
            press(keyboard, "ㄨ")
            assert.same({ "ㄆ", "ㄨ" }, composition.parts)
            press(keyboard, "ㄚ")
            press(keyboard, "ㄞ")
            assert.same({ "ㄆ", "ㄨ", "ㄞ" }, composition.parts)
            press(keyboard, "ˇ")
            press(keyboard, "ˋ")
            assert.same({ "ㄆ", "ㄨ", "ㄞ", "ˋ" }, composition.parts)
            press(keyboard, "")
            assert.same({ "ㄆ", "ㄨ", "ㄞ" }, composition.parts)
            composition:reset(true)

            for _, symbol in ipairs{ "ㄗ", "ㄌ", "ㄧ", "ㄠ", "ˋ", "ㄐ", "ㄧ", "ㄚ", "ˊ" } do
                press(keyboard, symbol)
            end
            assert.equals(3, #composition.syllables)
            assert.same({ "ㄗ", "ㄌ", "ㄧ", "ㄠ", "ˋ", "ㄐ", "ㄧ", "ㄚ", "ˊ" }, composition.parts)
            composition:reset(true)

            for _, symbol in ipairs{ "ㄉ", "ㄚ", "ㄐ", "ㄧ", "ㄚ" } do press(keyboard, symbol) end
            assert.equals(2, #composition.syllables)
            assert.equals("ㄉㄚ", composition.syllables[1].init .. composition.syllables[1].fin)
            assert.equals("ㄐㄧㄚ", composition.syllables[2].init .. composition.syllables[2].med .. composition.syllables[2].fin)
            composition:reset(true)

            for _, symbol in ipairs{ "ㄐ", "ㄧ", "ㄝ", "ㄩ", "ㄣ" } do press(keyboard, symbol) end
            assert.equals(2, #composition.syllables)
            composition:reset(true)

            for _, symbol in ipairs{ "ㄋ", "ㄩ", "ㄦ" } do press(keyboard, symbol) end
            assert.equals(2, #composition.syllables)
            assert.equals("ㄦ", composition.syllables[2].fin)
            composition:reset(true)

            press(keyboard, "ㄕ")
            press(keyboard, "ㄕ")
            assert.equals(2, #composition.syllables)
        end)

        it("commits multi-syllable prefixes progressively without dropping remaining syllables", function()
            inputbox = InputText:new{}
            local keyboard = inputbox.keyboard
            for _, symbol in ipairs{ "ㄋ", "ㄧ", "ˇ", "ㄏ", "ㄠ", "ˇ", "ㄅ" } do
                press(keyboard, symbol)
            end
            assert.equals(3, #keyboard.composition.syllables)
            assert.equals("你好", keyboard.composition.candidates[1])
            press(keyboard, "你好")
            assert.equals("你好", inputbox:getText())
            assert.same({ "ㄅ" }, keyboard.composition.parts)
            assert.equals("吧", keyboard.composition.candidates[1])
            press(keyboard, "吧")
            assert.equals("你好吧", inputbox:getText())
            assert.same({}, keyboard.composition.parts)
        end)

        it("retains composition on explicit hide and clears it on cursor or layer changes", function()
            inputbox = InputText:new{ text = "original" }
            local keyboard = inputbox.keyboard
            for _, symbol in ipairs{ "ㄋ", "ㄧ", "" } do press(keyboard, symbol) end
            assert.same({ "ㄋ" }, keyboard.composition.parts)
            keyboard.composition.preserve_on_hide = true
            keyboard:onCloseWidget()
            keyboard.composition.preserve_on_hide = nil
            assert.same({ "ㄋ" }, keyboard.composition.parts)
            inputbox:leftChar()
            assert.same({}, keyboard.composition.parts)
            press(keyboard, "ㄋ")
            press(keyboard, "ABC")
            assert.same({}, keyboard.composition.parts)
            press(keyboard, "x")
            assert.equals("originaxl", inputbox:getText())
        end)

        it("leaves external input independent of composition", function()
            inputbox = InputText:new{}
            press(inputbox.keyboard, "ㄋ")
            inputbox:onTextInput("abc ")
            assert.equals("abc ", inputbox:getText())
            assert.same({}, inputbox.keyboard.composition.parts)
        end)

        it("uses the standard keyboard for passwords and numeric input", function()
            inputbox = InputText:new{ text_type = "password", show_password_toggle = false }
            assert.is_nil(inputbox.keyboard.composition)
            press(inputbox.keyboard, "a")
            assert.equals("a", inputbox:getText())
            inputbox:onCloseWidget()
            inputbox = InputText:new{ input_type = "number" }
            assert.is_nil(inputbox.keyboard.composition)
            press(inputbox.keyboard, "1")
            assert.equals("1", inputbox:getText())
        end)
    end)
end)
