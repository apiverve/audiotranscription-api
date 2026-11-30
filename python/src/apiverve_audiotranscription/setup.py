from setuptools import setup, find_packages

import os
lib_folder = os.path.dirname(os.path.realpath(__file__))
requirements_file = os.path.join(lib_folder, 'requirements.txt')
install_requires = ["requests >= 2.25.1", "setuptools >= 56.0.0"]
if os.path.exists(requirements_file):
    with open(requirements_file, 'r') as f:
        install_requires = f.read().splitlines()

setup(
    name='apiverve_audiotranscription',
    version='1.2.7',
    packages=find_packages(),
    include_package_data=True,
    install_requires=install_requires,
    description='Audio Transcription converts speech in an audio or video file into text. Upload the file or send a public URL and get the full transcript, timed segments with start and end seconds, and the spoken language, detected automatically from 99 languages or set by you. Paid plans add word-level timestamps and confidence scores. Long recordings are transcribed in windows you continue with offset.',
    author='APIVerve',
    author_email='hello@apiverve.com',
    url='https://apiverve.com/marketplace/audiotranscription?utm_source=pypi&utm_medium=referral&utm_content=homepage',
    classifiers=[
        'Programming Language :: Python :: 3',
        'Operating System :: OS Independent',
    ],
    python_requires='>=3.6',
)