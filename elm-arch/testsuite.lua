---@diagnostic disable: lowercase-global

-- for unit testing possibly you could alias spr and others to pack in the test runner (or here)
-- such that you just pset() == pset() instead of pset() == pget()

test("my test suite", function(desc, it)
  desc('p8', function()
    it('should print', function()
      local hello = p8.print("hello")
      return type(hello) == "table"
      , eq(hello[1], "print")
      , eq(hello, p8.print("hello"))
      , not eq(hello, p8.print("goodbye"))
    end)
  end)
  desc('pubsub', function()
    mypubsub = pubsub()
    mypubsub.on('myevent', function()
      pset(0, 0, 8)
    end)
    mypubsub.emit('myevent')
    it('should invoke on emit', function()
      return pget(0, 0) == 8
    end)
  end)
  desc('elm', function()
    it('should test views', function()
      -- return eq(view(initialModel), { p8.print("hello world") })
      return view(initialModel) ~= nil
      , eq(view(initialModel), { p8.circ(60, 60, 4, 8) })
    end)
  end)
  desc('others', function()
    it('unpack is table', function()
      return type(unpack) == "table"
    end)
  end)
end)

-- inspect.value = 1
inspect.print()
