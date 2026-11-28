-- dot bars
local ON, OFF, ACC, HOT = '245,245,245,255', '48,48,48,255', '215,25,33,255', '215,25,33,255'
function Initialize() end
function Update() return 0 end
function Bar(name, i)
  local v = SKIN:GetMeasure(name):GetValue()
  local filled = math.floor(v / 5 + 0.5)
  if i <= filled then
    if v >= 85 then return HOT end
    return ON
  end
  return OFF
end
