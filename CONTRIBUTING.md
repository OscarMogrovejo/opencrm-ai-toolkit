# Contributing

Open an issue describing the user outcome and acceptance criteria. Work on a branch and include a regression test for changed behavior. Keep datasets synthetic. Run the following from the project root:

```sh
pip install -r requirements.txt httpx==0.28.1
python -m unittest discover -s tests -v
```

Include test output and update both getting-started guides when the setup changes. Submit original contributions under MIT.
