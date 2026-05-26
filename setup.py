from setuptools import setup, find_packages

setup(
    name="lightmux",
    version="0.1.0",
    description="A lightweight video muxer with a bundled minimal ffmpeg",
    author="Alex Scott",
    packages=find_packages(),
    include_package_data=True,
    package_data={
        # Include the binary in the lightmux package
        "lightmux": ["bin/ffmpeg*"], 
    },
    classifiers=[
        "Programming Language :: Python :: 3",
        "License :: OSI Approved :: MIT License",
        "Operating System :: OS Independent",
    ],
    python_requires=">=3.7",
)