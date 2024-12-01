---@diagnostic disable: lowercase-global

--[[ pico 8 api ]]
function _draw()
	cls()
	print("testing")
end

function _init() end

function _update60() end

--[[ pub sub ]]
function pubsub()
	local all = {}
	return {
		on = function(t, h)
			if nil == all[t] then
				all[t] = {}
			end
			add(all[t], h)
		end,
		off = function(t, h)
			del(all[t], h)
		end,
		emit = function(t, e)
			foreach(all[t], function(h) h(e) end)
		end
	}
end

--[[ elm ]]

-- MODEL
---@alias Model integer

-- MSG
---@alias MovePlayer ["MOVE_PLAYER", integer, integer]
---@alias ResetGame ["RESET_GAME"]
---@alias Msg MovePlayer | ResetGame

-- UPDATE()
---@param state Model
---@param message Msg
---@return Model
function update(state, message)
	return state
end

function view() end
