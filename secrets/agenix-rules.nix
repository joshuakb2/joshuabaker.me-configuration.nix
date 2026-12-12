let
  joshuabaker-me = builtins.readFile public_keys/joshuabaker-me.pub;
  Joshua-PC = builtins.readFile public_keys/Joshua-PC.pub;
  keys = [
    joshuabaker-me
    Joshua-PC
  ];
  mapAndFilterAttrs =
    f: obj:
    let
      names = builtins.attrNames obj;
      newPairs = map (name: {
        inherit name;
        value = f name obj.${name};
      }) names;
      filteredPairs = builtins.filter ({ value, ... }: value != null) newPairs;
    in
    builtins.listToAttrs filteredPairs;
  files = builtins.readDir ./.;
  toValue =
    name: value:
    if value != "regular" || builtins.match ".*\\.age" name == null then
      null
    else
      { publicKeys = keys; };
in
mapAndFilterAttrs toValue files
