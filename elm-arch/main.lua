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
---@class (exact) Player
---@field x number
---@field y number
-- -@field flipx boolean
---@alias Model table

-- MSG
---@alias MovePlayer ["MOVE_PLAYER", Player]
---@alias ResetGame ["RESET_GAME"]
---@alias Msg MovePlayer | ResetGame

-- UPDATE()
---@param model Model
---@param message Msg
---@return Model
function update(model, message)
	return model
end

---@alias Html table
---@param model Model
---@return Html
function view(model)
	return {
		p8.print("hello world")
	}
end
