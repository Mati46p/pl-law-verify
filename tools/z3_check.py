"""Zgodnosc wsteczna: silnik kandydatow przeniesiono do tools/kandydaci.py (bez Z3); run.sh/run.ps1 wolaja ten plik."""
from kandydaci import *  # noqa: F401,F403
from kandydaci import main

if __name__ == "__main__":
    main()
