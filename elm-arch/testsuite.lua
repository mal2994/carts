---@diagnostic disable: lowercase-global

-- for unit testing possibly you could alias spr and others to pack in the test runner (or here)
-- such that you just pset() == pset() instead of pset() == pget()

test("my test suite", function(desc, it)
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
end)
