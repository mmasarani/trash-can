## Trash Can Mod ##
Trash Can is a simple Factorio 2.0+ mod that adds a container which auto deletes items placed inside it.  
This mod is mainly oriented towards reducing wood, stone, and coal buildup in logistic containers during middle and late stages of the game, eliminating the need to manually place unwanted items in a chest and destorying it.
### Features ###
The trash can entity inherits the infinity container prototype, and allows the player to select between the storage, buffer, and requester logistic mode. By default, the trash can is in storage mode.  
It can be crafted once logistic technology is unlocked, requiring a normal storage, buffer, and requester logistic chest to craft.  
Logistic filters can be set for all three container options and behave identically to their base game counterparts.
### Functions/Intended Use ###
Items set in a trash can's logistic filters will be deleted.  
Items not set in the logistic filters will not be deleted.  
This way, logistic robots will bring unwanted items requested by a trash can of type requester, for example.  
Contents of a trash can are checked against logistic filters every 3600 ticks, (1 minute) and are deleted if matching.  
Deconstructing a trash can will delete any items inside it regardless of filter options.

### Additional Notes ###
This mod is not necessarily complete; updates can occur at any time.  
I am aware of other voiding/recycling mods that are available for vanilla Factorio. This mod is just a personal project that serves as an introduction to Lua and modding in Factorio. No other mods were used as inspiration during the development of Trash Can. Anyone is free to use or modify.