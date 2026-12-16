import PlLaw.Ext

/-! DU/1990/321: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1990_321
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1944/82" => .uchylony
  | "DU/1948/456" => .obowiazujacy
  | "DU/1949/332" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1964/94" => .obowiazujacy
  | "DU/1968/6" => .uchylony
  | "DU/1969/95" => .uchylony
  | "DU/1973/283" => .uchylony
  | "DU/1974/142" => .obowiazujacy
  | "DU/1982/79" => .uchylony
  | "DU/1989/154" => .obowiazujacy
  | "DU/1989/155" => .obowiazujacy
  | "DU/1990/198" => .obowiazujacy
  | "DU/1990/297" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨141, "DU/1964/94"⟩, ⟨141, "DU/1974/142"⟩, ⟨142, "DU/1990/198"⟩, ⟨143, "DU/1989/154"⟩, ⟨144, "DU/1989/155"⟩, ⟨145, "DU/1948/456"⟩, ⟨147, "DU/1964/93"⟩, ⟨148, "DU/1964/93"⟩, ⟨150, "DU/1964/93"⟩, ⟨153, "DU/1949/332"⟩, ⟨156, "DU/1964/93"⟩, ⟨157, "DU/1964/93"⟩, ⟨159, "DU/1964/93"⟩, ⟨164, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨142, "DU/1973/283"⟩, ⟨142, "DU/1982/79"⟩, ⟨143, "DU/1990/297"⟩, ⟨144, "DU/1990/297"⟩, ⟨145, "DU/1944/82"⟩, ⟨145, "DU/1968/6"⟩, ⟨145, "DU/1969/95"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1990_321
