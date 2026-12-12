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

/-! ## Refleksja: jedna sprawdzarka dla wszystkich aktów

`extCheck` sprawdza obie listy aktu (odesłania bez usterki i usterki) jednym przebiegiem. Ogólne
lematy `extCheck_sound` i `extCheck_complete` (raz, dla każdego aktu) przenoszą wynik `= true` na
zdania `extRefsOk` i `extBroken`. Wygenerowany plik aktu ma więc jedno twierdzenie (`ext_valid`,
jedno `decide +kernel`), a pozostałe z niego wynikają. -/

/-- Odesłania z `okRefs` są w porządku, a każde z `faults` jest usterką. -/
def extCheck (st : String → Status) (okRefs faults : List ExtRef) : Bool :=
  okRefs.all (fun r => r.ok st) && faults.all (fun r => !r.ok st)

theorem extCheck_sound (st : String → Status) (okRefs faults : List ExtRef)
    (h : extCheck st okRefs faults = true) :
    extRefsOk st okRefs ∧ ∀ r ∈ faults, extBroken st r := by
  simp only [extCheck, Bool.and_eq_true, List.all_eq_true, Bool.not_eq_true'] at h
  exact ⟨h.1, h.2⟩

theorem extCheck_complete (st : String → Status) (okRefs faults : List ExtRef)
    (h : extRefsOk st okRefs ∧ ∀ r ∈ faults, extBroken st r) :
    extCheck st okRefs faults = true := by
  simp only [extCheck, Bool.and_eq_true, List.all_eq_true, Bool.not_eq_true']
  exact ⟨h.1, h.2⟩

end PlLaw
