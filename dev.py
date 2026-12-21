from livereload import Server, shell  # pyright: ignore[reportMissingImports]
from livereload.watcher import Watcher  # pyright: ignore[reportMissingImports]

watcher = Watcher()
watcher.ignore_dirs("_site", "_deps")

server = Server(watcher=watcher)

server.watch(".", shell("make"))

server.serve(
    root="_site",
    host="127.0.0.1",
    port=8000,
    # open_url_delay=0.5,
)