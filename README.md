# IDM Chunk Merger

A simple Windows batch script for merging large numbers of Internet Download Manager (IDM) download chunks into a single video file.

## Why?

IDM can split a video download into hundreds or thousands of separate chunks. When those chunks have no file extension, Windows' `copy /b` can be used to combine them back into the original file.

However, putting thousands of filenames into a single `copy /b` command can exceed Windows' command-line length limit.

This script solves that by:

1. Merging the chunks in smaller batches.
2. Combining the intermediate files.
3. Removing the temporary files.
4. Producing the final video file.

## Expected filenames

The script expects chunks in this format:

```text
vidsrc_buzz (or IDM generate chunk file)
vidsrc_buzz1
vidsrc_buzz2
vidsrc_buzz3
...
vidsrc_buzz1777
```

The first chunk is unnumbered, followed by numbered chunks starting at `1`.

## Usage

1. Download the IDM chunks completely.
2. Navigate to the IDM temporary download directory:

```text
C:\Users\User\AppData\Roaming\IDM\DwnlData
```

3. Tunnel into the relevant temporary folder containing the chunks.
4. Place `merge.bat` in the same folder as the chunks.
5. Make sure the chunks follow the expected naming pattern.
6. Double-click `merge.bat`.
7. Wait for the merge to finish.

The resulting file will be:

```text
vidsrc_buzz.mp4
```

## How it works

Instead of attempting to merge all 1,778 chunks in one command, the script creates five intermediate files:

```text
part1
part2
part3
part4
part5
```

They are then combined:

```text
part1 + part2 + part3 + part4 + part5
```

into the final:

```text
vidsrc_buzz.mp4
```

The temporary files are automatically deleted after the final merge.

## Important

The script uses Windows' built-in:

```text
copy /b
```

It does not re-encode or compress the video. The chunks are joined as binary data, so the resulting file should retain the original video data.

The output extension is set to `.mp4` because the intended input in this example is an MP4 video. If the original file is another format, change the output filename accordingly.

## Customizing the chunk count

The included script handles:

```text
vidsrc_buzz
vidsrc_buzz1 ... vidsrc_buzz1777
```

If your download has a different number of chunks, adjust the ranges in `merge.bat`.

For example:

```bat
for /l %%i in (1,1,400) do ...
```

means chunks `1` through `400`.

## Requirements

* Windows

* Internet Download Manager (IDM), if using it to create the chunks

* No additional software required

## Disclaimer

Use this tool only with files you are authorized to download, access, and reconstruct. The script itself only performs local binary file concatenation.