`words.c` counts words in two threads, but the counts come out wrong or it
crashes: `strtok` keeps hidden state that both threads share. Switch to its
thread-safe version.
