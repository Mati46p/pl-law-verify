/-!
# Odesłania zewnętrzne

Odesłanie z jednostki aktu do innego aktu (adres ELI, np. "DU/1964/93"). Status celu bierzemy
z tabeli metadanych (`tools/ext_refs.py`). Gdy rocznik celu nie jest pobrany, status to `nieznany`
i odesłanie nie jest uznane za usterkę: brak danych to nie dowód, że aktu nie ma.
-/

namespace PlLaw

/-- Status aktu docelowego. `nieznany` = brak w danych (rocznik niepobrany). -/
inductive Status where
  | obowiazujacy | uchylony | nieIstnieje | nieznany
  deriving Repr, DecidableEq

/-- Odesłanie zewnętrzne: jednostka `src` (numer jednostki w kolejności tekstu aktu) wskazuje akt `dst` (ELI). -/
structure ExtRef where
  src : Nat
  dst : String
  deriving Repr

/-- Odesłanie jest w porządku, gdy cel obowiązuje albo jego stan jest nieznany. -/
def ExtRef.ok (st : String → Status) (r : ExtRef) : Bool :=
  match st r.dst with
  | .obowiazujacy => true
  | .nieznany => true
  | .uchylony => false
  | .nieIstnieje => false

/-- Wszystkie odesłania z listy są w porządku. -/
abbrev extRefsOk (st : String → Status) (rs : List ExtRef) : Prop :=
  ∀ r ∈ rs, r.ok st = true

instance (st : String → Status) (rs : List ExtRef) : Decidable (extRefsOk st rs) :=
  inferInstanceAs (Decidable (∀ r ∈ rs, r.ok st = true))

/-- Usterka: odesłanie do aktu uchylonego albo nieistniejącego. -/
abbrev extBroken (st : String → Status) (r : ExtRef) : Prop :=
  r.ok st = false

end PlLaw
