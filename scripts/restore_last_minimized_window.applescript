on run argv
  if (count of argv) is 0 then return
  set appName to item 1 of argv

  tell application "System Events"
    if not (exists process appName) then return
    set frontmost of process appName to true

    tell process appName
      repeat with w in windows
        try
          if (value of attribute "AXMinimized" of w) is true then
            set value of attribute "AXMinimized" of w to false
            perform action "AXRaise" of w
            return
          end if
        end try
      end repeat
    end tell
  end tell
end run
