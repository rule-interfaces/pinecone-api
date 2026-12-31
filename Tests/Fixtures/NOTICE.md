# Notice

The eleven `*.oas.yaml` files in this folder are Pinecone's description of its API, copied from
https://github.com/pinecone-io/pinecone-api, where each stands on `main` in the folder of its version, such as
`2026-10/admin.oas.yaml`. The weekly update (`.github/workflows/update.yml`) copies them again from the
newest dated folder, by the addresses in `source.json`, which also names the version taken. They are unchanged.

Each file states that it is licensed under the Apache License, Version 2.0. That repository holds no licence file, so
the standard text of the licence stands in `LICENSE`.

## Which version

The newest folder named by a year and a month, which the package also writes in the header
`X-Pinecone-Api-Version`. A folder with a suffix, such as `2026-01.alpha`, is a preview and is not taken.

## Corrections

The generator reads the descriptions with the corrections of the profiles. No description is changed.

| Correction | Source |
|---|---|
| `/assistants` stands below `https://api.pinecone.io/assistant` | `assistant_control.oas.yaml`, `servers` |
| `/oauth/token` stands at `https://login.pinecone.io` | `oauth.oas.yaml`, `servers` |
| `POST /chat/{assistant_name}` streams end with the part of type `message_end` | the description of `MessageEndModel` |
| `POST /chat/{assistant_name}/chat/completions` streams end with `[DONE]` | `pinecone/client/assistants.py` of pinecone-io/pinecone-python-client at `4da645a` |
| the streams of a query turn end with the whole query (`"object": "query"`) | the description of `QueryStream` |
