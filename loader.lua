local Translate
do
    local HttpService = game:GetService("HttpService")
    local Codes = { "en", "es", "pt-BR", "fr", "de", "it", "nl", "pl", "ru", "uk", "tr", "ar", "id", "ms", "vi", "th", "tl", "ja", "ko", "zh-CN", "zh-TW", "hi", "ro", "cs", "hu", "sv" }
    local Words, Code

    local function Load(path)
        local ok, data = pcall(function() return isfile(path) and HttpService:JSONDecode(readfile(path)) end)
        return ok and type(data) == "table" and data or nil
    end

    local function Language()
        local saved = Load("nobulem/language.json")
        if saved and saved.Auto == false then return "en" end
        if saved and table.find(Codes, saved.Language) then return saved.Language end
        local ok, locale = pcall(function() return game:GetService("LocalizationService").RobloxLocaleId end)
        locale = ok and string.lower(tostring(locale)) or "en"
        local prefix = string.match(locale, "^%a+") or "en"
        if prefix == "zh" then
            for _, tag in ipairs({ "tw", "hant", "hk" }) do
                if string.find(locale, tag, 1, true) then return "zh-TW" end
            end
            return "zh-CN"
        end
        if prefix == "pt" then return "pt-BR" end
        if prefix == "fil" then return "tl" end
        return table.find(Codes, prefix) and prefix or "en"
    end

    local catalog = [==[{"ar":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf لا يدعم هذه اللعبة بعد.","{0} is under maintenance. Try again later.":"{0} تحت الصيانة. حاول لاحقًا.","You're in the lobby. Join a game, then execute again.":"أنت في اللوبي. ادخل لعبة ثم شغّل السكربت مجددًا.","{0} is discontinued for now. Try again later.":"{0} متوقف حاليًا. حاول لاحقًا.","Under maintenance":"تحت الصيانة","Please don't run older copies until it's back.":"لا تشغّل النسخ القديمة حتى يعود.","Close":"إغلاق"},"cs":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf tuto hru zatím nepodporuje.","{0} is under maintenance. Try again later.":"{0} má údržbu. Zkus to později.","You're in the lobby. Join a game, then execute again.":"Jsi v lobby. Připoj se do hry a spusť to znovu.","{0} is discontinued for now. Try again later.":"{0} je zatím ukončen. Zkus to později.","Under maintenance":"probíhá údržba","Please don't run older copies until it's back.":"do návratu nespouštěj starší kopie.","Close":"zavřít"},"de":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf unterstützt dieses Spiel noch nicht.","{0} is under maintenance. Try again later.":"{0} wird gerade gewartet. Versuch es später noch mal.","You're in the lobby. Join a game, then execute again.":"Du bist in der Lobby. Tritt einem Spiel bei und führe es dann erneut aus.","{0} is discontinued for now. Try again later.":"{0} ist vorerst eingestellt. Versuch es später noch mal.","Under maintenance":"wartungsarbeiten","Please don't run older copies until it's back.":"nutze bis dahin keine älteren Kopien.","Close":"schließen"},"es":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf todavía no es compatible con este juego.","{0} is under maintenance. Try again later.":"{0} está en mantenimiento. Inténtalo más tarde.","You're in the lobby. Join a game, then execute again.":"Estás en el lobby. Entra a una partida y ejecuta de nuevo.","{0} is discontinued for now. Try again later.":"{0} está descontinuado por ahora. Inténtalo más tarde.","Under maintenance":"en mantenimiento","Please don't run older copies until it's back.":"no uses copias antiguas hasta que vuelva.","Close":"cerrar"},"fr":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf ne prend pas encore en charge ce jeu.","{0} is under maintenance. Try again later.":"{0} est en maintenance. Réessaie plus tard.","You're in the lobby. Join a game, then execute again.":"Tu es dans le lobby. Rejoins une partie, puis exécute à nouveau.","{0} is discontinued for now. Try again later.":"{0} est arrêté pour le moment. Réessaie plus tard.","Under maintenance":"en maintenance","Please don't run older copies until it's back.":"n'utilise pas d'anciennes copies d'ici là.","Close":"fermer"},"hi":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf अभी इस गेम को सपोर्ट नहीं करता।","{0} is under maintenance. Try again later.":"{0} मेंटेनेंस में है। बाद में कोशिश करो।","You're in the lobby. Join a game, then execute again.":"आप लॉबी में हैं। गेम में जाओ, फिर दोबारा चलाओ।","{0} is discontinued for now. Try again later.":"{0} फिलहाल बंद है। बाद में कोशिश करो।","Under maintenance":"मेंटेनेंस जारी","Please don't run older copies until it's back.":"वापस आने तक पुरानी कॉपी मत चलाओ।","Close":"बंद करो"},"hu":{"nobulem.wtf doesn't support this game yet.":"A nobulem.wtf még nem támogatja ezt a játékot.","{0} is under maintenance. Try again later.":"{0} karbantartás alatt áll. Próbáld később.","You're in the lobby. Join a game, then execute again.":"A lobbyban vagy. Lépj be egy játékba, majd futtasd újra.","{0} is discontinued for now. Try again later.":"{0} egyelőre szünetel. Próbáld később.","Under maintenance":"karbantartás","Please don't run older copies until it's back.":"addig ne futtass régebbi másolatot.","Close":"bezárás"},"id":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf belum mendukung game ini.","{0} is under maintenance. Try again later.":"{0} sedang dalam pemeliharaan. Coba lagi nanti.","You're in the lobby. Join a game, then execute again.":"Kamu di lobi. Masuk ke game, lalu jalankan lagi.","{0} is discontinued for now. Try again later.":"{0} dihentikan untuk sementara. Coba lagi nanti.","Under maintenance":"pemeliharaan","Please don't run older copies until it's back.":"jangan pakai salinan lama sampai kembali.","Close":"tutup"},"it":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf non supporta ancora questo gioco.","{0} is under maintenance. Try again later.":"{0} è in manutenzione. Riprova più tardi.","You're in the lobby. Join a game, then execute again.":"Sei nella lobby. Entra in una partita, poi esegui di nuovo.","{0} is discontinued for now. Try again later.":"{0} è sospeso per ora. Riprova più tardi.","Under maintenance":"in manutenzione","Please don't run older copies until it's back.":"non usare vecchie copie finché non torna.","Close":"chiudi"},"ja":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf はまだこのゲームに対応していません。","{0} is under maintenance. Try again later.":"{0} はメンテナンス中です。後でもう一度お試しください。","You're in the lobby. Join a game, then execute again.":"ロビーにいます。ゲームに参加してから再実行してください。","{0} is discontinued for now. Try again later.":"{0} は現在提供を停止しています。後でもう一度お試しください。","Under maintenance":"メンテナンス中","Please don't run older copies until it's back.":"再開まで古いコピーを実行しないでください。","Close":"閉じる"},"ko":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf는 아직 이 게임을 지원하지 않아요.","{0} is under maintenance. Try again later.":"{0} 점검 중이에요. 나중에 다시 시도하세요.","You're in the lobby. Join a game, then execute again.":"로비에 있어요. 게임에 들어간 뒤 다시 실행하세요.","{0} is discontinued for now. Try again later.":"{0} 지원이 잠시 중단됐어요. 나중에 다시 시도하세요.","Under maintenance":"점검 중","Please don't run older copies until it's back.":"다시 열릴 때까지 이전 버전을 쓰지 마세요.","Close":"닫기"},"ms":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf belum menyokong permainan ini.","{0} is under maintenance. Try again later.":"{0} sedang diselenggara. Cuba lagi nanti.","You're in the lobby. Join a game, then execute again.":"Kau di lobi. Masuk permainan, kemudian jalankan lagi.","{0} is discontinued for now. Try again later.":"{0} dihentikan buat masa ini. Cuba lagi nanti.","Under maintenance":"penyelenggaraan","Please don't run older copies until it's back.":"jangan guna salinan lama sehingga ia kembali.","Close":"tutup"},"nl":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf ondersteunt deze game nog niet.","{0} is under maintenance. Try again later.":"{0} is in onderhoud. Probeer het later opnieuw.","You're in the lobby. Join a game, then execute again.":"Je zit in de lobby. Join een game en voer het opnieuw uit.","{0} is discontinued for now. Try again later.":"{0} is voorlopig stopgezet. Probeer het later opnieuw.","Under maintenance":"in onderhoud","Please don't run older copies until it's back.":"gebruik tot die tijd geen oude kopieën.","Close":"sluiten"},"pl":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf nie obsługuje jeszcze tej gry.","{0} is under maintenance. Try again later.":"{0} jest w trakcie konserwacji. Spróbuj później.","You're in the lobby. Join a game, then execute again.":"Jesteś w lobby. Dołącz do gry i uruchom ponownie.","{0} is discontinued for now. Try again later.":"{0} jest na razie wycofane. Spróbuj później.","Under maintenance":"przerwa techniczna","Please don't run older copies until it's back.":"nie używaj starszych kopii do czasu powrotu.","Close":"zamknij"},"pt-BR":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf ainda não tem suporte para este jogo.","{0} is under maintenance. Try again later.":"{0} está em manutenção. Tente mais tarde.","You're in the lobby. Join a game, then execute again.":"Você está no lobby. Entre em uma partida e execute de novo.","{0} is discontinued for now. Try again later.":"{0} foi descontinuado por enquanto. Tente mais tarde.","Under maintenance":"em manutenção","Please don't run older copies until it's back.":"não use cópias antigas até ele voltar.","Close":"fechar"},"ro":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf nu suportă încă acest joc.","{0} is under maintenance. Try again later.":"{0} este în mentenanță. Încearcă mai târziu.","You're in the lobby. Join a game, then execute again.":"Ești în lobby. Intră într-un joc, apoi execută din nou.","{0} is discontinued for now. Try again later.":"{0} este oprit momentan. Încearcă mai târziu.","Under maintenance":"în mentenanță","Please don't run older copies until it's back.":"nu folosi copii vechi până revine.","Close":"închide"},"ru":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf пока не поддерживает эту игру.","{0} is under maintenance. Try again later.":"{0} на техобслуживании. Попробуйте позже.","You're in the lobby. Join a game, then execute again.":"Вы в лобби. Зайдите в игру и запустите снова.","{0} is discontinued for now. Try again later.":"{0} пока не поддерживается. Попробуйте позже.","Under maintenance":"техработы","Please don't run older copies until it's back.":"не запускайте старые копии до возвращения.","Close":"закрыть"},"sv":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf stöder inte det här spelet än.","{0} is under maintenance. Try again later.":"{0} är under underhåll. Försök igen senare.","You're in the lobby. Join a game, then execute again.":"Du är i lobbyn. Gå med i ett spel och kör sedan igen.","{0} is discontinued for now. Try again later.":"{0} är nedlagt tills vidare. Försök igen senare.","Under maintenance":"underhåll pågår","Please don't run older copies until it's back.":"kör inga äldre kopior tills det är tillbaka.","Close":"stäng"},"th":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf ยังไม่รองรับเกมนี้","{0} is under maintenance. Try again later.":"{0} กำลังปิดปรับปรุง ลองใหม่ภายหลัง","You're in the lobby. Join a game, then execute again.":"คุณอยู่ในล็อบบี้ เข้าเกมแล้วรันอีกครั้ง","{0} is discontinued for now. Try again later.":"{0} หยุดให้บริการชั่วคราว ลองใหม่ภายหลัง","Under maintenance":"ปิดปรับปรุง","Please don't run older copies until it's back.":"อย่าใช้เวอร์ชันเก่าจนกว่าจะกลับมา","Close":"ปิด"},"tl":{"nobulem.wtf doesn't support this game yet.":"Hindi pa suportado ng nobulem.wtf ang larong ito.","{0} is under maintenance. Try again later.":"Naka-maintenance ang {0}. Subukan ulit mamaya.","You're in the lobby. Join a game, then execute again.":"Nasa lobby ka. Sumali sa laro, saka i-execute ulit.","{0} is discontinued for now. Try again later.":"Itinigil muna ang {0}. Subukan ulit mamaya.","Under maintenance":"naka-maintenance","Please don't run older copies until it's back.":"huwag gumamit ng lumang kopya muna.","Close":"isara"},"tr":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf bu oyunu henüz desteklemiyor.","{0} is under maintenance. Try again later.":"{0} bakımda. Daha sonra tekrar dene.","You're in the lobby. Join a game, then execute again.":"Lobidesin. Bir oyuna gir, sonra tekrar çalıştır.","{0} is discontinued for now. Try again later.":"{0} şimdilik durduruldu. Daha sonra tekrar dene.","Under maintenance":"Bakımda","Please don't run older copies until it's back.":"Geri gelene kadar eski kopyaları çalıştırma.","Close":"Kapat"},"uk":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf поки не підтримує цю гру.","{0} is under maintenance. Try again later.":"{0} на техобслуговуванні. Спробуй пізніше.","You're in the lobby. Join a game, then execute again.":"Ти в лобі. Зайди в гру й запусти знову.","{0} is discontinued for now. Try again later.":"{0} поки не підтримується. Спробуй пізніше.","Under maintenance":"техроботи","Please don't run older copies until it's back.":"не запускай старі копії до повернення.","Close":"закрити"},"vi":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf chưa hỗ trợ game này.","{0} is under maintenance. Try again later.":"{0} đang bảo trì. Hãy thử lại sau.","You're in the lobby. Join a game, then execute again.":"Bạn đang ở sảnh. Vào trận rồi chạy lại.","{0} is discontinued for now. Try again later.":"{0} tạm thời ngừng hỗ trợ. Hãy thử lại sau.","Under maintenance":"đang bảo trì","Please don't run older copies until it's back.":"đừng chạy bản cũ cho đến khi hoạt động lại.","Close":"đóng"},"zh-CN":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf 暂不支持此游戏。","{0} is under maintenance. Try again later.":"{0} 正在维护，请稍后再试。","You're in the lobby. Join a game, then execute again.":"你在大厅中。请先加入游戏，再重新执行。","{0} is discontinued for now. Try again later.":"{0} 暂时停用，请稍后再试。","Under maintenance":"维护中","Please don't run older copies until it's back.":"恢复之前请勿运行旧版本。","Close":"关闭"},"zh-TW":{"nobulem.wtf doesn't support this game yet.":"nobulem.wtf 尚未支援此遊戲。","{0} is under maintenance. Try again later.":"{0} 正在維護，請稍後再試。","You're in the lobby. Join a game, then execute again.":"你在大廳中。請先加入遊戲，再重新執行。","{0} is discontinued for now. Try again later.":"{0} 暫時停用，請稍後再試。","Under maintenance":"維護中","Please don't run older copies until it's back.":"恢復之前請勿執行舊版本。","Close":"關閉"}}]==]
    Translate = function(template, value)
        Code = Code or Language()
        if Code ~= "en" then
            Words = Words or HttpService:JSONDecode(catalog)[Code] or {}
        end
        local text = Code ~= "en" and type(Words[template]) == "string" and Words[template] or template
        return (string.gsub(text, "{0}", function() return tostring(value) end))
    end
end

local Notify
do
    local TweenService = game:GetService("TweenService")
    local Players = game:GetService("Players")
    local Fast = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    local Colors = { success = Color3.fromRGB(112, 205, 132), error = Color3.fromRGB(235, 104, 104), info = Color3.fromRGB(159, 109, 255) }
    local Gui, Area
    local Stack = {}

    local function EnsureGui()
        if Gui and Gui.Parent then return end
        Gui = Instance.new("ScreenGui")
        Gui.Name = "NobulemLoaderNotifications"
        Gui.IgnoreGuiInset = true
        Gui.ResetOnSpawn = false
        Gui.DisplayOrder = 1000
        local placed = false
        if type(gethui) == "function" then placed = pcall(function() Gui.Parent = gethui() end) and Gui.Parent ~= nil end
        if not placed then placed = pcall(function() Gui.Parent = game:GetService("CoreGui") end) and Gui.Parent ~= nil end
        if not placed then Gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui", 10) end
        Area = Instance.new("Frame")
        Area.BackgroundTransparency = 1
        Area.Position = UDim2.fromOffset(16, 16)
        Area.Size = UDim2.fromOffset(600, 600)
        Area.Parent = Gui
    end

    local function Restack()
        local y = 0
        for index = #Stack, 1, -1 do
            local item = Stack[index]
            TweenService:Create(item.Frame, Fast, { Position = UDim2.fromOffset(0, y) }):Play()
            y += item.Height + 8
        end
    end

    local Icons = {
        success = { { "f", 2, 8.4, 6.2, 2, 45 }, { "f", 5.2, 6.8, 10, 2, -45 } },
        error = { { "f", 1, 1, 14, 14 }, { "h", 7, 3.6, 2, 6 }, { "h", 7, 10.8, 2, 2 } },
        info = { { "f", 1, 1, 14, 14 }, { "h", 7, 6.6, 2, 6 }, { "h", 7, 3.4, 2, 2 } },
    }

    local function Push(text, kind, color, duration)
        EnsureGui()
        local frame = Instance.new("Frame")
        frame.BackgroundColor3 = Color3.fromRGB(16, 16, 18)
        frame.BorderSizePixel = 0
        frame.Size = UDim2.fromOffset(60, 28)
        frame.Position = UDim2.fromOffset(-36, 0)
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(0, 6)
        corner.Parent = frame
        local stroke = Instance.new("UIStroke")
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Color = Color3.fromRGB(44, 42, 52)
        stroke.Parent = frame
        local icon = Instance.new("Frame")
        icon.BackgroundTransparency = 1
        icon.Position = UDim2.fromOffset(8, 7)
        icon.Size = UDim2.fromOffset(14, 14)
        icon.Parent = frame
        local parts = {}
        for _, part in ipairs(Icons[kind] or Icons.info) do
            local piece = Instance.new("Frame")
            piece.BorderSizePixel = 0
            piece.BackgroundColor3 = part[1] == "h" and frame.BackgroundColor3 or color
            piece.Position = UDim2.fromScale(part[2] / 16, part[3] / 16)
            piece.Size = UDim2.fromScale(part[4] / 16, part[5] / 16)
            piece.Rotation = part[6] or 0
            local round = Instance.new("UICorner")
            round.CornerRadius = UDim.new(0.5, 0)
            round.Parent = piece
            piece.Parent = icon
            table.insert(parts, piece)
        end
        local label = Instance.new("TextLabel")
        label.BackgroundTransparency = 1
        label.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
        label.TextSize = 13
        label.TextColor3 = Color3.fromRGB(234, 232, 244)
        label.TextXAlignment = Enum.TextXAlignment.Left
        label.TextYAlignment = Enum.TextYAlignment.Top
        label.TextWrapped = true
        label.Position = UDim2.fromOffset(28, 8)
        label.Size = UDim2.fromOffset(560, 2000)
        label.Text = text
        label.Parent = frame
        local item = { Frame = frame, Height = 28 }
        local function fit()
            local lines = math.max(math.ceil(label.TextBounds.Y), 14)
            local height = math.max(28, lines + 14)
            item.Height = height
            frame.Size = UDim2.fromOffset(math.min(math.ceil(label.TextBounds.X), 560) + 38, height)
            label.Position = UDim2.fromOffset(28, math.floor((height - lines) / 2))
            if table.find(Stack, item) then Restack() end
        end
        label:GetPropertyChangedSignal("TextBounds"):Connect(fit)
        fit()
        frame.Parent = Area
        table.insert(Stack, 1, item)
        Restack()
        task.delay(duration, function()
            local index = table.find(Stack, item)
            if index then table.remove(Stack, index) end
            TweenService:Create(frame, Fast, { Position = UDim2.fromOffset(-36, frame.Position.Y.Offset), BackgroundTransparency = 1 }):Play()
            TweenService:Create(label, Fast, { TextTransparency = 1 }):Play()
            for _, piece in ipairs(parts) do
                TweenService:Create(piece, Fast, { BackgroundTransparency = 1 }):Play()
            end
            TweenService:Create(stroke, Fast, { Transparency = 1 }):Play()
            Restack()
            task.delay(0.3, function()
                frame:Destroy()
                if #Stack == 0 and Gui then
                    Gui:Destroy()
                    Gui, Area = nil, nil
                end
            end)
        end)
    end

    Notify = function(text, kind, duration)
        pcall(Push, tostring(text), kind, Colors[kind] or Colors.info, duration or 6)
    end
end

local function ShowMaintenance(name)
    local TweenService = game:GetService("TweenService")
    local Players = game:GetService("Players")
    local RunService = game:GetService("RunService")
    local RGB, Offset, Dim2 = Color3.fromRGB, UDim2.fromOffset, UDim2.new
    local floor, round = math.floor, math.round
    local FULL = 99
    local okDate, now = pcall(os.date, "*t")
    local christmas = okDate and type(now) == "table" and now.month == 12
    local Theme = christmas and {
        Background = RGB(13, 13, 14), Tab = RGB(9, 9, 10), Outline = RGB(40, 40, 44), Inline = RGB(21, 21, 23),
        Text = RGB(238, 238, 242), InactiveText = RGB(122, 122, 130), Accent = RGB(255, 46, 151), Element = RGB(22, 22, 24),
        Gradient = RGB(170, 170, 176), HoveredElement = RGB(40, 40, 44),
    } or {
        Background = RGB(16, 16, 18), Tab = RGB(12, 11, 14), Outline = RGB(44, 42, 52), Inline = RGB(24, 24, 29),
        Text = RGB(234, 232, 244), InactiveText = RGB(118, 114, 134), Accent = RGB(159, 109, 255), Element = RGB(24, 23, 31),
        Gradient = RGB(166, 164, 175), HoveredElement = RGB(38, 36, 48),
    }
    local Fast = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local Smooth = TweenInfo.new(0.24, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    local W, H = 360, 203

    local function New(class, props, parent)
        local inst = Instance.new(class)
        if inst:IsA("GuiObject") then
            inst.BorderSizePixel = 0
            inst.BackgroundTransparency = 1
        end
        if class == "TextButton" then
            inst.AutoButtonColor = false
            inst.Text = ""
        end
        if class == "TextLabel" then
            inst.FontFace = Font.new("rbxasset://fonts/families/BuilderSans.json", props.Weight or Enum.FontWeight.SemiBold, Enum.FontStyle.Normal)
            inst.TextXAlignment = Enum.TextXAlignment.Left
            inst.TextYAlignment = Enum.TextYAlignment.Top
        end
        for key, value in props do
            if key == "Bg" then
                inst.BackgroundColor3 = value
                inst.BackgroundTransparency = 0
            elseif key == "Radius" then
                local corner = Instance.new("UICorner")
                corner.CornerRadius = value >= FULL and UDim.new(0.5, 0) or UDim.new(0, value)
                corner.Parent = inst
            elseif key == "Border" then
                local stroke = Instance.new("UIStroke")
                stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                stroke.Color = value
                stroke.Parent = inst
            elseif key ~= "Weight" then
                inst[key] = value
            end
        end
        if parent then inst.Parent = parent end
        return inst
    end

    local function Label(parent, value, x, y, rowH, size, color, weight, align, right)
        return New("TextLabel", {
            Text = string.lower(value), TextColor3 = color, TextSize = size + 1, Weight = weight,
            TextXAlignment = align or Enum.TextXAlignment.Left,
            Position = Offset(x, y + math.ceil((rowH - round(size * 0.7)) / 2 - round(size * 0.16))),
            Size = Dim2(1, -x - (right or 0), 0, rowH),
        }, parent)
    end

    local function Hover(button, base)
        local over = false
        local function paint(color) TweenService:Create(button, Fast, { BackgroundColor3 = color }):Play() end
        button.MouseEnter:Connect(function() over = true paint(Theme.HoveredElement) end)
        button.MouseLeave:Connect(function() over = false paint(base) end)
        button.MouseButton1Down:Connect(function() paint(Theme.Inline) end)
        button.MouseButton1Up:Connect(function() paint(over and Theme.HoveredElement or base) end)
    end

    local gui = New("ScreenGui", { Name = "Blossom", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 100000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
    local placed = false
    if type(gethui) == "function" then placed = pcall(function() gui.Parent = gethui() end) and gui.Parent ~= nil end
    if not placed then placed = pcall(function() gui.Parent = game:GetService("CoreGui") end) and gui.Parent ~= nil end
    if not placed then gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui", 10) end

    local shade = New("TextButton", { Modal = true, BackgroundColor3 = RGB(0, 0, 0), Size = UDim2.fromScale(1, 1) }, gui)
    local holder = New("Frame", { Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = Offset(W, H), ZIndex = 10 }, gui)
    local scale = New("UIScale", {}, holder)
    local function fit()
        local size = gui.AbsoluteSize
        if size.X <= 0 then return 1 end
        return math.clamp(math.min((size.X - 24) / W, (size.Y - 80) / H, 2), 0.5, 2)
    end
    scale.Scale = fit() * 0.97
    local root = New("Frame", { Bg = Theme.Background, Active = true, Size = Dim2(1, 0, 1, 0), Radius = 6, Border = Theme.Outline }, holder)
    pcall(function()
        local shadow = Instance.new("UIShadow")
        shadow.BlurRadius = UDim.new(0, 10)
        shadow.Spread = Offset(0, 0)
        shadow.Transparency = 0.3
        shadow.Color = RGB(0, 0, 0)
        shadow.Parent = root
    end)

    local logo = New("ImageLabel", { Image = "rbxassetid://138831083704120", Position = Offset(12, 9), Size = Offset(26, 26) }, root)
    if christmas then
        pcall(function()
            local path = "nobulem_assets/nobulem-christmas-v1.png"
            if isfile(path) then logo.Image = (getcustomasset or getsynasset)(path) end
        end)
    end
    Label(root, "nobulem.wtf", 46, 0, 44, 16, Theme.Text, Enum.FontWeight.Bold)
    local cross = New("TextButton", { Bg = Theme.Inline, Position = Offset(W - 36, 9), Size = Offset(26, 26), Radius = 5, Border = Theme.Outline }, root)
    for _, angle in { 45, -45 } do
        New("Frame", { Bg = Theme.InactiveText, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = Offset(9, 1), Rotation = angle }, cross)
    end
    Hover(cross, Theme.Inline)
    New("Frame", { Bg = Theme.Outline, Position = Offset(0, 44), Size = Dim2(1, 0, 0, 1) }, root)

    local content = New("Frame", { Bg = Theme.Tab, Position = Offset(0, 45), Size = Dim2(1, 0, 1, -45), Radius = 6 }, root)
    New("Frame", { Bg = Theme.Tab, Size = Dim2(1, 0, 0, 12) }, content)
    local section = New("Frame", { Position = Offset(10, 10), Size = Dim2(1, -20, 1, -20) }, content)
    local icon = New("Frame", { Size = Offset(16, 16) }, section)
    New("Frame", { Bg = Theme.InactiveText, Position = Offset(1, 1), Size = Offset(14, 14), Radius = FULL }, icon)
    New("Frame", { Bg = Theme.Tab, Position = Offset(7, 4), Size = Offset(2, 5), Radius = FULL }, icon)
    New("Frame", { Bg = Theme.Tab, Position = Offset(7, 10), Size = Offset(2, 2), Radius = FULL }, icon)
    Label(section, name, 27, 0, 16, 12, Theme.InactiveText)
    local card = New("Frame", { Bg = Theme.Inline, Position = Offset(1, 25), Size = Dim2(1, -2, 1, -26), Radius = 4, Border = Theme.Outline }, section)
    Label(card, Translate("Under maintenance"), 9, 10, 28, 26, Theme.Accent, Enum.FontWeight.Bold, Enum.TextXAlignment.Center, 9)
    Label(card, Translate("Please don't run older copies until it's back."), 9, 43, 16, 12, Theme.InactiveText, nil, Enum.TextXAlignment.Center, 9)
    local close = New("TextButton", { Bg = Theme.Element, Position = Offset(9, 74), Size = Dim2(1, -18, 0, 26), Radius = 3, Border = Theme.Outline }, card)
    New("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(1, 1, 1), Theme.Gradient) }, close)
    Label(close, Translate("Close"), 6, 0, 26, 13, Theme.Text, nil, Enum.TextXAlignment.Center, 6)
    Hover(close, Theme.Element)

    local snowing
    if christmas then
        local snow = New("Frame", { Name = "Snow", Size = Dim2(1, 0, 1, 0), ClipsDescendants = true, ZIndex = 8 }, root)
        local rng, flakes = Random.new(), {}
        for _ = 1, 24 do
            local size = rng:NextInteger(1, 3)
            table.insert(flakes, {
                Frame = New("Frame", { Bg = Color3.new(1, 1, 1), Size = Offset(size, size), Radius = FULL, ZIndex = 8 }, snow),
                X = rng:NextNumber(), Y = rng:NextNumber(-20, H), Speed = 12 + size * 6, Sway = rng:NextNumber(3, 9), Rate = rng:NextNumber(0.6, 1.6), Phase = rng:NextNumber(0, math.pi * 2),
            })
        end
        for _, flake in flakes do flake.Frame.BackgroundTransparency = 0.35 + rng:NextNumber(0, 0.4) end
        snowing = RunService.RenderStepped:Connect(function(dt)
            for _, flake in flakes do
                flake.Y += flake.Speed * dt
                flake.Phase += flake.Rate * dt
                if flake.Y > H + 6 then flake.X, flake.Y = rng:NextNumber(), -6 end
                flake.Frame.Position = Offset(floor(flake.X * W + math.sin(flake.Phase) * flake.Sway), floor(flake.Y))
            end
        end)
    end
    gui.Destroying:Connect(function() if snowing then snowing:Disconnect() end end)
    gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() scale.Scale = fit() end)
    close.Activated:Connect(function() gui:Destroy() end)
    cross.Activated:Connect(function() gui:Destroy() end)
    TweenService:Create(shade, Smooth, { BackgroundTransparency = 0.35 }):Play()
    TweenService:Create(scale, Smooth, { Scale = fit() }):Play()
    return gui
end

local LoaderEnv = (type(getgenv) == "function" and getgenv()) or shared

local previousStart = LoaderEnv.nobulem_loader_started
if type(previousStart) == "number" and os.clock() - previousStart < 15 then
    return
end
LoaderEnv.nobulem_loader_started = os.clock()

local Games = {
    {
        PlaceIds        = { 126053292546368 },
        SubplaceRoots   = { 126053292546368 },
        UniverseId      = 10768266283,
        GameName        = "Fearless Contract",
    },
    {
        PlaceIds        = { 83784149502814 },
        SubplaceRoots   = { 83784149502814 },
        UniverseId      = 10770604649,
        GameName        = "BloxNG",
    },
    {
        PlaceIds        = { 129481103505596 },
        SubplaceRoots   = { 129481103505596 },
        UniverseId      = 10775400864,
        GameName        = "Native Southerner",
    },
    {
        PlaceIds        = { 79546208627805, 126371807511901, 126509999114328 },
        SubplaceRoots   = { 79546208627805 },
        UniverseId      = 7326934954,
        GameName        = "99 Nights in the Forest",
    },
    {
        PlaceIds        = {
            13379208636, 13379349730, 13904207646, 14012874501, 14638336319, 14916516914, 14932214603,
            15030367419, 15220308770, 15374465998, 15824912319, 17688739434, 112374853034490, 126678335159530,
        },
        SubplaceRoots   = { 13379208636 },
        UniverseId      = 4658598196,
        GameName        = "Attack on Titan Revolution",
    },
    {
        PlaceIds        = { 4639625707, 6856061811, 17267897726, 18161998932, 116355587227251 },
        UniverseId      = 1526814825,
        GameName        = "War Tycoon",
    },
    {
        PlaceIds        = { 2753915549, 4442272183, 7449423635 },
        SubplaceRoots   = { 2753915549 },
        UniverseId      = 994732206,
        GameName        = "Blox Fruits",
    },
    {
        PlaceIds        = { 14438406081 },
        UniverseId      = 4987856151,
        GameName        = "Wanted",
    },
    {
        PlaceIds        = { 84448037861644 },
        UniverseId      = 10769552054,
        GameName        = "Urban Reload",
    },
    {
        PlaceIds        = {
            6016716328, 7005753990, 9451104557, 9484492325, 10958232317, 13864209831, 15130508163, 17003530886,
            74767246064721, 77244271732649, 78073853031462, 86991121097984, 91386853670890, 92047435191451,
            92742253895919, 96127042759796, 99388499587789, 102319792688611, 103998171025949, 105638469971133,
            113623351751174, 123343333878430, 125055808970188, 125380695993213, 128763370767026, 133204612069550,
        },
        UniverseId      = 2174306620,
        GameName        = "Beyond Nen",
    },
    {
        PlaceIds        = { 8304191830, 8349889591, 10098525303, 14229762361, 14229839966, 14918509670 },
        SubplaceRoots   = { 8304191830 },
        UniverseId      = 3183403065,
        GameName        = "Anime Adventures",
    },
    {
        PlaceIds        = { 134359460940511 },
        UniverseId      = 10773435967,
        GameName        = "Shinobi Origins",
    },
    {
        PlaceIds        = {
            136406881576517, 13883059853, 11468075017, 5956785391, 9627847912, 75556147183481,
            16205713724, 17047024836, 109676363279588, 130395143593224, 76545296926496,
        },
        UniverseId      = 5595353122,
        GameName        = "Project Slayers 2",
    },
    {
        PlaceIds        = {
            86696142930150, 100040622766961, 108428559529058, 17516596118, 92980558919575, 97804379417079,
            105357751512007, 110169684430399, 122181485177067, 128220027114734, 131008473296170, 134474332601640,
        },
        UniverseId      = 5995470825,
        GameName        = "Hypershot",
    },
    {
        PlaceIds        = { 17625359962, 18126510175, 71874690745115, 117398147513099, 129604661913557, 133215910299950 },
        UniverseId      = 6035872082,
        GameName        = "Rivals",
    },
    {
        PlaceIds        = { 108055619068945 },
        UniverseId      = 9867225552,
        GameName        = "A Bizarre Run",
    },
    {
        PlaceIds        = { 120219252362013 },
        UniverseId      = 10766972131,
        GameName        = "Throw Food For Animals",
    },
    {
        PlaceIds        = { 104067066727140 },
        SubplaceRoots   = { 104067066727140 },
        UniverseId      = 7174773198,
        GameName        = "Vox Seas",
    },
    {
        PlaceIds        = { 16116270224, 16552821455 },
        SubplaceRoots   = { 16116270224 },
        UniverseId      = 5569032992,
        GameName        = "Dandy's World",
    },
    {
        PlaceIds        = { 106931373443671, 76989843787467, 134415766792804 },
        SubplaceRoots   = { 106931373443671 },
        UniverseId      = 10770730129,
        GameName        = "Ragdoll Soccer",
        PlaceNames      = {
            [76989843787467]  = "Ragdoll Soccer (8v8)",
            [134415766792804] = "Ragdoll Soccer (Private Servers)",
        },
    },
    {
        PlaceIds        = { 135856908115931, 124848751642883, 92876937625630 },
        SubplaceRoots   = { 135856908115931 },
        UniverseId      = 7219654364,
        GameName        = "Murderers VS Sheriffs",
    },
    {
        PlaceIds        = { 126607615038559, 79696697291467, 95274786237968, 79592993776638, 111863299469979 },
        UniverseId      = 10773025436,
        GameName        = "Link Start",
    },
    {
        PlaceIds        = { 134478737307892, 106029229464386 },
        UniverseId      = 10778875696,
        GameName        = "Rob Rush",
        PlaceNames      = {
            [134478737307892] = "Rob Rush (Looty Bay)",
            [106029229464386] = "Rob Rush (Looty Sands)",
        },
    },
    {
        PlaceIds        = {
            16732694052, 17800150007, 70451556031302, 72907489978215, 85537329004957,
            99519129453387, 105044186406168, 106011698424775, 112780263016678, 131716211654599,
        },
        SubplaceRoots   = { 16732694052 },
        UniverseId      = 5750914919,
        GameName        = "Fisch",
        PlaceNames      = {
            [72907489978215]  = "Fisch (Second Sea)",
            [70451556031302]  = "Fisch (Deep Sea)",
            [106011698424775] = "Fisch (Deep Sea)",
            [85537329004957]  = "Fisch (Back In Time)",
            [99519129453387]  = "Fisch (Trade Plaza)",
            [112780263016678] = "Fisch (AFK Mine)",
        },
    },
    {
        PlaceIds        = { 1537690962, 15579077077, 17579225831, 17579226768, 137594107439804 },
        SubplaceRoots   = { 1537690962 },
        UniverseId      = 601130232,
        GameName        = "Bee Swarm Simulator",
        PlaceNames      = {
            [15579077077]     = "Bee Swarm Simulator (Hive Hub)",
            [17579225831]     = "Bee Swarm Simulator (Retro Swarm Challenge)",
            [17579226768]     = "Bee Swarm Simulator (Retro Swarm Lobby)",
            [137594107439804] = "Bee Swarm Simulator (Test Place)",
        },
    },
    {
        PlaceIds        = { 127888232241302 },
        SubplaceRoots   = { 127888232241302 },
        UniverseId      = 10774764208,
        GameName        = "Anime Pixel Legends",
    },
    {
        PlaceIds        = { 119048529960596, 99889627739043 },
        SubplaceRoots   = { 119048529960596 },
        UniverseId      = 7094518649,
        GameName        = "Restaurant Tycoon 3",
        PlaceNames      = {
            [99889627739043] = "Restaurant Tycoon 3 (Testing World)",
        },
    },
    {
        PlaceIds        = { 129516203408961 },
        SubplaceRoots   = { 129516203408961 },
        UniverseId      = 10773971368,
        GameName        = "Barber Empire",
    },
    {
        PlaceIds        = { 142823291 },
        SubplaceRoots   = { 142823291 },
        UniverseId      = 66654135,
        GameName        = "Murder Mystery 2",
    },
    {
        PlaceIds        = { 920587237 },
        SubplaceRoots   = { 920587237 },
        UniverseId      = 383310974,
        GameName        = "Adopt Me!",
    },
    {
        PlaceIds        = { 134649509355224 },
        SubplaceRoots   = { 134649509355224 },
        UniverseId      = 10776692342,
        GameName        = "Snipe For Animals",
    },
    {
        PlaceIds        = { 128197406771552, 135410338240390 },
        SubplaceRoots   = { 128197406771552 },
        UniverseId      = 10712893823,
        GameName        = "RENPO",
        PlaceNames      = {
            [135410338240390] = "RENPO (Run)",
        },
    },
}

local HttpService = game:GetService("HttpService")

local function FetchSubplaceIds(rootPlaceId)
    local okU, uniBody = pcall(function()
        return game:HttpGet(("https://apis.roblox.com/universes/v1/places/%d/universe"):format(rootPlaceId))
    end)
    if not okU then return {} end
    local okD, uniData = pcall(function() return HttpService:JSONDecode(uniBody) end)
    if not okD or type(uniData) ~= "table" or not uniData.universeId then return {} end

    local ids = {}
    local cursor = nil
    repeat
        local url = ("https://develop.roblox.com/v1/universes/%d/places?sortOrder=Asc&limit=100"):format(uniData.universeId)
        if cursor then url = url .. "&cursor=" .. cursor end
        local okP, body = pcall(function() return game:HttpGet(url) end)
        if not okP then break end
        local okJ, decoded = pcall(function() return HttpService:JSONDecode(body) end)
        if not okJ or type(decoded) ~= "table" then break end
        for _, place in ipairs(decoded.data or {}) do
            table.insert(ids, place.id)
        end
        cursor = decoded.nextPageCursor
    until not cursor or cursor == ""
    return ids
end

local SubplaceCache = {}

local function ResolveGame(placeId)
    for _, entry in ipairs(Games) do
        if placeId == game.PlaceId and entry.UniverseId and entry.UniverseId == game.GameId then
            return entry
        end
        for _, id in ipairs(entry.PlaceIds) do
            if id == placeId then return entry end
        end
    end
    for _, entry in ipairs(Games) do
        local roots = entry.SubplaceRoots or { entry.PlaceIds[1] }
        for _, rootId in ipairs(roots) do
            if rootId then
                if not SubplaceCache[rootId] then
                    SubplaceCache[rootId] = FetchSubplaceIds(rootId)
                end
                for _, id in ipairs(SubplaceCache[rootId]) do
                    if id == placeId then return entry end
                end
            end
        end
    end
    return nil
end

local cfg = ResolveGame(game.PlaceId)
if not cfg then
    Notify(Translate("nobulem.wtf doesn't support this game yet."), "error", 10)
    LoaderEnv.nobulem_loader_started = nil
    return
end

local ResolvedName = (cfg.PlaceNames and cfg.PlaceNames[game.PlaceId]) or cfg.GameName

if cfg.Maintenance then
    Notify(Translate("{0} is under maintenance. Try again later.", ResolvedName), "error", 20)
    local previous = LoaderEnv.nobulem_maintenance_gui
    if typeof(previous) == "Instance" then pcall(function() previous:Destroy() end) end
    local shown, gui = pcall(ShowMaintenance, ResolvedName)
    LoaderEnv.nobulem_maintenance_gui = shown and gui or nil
    LoaderEnv.nobulem_loader_started = nil
    return
end

if cfg.LobbyPlaceIds and table.find(cfg.LobbyPlaceIds, game.PlaceId) then
    Notify(Translate("You're in the lobby. Join a game, then execute again."), "info", 10)
    LoaderEnv.nobulem_loader_started = nil
    return
end

if cfg.Discontinued then
    Notify(Translate("{0} is discontinued for now. Try again later.", ResolvedName), "error", 10)
    LoaderEnv.nobulem_loader_started = nil
    return
end

local function launch(entry, name)
    local function stop(message)
        Notify(message, "error", 15)
        return false, message
    end
    local path = "nobulem/games/" .. string.format("%.0f", entry.UniverseId) .. ".lua"
    if type(readfile) ~= "function" or type(loadstring) ~= "function" then
        return stop(name .. " — среда не поддерживает readfile и loadstring. Файл игры: " .. path)
    end
    local ok, source = pcall(readfile, path)
    if not ok or type(source) ~= "string" or not source:find("%S") then
        return stop(name .. " — файл отсутствует, пуст или недоступен: " .. path)
    end
    local run, problem = loadstring(source, "@" .. path)
    if not run then return stop(name .. " — ошибка компиляции: " .. tostring(problem)) end
    local success, result = pcall(run, {
        GameName = name, PlaceId = game.PlaceId, UniverseId = entry.UniverseId,
    })
    if not success then return stop(name .. " — ошибка запуска: " .. tostring(result)) end
    return true, result
end

local ok, success, result = pcall(launch, cfg, ResolvedName)
LoaderEnv.nobulem_loader_started = nil
if not ok then
    warn("[Nobulem] " .. tostring(success))
    return false, success
end
return success, result
