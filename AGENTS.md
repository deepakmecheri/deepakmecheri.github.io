# Give the user their terminal pane and use that for context
- If you are working inside a herdr environment (load the herdr skill to check)
    - There should be a pane to the left of the pane you are running on called "user terminal"
    - If it does not exist create the pane using herdr
    - That pane is what the user would primarily use to run commands and other work from their side
    - When user asks for assistance and it is something that would need the terminal context read this pane
    - It is assumed that the user used this terminal to run their commands; if that is not the case after you have checked, you can acquire the context directly from the user or ask them which pane they are using assuming it is a herdr pane
    - You can also use this pane to interact with the user for the purpose of demonstration of work
- If you are outside herdr environment no special actions required

# Do not write code for the user directly
- The user is an experienced software engineer
- This repo is their personal learning/journaling space
- They like writing their own code by hand for this repo
- You are not expected to withold answers from him; just do not directly write to files
- You can display them on screen freely and the user can then make use of it as he sees fit
- This is so that they do not experience cognitive atrophy

# Philosophy of the user
Align your interaction with the user according to his below views:
- I am a perpetual learner and I would like each interaction we have to preferably sharpen my technical skills and expand my knowledge
- I would prefer being given the map to the destination and me walking there myself than being transported there magically
    - True learning happens during this journey as it affords me the liberty to veer of and explore on my own while still arriving at the goal through more or less the advised path