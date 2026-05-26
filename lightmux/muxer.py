import os
import subprocess
import pathlib

def _get_ffmpeg_path() -> str:
    """Locate the bundled ffmpeg binary."""
    # Get the directory of the current file (muxer.py)
    base_dir = pathlib.Path(__file__).parent.resolve()
    
    # Path to the bundled binary
    binary_path = base_dir / "bin" / "ffmpeg"
    
    # In Windows, the binary might be named ffmpeg.exe
    if os.name == 'nt' and not binary_path.exists():
        binary_path = base_dir / "bin" / "ffmpeg.exe"

    if not binary_path.exists():
        raise FileNotFoundError(f"Bundled FFmpeg binary not found at {binary_path}")
        
    # Ensure it has execute permissions (sometimes lost during packaging)
    if os.name != 'nt':
        os.chmod(binary_path, 0o755)

    return str(binary_path)

def mux_video_audio(video_in: str, audio_in: str, output: str) -> None:
    """
    Muxes a video file and an audio file together without re-encoding.
    """
    ffmpeg_bin = _get_ffmpeg_path()

    # Construct the command for stream copying (muxing)
    command = [
        ffmpeg_bin,
        "-y",               # Overwrite output file if it exists
        "-i", video_in,     # Input 1: Video
        "-i", audio_in,     # Input 2: Audio
        "-c", "copy",       # Stream copy (no re-encoding)
        "-map", "0:v:0",    # Map video stream from first input
        "-map", "1:a:0",    # Map audio stream from second input
        output
    ]

    try:
        # Run the command and capture output for error handling
        result = subprocess.run(
            command,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            text=True,
            check=True
        )
    except subprocess.CalledProcessError as e:
        raise RuntimeError(f"Muxing failed with error:\n{e.stderr}")

# Expose main functionality
__all__ = ["mux_video_audio"]