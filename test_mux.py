from lightmux import mux_video_audio

try:
    print("Starting muxing test...")
    mux_video_audio(
        video_in="input_video.mp4", 
        audio_in="input_audio.m4a", 
        output="output_muxed.mp4"
    )
    print("Success! The bundled binary worked.")
except Exception as e:
    print(f"An error occurred: {e}")