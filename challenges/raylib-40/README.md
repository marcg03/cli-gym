# Answer: Replay recorded input

```c
AutomationEventList moves = LoadAutomationEventList("moves.rae");
int frame = 0;
...
for (unsigned int i = 0; i < moves.count; i++)
    if (moves.events[i].frame == frame) PlayAutomationEvent(moves.events[i]);
frame++;
...
UnloadAutomationEventList(moves);
```

- Replay is up to you: keep a frame counter and play each event on its frame.
- Recording: `list = LoadAutomationEventList(0)`, `SetAutomationEventList(&list)`,
  `SetAutomationEventBaseFrame(0)`, `StartAutomationEventRecording()` ...
  `StopAutomationEventRecording()`, `ExportAutomationEventList(list, "x.rae")`.
- The file is text: `e <frame> <type> <params>`.

**Remember:** load, then each frame `PlayAutomationEvent` the events whose `.frame` is now.
