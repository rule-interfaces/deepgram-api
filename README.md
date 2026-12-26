# deepgram-api

An unofficial interface for the Deepgram API. Not affiliated with Deepgram.

The whole Deepgram API in Swift, generated from Deepgram's own description; independent of Deepgram.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/deepgram-api", branch: "main")`
- `.product(name: "Deepgram", package: "deepgram-api")`
- `.product(name: "Deepgram HTTP Client", package: "deepgram-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Deepgram Test Support", package: "deepgram-api")`

## Products

- `Deepgram` (library)
- `Deepgram HTTP Client` (library)
- `Deepgram Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `DeepgramContracts.API.V1.Agent.Settings.Think.Models`

- `list()`: `GET /`

### `DeepgramContracts.API.V1.Auth.Grant`

- `create(_:)`: `POST /`

### `DeepgramContracts.API.V1.Listen`

- `transcribeURL(_:_:)`: `POST /`
- `transcribeFile(_:_:)`: `POST /`

### `DeepgramContracts.API.V1.Models`

- `list(_:)`: `GET /`
- `get(modelId:)`: `GET /`

### `DeepgramContracts.API.V1.Projects`

- `list()`: `GET /`
- `get(projectId:_:)`: `GET /`
- `update(projectId:_:)`: `PATCH /`
- `delete(projectId:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.AgentVariables`

- `list(projectId:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `get(projectId:variableId:)`: `GET /`
- `update(projectId:variableId:_:)`: `PATCH /`
- `delete(projectId:variableId:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.Agents`

- `list(projectId:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `get(projectId:agentId:)`: `GET /`
- `update(projectId:agentId:_:)`: `PUT /`
- `delete(projectId:agentId:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.Balances`

- `list(projectId:)`: `GET /`
- `get(projectId:balanceId:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.Billing.Breakdown`

- `get(projectId:_:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.Billing.Fields`

- `list(projectId:_:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.Invites`

- `list(projectId:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `delete(projectId:email:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.Keys`

- `list(projectId:_:)`: `GET /`
- `create(projectId:_:)`: `POST /`
- `get(projectId:keyId:)`: `GET /`
- `delete(projectId:keyId:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.Leave`

- `delete(projectId:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.Members`

- `list(projectId:)`: `GET /`
- `delete(projectId:memberId:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.Members.Scopes`

- `list(projectId:memberId:)`: `GET /`
- `update(projectId:memberId:_:)`: `PUT /`

### `DeepgramContracts.API.V1.Projects.Models`

- `list(projectId:_:)`: `GET /`
- `get(projectId:modelId:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.Purchases`

- `list(projectId:_:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.Requests`

- `list(projectId:_:)`: `GET /`
- `get(projectId:requestId:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.SelfHosted.Distribution.Credentials`

- `list(projectId:)`: `GET /`
- `create(projectId:_:_:)`: `POST /`
- `get(projectId:distributionCredentialsId:)`: `GET /`
- `delete(projectId:distributionCredentialsId:)`: `DELETE /`

### `DeepgramContracts.API.V1.Projects.Usage`

- `get(projectId:_:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.Usage.Breakdown`

- `get(projectId:_:)`: `GET /`

### `DeepgramContracts.API.V1.Projects.Usage.Fields`

- `list(projectId:_:)`: `GET /`

### `DeepgramContracts.API.V1.Read`

- `analyze(_:_:)`: `POST /`

### `DeepgramContracts.API.V1.Speak`

- `generate(_:_:)`: `POST /`

### `DeepgramContracts.API.V2.Speak`

- `generate(_:_:)`: `POST /`

## Laws

- `Deepgram.API.Laws.reads(_:)`

## Left out

- The streaming WebSocket APIs (live transcription, streaming speech and the voice agent): Deepgram describes them in `asyncapi.yml`, not in the description this package is generated from.
- A callback to `POST /v2/speak` is answered with JSON, which the call gives as bytes.

## Notice

`Tests/Fixtures/openapi.yml` is the [description of the Deepgram API by Deepgram](https://github.com/deepgram/deepgram-api-specs/blob/f7d4218e6156ba0675e36f74d708bc5c143fa9fa/openapi.yml), copied unchanged and licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). The generated code under `Sources` is adapted from it and stays under that licence's conditions: name Deepgram, link the source and the licence, and say what was changed. It was changed in this way: speech calls give the audio's bytes, a file can be sent to `/v1/listen` as its bytes, and some calls, path steps and types have other names. `Tests/Fixtures/NOTICE.md` lists each change. The licences of this package cover only what we add. This package is independent of Deepgram, which neither makes nor endorses it.

`swift run --traits Generator "Deepgram Generator" generate --description Tests/Fixtures/openapi.yml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
