---@diagnostic disable: lowercase-global

--[[ helpers ]]
---@generic T: any
---@param orig T
---@return T
function deepcopy(orig)
	local copy
	if type(orig) == 'table' then
		copy = {}
		for orig_key, orig_value in next, orig, nil do
			copy[deepcopy(orig_key)] = deepcopy(orig_value)
		end
	else
		copy = orig
	end
	return copy
end

--[[ pico 8 api ]]
function _draw()
	cls()
	view(model)
end

function _init()
	---@type Model
	model = deepcopy(initialModel)
end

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

new = {}
unpack = {}

-- MODEL
---@class (exact) Player
---@field x number
---@field y number
---@field color Color

---@param self Player|{}
---@return Player
function new.player(self, x, y, c)
	local t = deepcopy(self)
	t.x = x; t.y = y; t.color = c;
	---@type Player
	return t
end

function unpack.player(p)
	return { p.x, p.y, p.c }
end

---@alias Model {players: Player[]}
---@type Model
initialModel = {
	players = {
		new.player({}, 60, 60, 8)
	}
}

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

-- VIEW()
---@alias Html table
---@param model Model
---@return Html
function view(model)
	return {
		-- p8.print("hello world")
		-- p8.circ(p8.unpack(initialModel.players[1])) -- how come model doesn't work
		p8.circ(unpack.player(initialModel.players[1]))
	}
end
