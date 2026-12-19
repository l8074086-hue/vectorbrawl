default:
    odin run .
run:
    odin build . --out:bin/vectorbrawl
    bin/vectorbrawl
build:
    odin build . --out:bin/vectorbrawl
clean:
    rm bin/*
