> Directly shows the identity without having the item
```lua
src: playerId | source -- player source id
identity: 'idcard' -- any one from `Config.Identities`
data: { -- (optional)
    citizenid = data.citizenid,
    firstname = data.firstname,
    lastname = data.lastname,
    dob = data.dob,
    sex = data.gender,
    height = data.height,
    photo = data.photo
    -- And more
}
exports['cad-identity']:showIdentity(src, identity, data)
```

> Creates a identity with provided data or takes default player data
```lua
src: playerId | source -- player source id
identity: 'customidcard' -- any one from `Config.Identities`
data: {
    citizenid = data.citizenid,
    firstname = data.firstname,
    lastname = data.lastname,
    dob = data.dob,
    sex = data.gender,
    height = data.height,
    photo = data.photo
    background
    -- And more
}
exports['cad-identity']:requestIdentity(src, identity, data)
```

```lua
src: playerId | source -- player source id
license: 'driver' -- any one which you mentioned in `license` in `Config.Identities`
exports['cad-identity']:addLicense(src, license)
```

```lua
src: playerId | source -- player source id
license: 'driver' -- any one which you mentioned in `license` in `Config.Identities`
exports['cad-identity']:removeLicense(src, license)
```
