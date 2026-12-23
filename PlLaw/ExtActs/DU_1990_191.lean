import PlLaw.Ext

/-! DU/1990/191: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_191
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1958/16" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1965/92" => .uchylony
  | "DU/1983/185" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1990/123" => .uchylony
  | "DU/1990/19" => .uchylony
  | "DU/1990/96" => .uchylony
  | "DU/1997/679" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨39, "DU/1964/93"⟩, ⟨60, "DU/1989/154"⟩, ⟨66, "DU/1964/93"⟩, ⟨84, "DU/1960/168"⟩, ⟨100, "DU/1960/168"⟩, ⟨108, "DU/1997/679"⟩, ⟨122, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1958/16"⟩, ⟨4, "DU/1965/92"⟩, ⟨5, "DU/1983/185"⟩, ⟨13, "DU/1990/96"⟩, ⟨124, "DU/1990/19"⟩, ⟨190, "DU/1990/123"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_191
