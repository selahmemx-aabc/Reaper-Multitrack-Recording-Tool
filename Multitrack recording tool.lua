-- Creates N mono tracks and M stereo pair tracks in a single pass,
-- assigning sequential inputs starting from the chosen input and arming them.

local ok, user_input = reaper.GetUserInputs(
  "Create Mono & Stereo Tracks",
  4,
  "Mono channels (0 for none):,Stereo pairs (0 for none):,Base name (e.g. CH ):,Start input (e.g. 1, 9, 17):",
  "8,2,CH ,1"
)
if not ok then return end

local mono_str, stereo_str, base_name, start_in_str = user_input:match("([^,]*),([^,]*),([^,]*),([^,]*)")
local mono_count = tonumber(mono_str)
local stereo_count = tonumber(stereo_str)
local start_input = tonumber(start_in_str)

if not mono_count or mono_count < 0 or math.floor(mono_count) ~= mono_count then
  reaper.ShowMessageBox("Enter a valid integer for mono channels (0 or more).", "Error", 0)
  return
end

if not stereo_count or stereo_count < 0 or math.floor(stereo_count) ~= stereo_count then
  reaper.ShowMessageBox("Enter a valid integer for stereo pairs (0 or more).", "Error", 0)
  return
end

local total_tracks = mono_count + stereo_count
if total_tracks < 1 then
  reaper.ShowMessageBox("Create at least 1 mono track or 1 stereo pair.", "Error", 0)
  return
end

if not start_input or start_input < 1 or math.floor(start_input) ~= start_input then
  reaper.ShowMessageBox("Enter a valid integer for start input (1 or more).", "Error", 0)
  return
end

local last_track_idx = reaper.CountTracks(0)
local width = (total_tracks >= 100) and 3 or 2
local fmt = "%s%0" .. width .. "d"
local next_input_idx = start_input - 1 -- Input 1 -> index 0
local track_num = 1

reaper.Undo_BeginBlock()
reaper.PreventUIRefresh(1)

-- 1. Create mono tracks
for i = 0, mono_count - 1 do
  local track_idx = last_track_idx + (track_num - 1)
  reaper.InsertTrackAtIndex(track_idx, true)
  local track = reaper.GetTrack(0, track_idx)

  if track then
    local track_name = string.format(fmt, base_name, track_num)
    reaper.GetSetMediaTrackInfo_String(track, "P_NAME", track_name, true)

    -- Sequential mono input
    reaper.SetMediaTrackInfo_Value(track, "I_RECINPUT", next_input_idx)
    reaper.SetMediaTrackInfo_Value(track, "I_RECARM", 1)

    next_input_idx = next_input_idx + 1
    track_num = track_num + 1
  end
end

-- 2. Create stereo pair tracks next
for i = 0, stereo_count - 1 do
  local track_idx = last_track_idx + (track_num - 1)
  reaper.InsertTrackAtIndex(track_idx, true)
  local track = reaper.GetTrack(0, track_idx)

  if track then
    local track_name = string.format(fmt, base_name, track_num) .. " ST"
    reaper.GetSetMediaTrackInfo_String(track, "P_NAME", track_name, true)

    -- Stereo pair: 1024 + first channel index of the pair
    reaper.SetMediaTrackInfo_Value(track, "I_RECINPUT", 1024 + next_input_idx)
    reaper.SetMediaTrackInfo_Value(track, "I_RECARM", 1)

    next_input_idx = next_input_idx + 2
    track_num = track_num + 1
  end
end

reaper.PreventUIRefresh(-1)
reaper.Undo_EndBlock(
  string.format("Create %d mono and %d stereo from Input %d", mono_count, stereo_count, start_input),
  -1
)
reaper.TrackList_AdjustWindows(false)
reaper.UpdateArrange()
