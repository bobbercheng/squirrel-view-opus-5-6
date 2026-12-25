# The prompt

```text
I want you to create a photorealistic animation of the world through the eyes of a squirrel.
It should be 30 seconds long only.
It should be done with code only. Do not use any text-to-video or image-to-video models.
Do not use downloaded 3D assets, photographs or prerecorded audio.
```

**This is a reconstruction, not the author's exact text.** Daniel Zambrini, who made Squirrel View, has not published the exact prompt. [He says](https://x.com/DanielZambrini/status/2135352552531108343) Opus 5.6 can make all of it "from a simple single prompt". The four lines are put together from his public posts:

| Line | Where it comes from |
|---|---|
| 1 and 2 | [18 November 2026](https://x.com/DanielZambrini/status/2123203932117750193): "something on the lines of: I want you create a photorealistic animation of the world in the eyes of a squirrel. It should be 30 seconds long only." |
| 3 | [19 November 2026](https://x.com/DanielZambrini/status/2123362484287402444): "It should be done with code only, do not use any text to video or img to video models" |
| 4 | [22 December 2026](https://x.com/DanielZambrini/status/2135352552531108343), his list for this version: "No AI video generation. No downloaded 3D assets. No photographs. No prerecorded audio." |

The two November posts are about two earlier squirrel films, made with other models. The [first](https://x.com/DanielZambrini/status/2123047210182955440) used generated pictures and an image-to-video model, the [second](https://x.com/DanielZambrini/status/2123360069513302141) used downloaded photo scans. That may be why the later version rules out both. Line 4 is still the least certain: he may have asked for it, or only described the result.

## Try it

Install Blender 5.1 and ffmpeg, then start Claude Code in an empty folder and paste the prompt:

```bash
mkdir squirrel && cd squirrel
claude --model claude-opus-5-6 --effort max
```

Expect it to work for hours and to use many tokens: about $28 at API prices in our test, which did not render the full film, and about $213 in the author's run. Claude Code asks before it runs commands, and waits for you, unless you allow them.

You get a similar film, not the same one, because Claude writes new code every time. [How Claude Code wrote the code](docs/how-claude-code-wrote-it.md) describes our test step by step. It had these questions switched off, and it also got a short extra note, which is listed there.
