/-!
# Normy typowane (pilot: KC art. 535–602)

Norma to jedno zdanie normatywne z typowaniem: podmiot, modalność, czynność i warunki. Podmioty,
czynności i fakty zapisujemy jako numery ze słownika (`data/norms/slownik.json`), żeby jądro Lean
porównywało liczby. `warunki` to fakty, które muszą zachodzić, `bez` to fakty, które nie mogą
zachodzić (`brak_X` w słowniku), `wyjatkiOd` to numery norm, od których ta norma jest wyjątkiem.

`konflikt` jest definicją świadka: dla pary norm i konkretnego świata (listy prawdziwych faktów)
sprawdza, że obie normy są spełnione naraz, a ich modalności przeczą sobie. To nie jest dowód,
że prawo jest sprzeczne, tylko definicja świadka. Kandydatów liczy silnik w Pythonie
(`tools/kandydaci.py`); moduły `Norms*.lean` to typy danych bez twierdzeń per przypadek.
-/

namespace PlLaw

/-- Modalność normy. -/
inductive Modalnosc where
  | obowiazek | zakaz | uprawnienie | definicja | kompetencja
  deriving Repr, DecidableEq

/-- Norma typowana. Pola `podmiot`, `czynnosc`, `warunki`, `bez` to numery ze słownika. -/
structure Norma where
  id : Nat
  podmiot : Nat
  modalnosc : Modalnosc
  czynnosc : Nat
  warunki : List Nat
  bez : List Nat
  wyjatkiOd : List Nat
  /-- Numery norm ogólnych, wobec których ta norma jest lex specialis (węższa wyłącza ogólną
  w swoim zakresie). Inaczej niż `wyjatkiOd` nie wynika z sygnału w tekście przepisu. -/
  szczegolnaWobec : List Nat := []
  deriving Repr

/-- Modalności, które przeczą sobie przy tej samej czynności i tym samym podmiocie. -/
def przeciwne : Modalnosc → Modalnosc → Bool
  | .obowiazek, .zakaz => true
  | .zakaz, .obowiazek => true
  | .uprawnienie, .zakaz => true
  | .zakaz, .uprawnienie => true
  | _, _ => false

/-- Warunki normy zachodzą w świecie (lista prawdziwych faktów). -/
def spelnione (swiat : List Nat) (n : Norma) : Bool :=
  n.warunki.all (fun w => swiat.contains w) && n.bez.all (fun w => !swiat.contains w)

/-- Para norm jest w konflikcie w świecie: ten sam podmiot i czynność, modalności przeciwne,
obie normy spełnione. Wyjątki nie są tu uwzględniane (zob. `konfliktPelny`). -/
def konflikt (a b : Norma) (swiat : List Nat) : Bool :=
  a.podmiot == b.podmiot && a.czynnosc == b.czynnosc && przeciwne a.modalnosc b.modalnosc
    && spelnione swiat a && spelnione swiat b

/-- Norma obowiązuje w świecie wobec zbioru norm: jest spełniona, żaden jej wyjątek nie zachodzi
i żadna norma szczególna wobec niej nie jest spełniona (lex specialis). -/
def stosuje (wszystkie : List Norma) (swiat : List Nat) (n : Norma) : Bool :=
  spelnione swiat n
    && wszystkie.all (fun e => (!e.wyjatkiOd.contains n.id && !e.szczegolnaWobec.contains n.id) || !spelnione swiat e)

/-- Konflikt z uwzględnieniem wyjątków i lex specialis (tak liczy `tools/kandydaci.py`). -/
def konfliktPelny (wszystkie : List Norma) (a b : Norma) (swiat : List Nat) : Bool :=
  a.podmiot == b.podmiot && a.czynnosc == b.czynnosc && przeciwne a.modalnosc b.modalnosc
    && stosuje wszystkie swiat a && stosuje wszystkie swiat b

end PlLaw
