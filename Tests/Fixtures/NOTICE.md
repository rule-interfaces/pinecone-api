# Notice

The eleven `*_2026-10.oas.yaml` files in this folder are Pinecone's description of its API, copied from
https://github.com/pinecone-io/pinecone-api at commit `ba55db9f1929` (committed 23 December 2026), where they stand
in the folder `2026-10` under the same names. They were copied on 26 December 2026. They are unchanged.

Each file states that it is licensed under the Apache License, Version 2.0. That repository holds no licence file, so
the standard text of the licence stands in `LICENSE`.

## Which version

2026-10 is the newest stable version of the API: Pinecone's release notes name it as the version to use, its Python
and TypeScript clients send it, and the descriptions themselves name only 2027-04 (a later version) and an
`.alpha` version beyond it. 2026-07 is the version before. The folder `2026-01.alpha` is a preview.

## Corrections

The generator reads the descriptions with the corrections of the profiles. No description is changed.

| Correction | Source |
|---|---|
| `/assistants` stands below `https://api.pinecone.io/assistant` | `assistant_control_2026-10.oas.yaml`, `servers` |
| `/oauth/token` stands at `https://login.pinecone.io` | `oauth_2026-10.oas.yaml`, `servers` |
| `POST /chat/{assistant_name}` streams end with the part of type `message_end` | the description of `MessageEndModel` |
| `POST /chat/{assistant_name}/chat/completions` streams end with `[DONE]` | `pinecone/client/assistants.py` of pinecone-io/pinecone-python-client at `4da645a` |
| the streams of a query turn end with the whole query (`"object": "query"`) | the description of `QueryStream` |
