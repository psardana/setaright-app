llama.cpp's llama-server for the local AI, packed into the app (backlog A1).
This folder is filled before a release build by tools/llama/stage.sh with
the server, its libraries and llama.cpp's MIT licence for one platform;
those files are not kept in the repository. Without them (a development
build) the app looks for llama-server elsewhere, as before.
