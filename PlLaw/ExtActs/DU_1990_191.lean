import PlLaw.Ext

/-! DU/1990/191: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_191
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/142" => .obowiazujacy
  | "DU/1978/130" => .obowiazujacy
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/178" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1975/139"⟩, ⟨4, "DU/1977/44"⟩, ⟨4, "DU/1978/61"⟩, ⟨4, "DU/1978/130"⟩, ⟨4, "DU/1980/8"⟩, ⟨4, "DU/1982/289"⟩, ⟨4, "DU/1983/185"⟩, ⟨5, "DU/1965/92"⟩, ⟨5, "DU/1974/142"⟩, ⟨5, "DU/1983/185"⟩, ⟨6, "DU/1988/183"⟩, ⟨6, "DU/1989/178"⟩, ⟨14, "DU/1990/96"⟩, ⟨57, "DU/1989/154"⟩, ⟨88, "DU/1990/19"⟩, ⟨88, "DU/1990/59"⟩, ⟨142, "DU/1990/123"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_191
