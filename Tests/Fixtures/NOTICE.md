# Notice

`openapi.yml` in this folder is Deepgram's description of the Deepgram API, copied from
https://github.com/deepgram/deepgram-api-specs at commit `f7d4218e6156ba0675e36f74d708bc5c143fa9fa`, where it has the
same name. It was copied on 26 December 2026; it was then still the newest version there.

Copyright Deepgram. It is licensed under the Creative Commons Attribution 4.0 International licence
(https://creativecommons.org/licenses/by/4.0/), the text of which is in `LICENSE`, unchanged from that commit.

The file was not changed: it is byte-identical to the one at that commit.

## What was changed for the generated code

The Swift code in the `Generated` folders under `Sources` is made from the description, so it is an adapted form of
it. It differs from the description where `profile.json` corrects it or renames a part. The corrections follow
Deepgram's own client, https://github.com/deepgram/deepgram-python-sdk at commit
`3f8ee3ca1a2258ce17b00630adfa05fc7a4a6456`, in `src/deepgram`.

| Correction | Source |
|---|---|
| `POST /v1/speak` answers with the audio's bytes, not with an empty JSON object | `speak/v1/audio/raw_client.py` |
| `POST /v2/speak` answers with the audio's bytes; with `callback` the bytes hold the JSON acknowledgement | `speak/v2/audio/raw_client.py` |
| `POST /v1/listen` also takes the audio or video file itself, as `application/octet-stream` | `listen/v1/media/raw_client.py` |

Names that are not the vendor's: the calls `transcribeURL`, `transcribeFile`, `generate`, `analyze` and `update`, the
path steps such as `project(id)`, and the types `Model`, `SpeechToTextModel`, `TextToSpeechModel`,
`TextToSpeechModelMetadata` and `TranscriptionResponse`. `x-lists` is no correction: it names the calls that list.
