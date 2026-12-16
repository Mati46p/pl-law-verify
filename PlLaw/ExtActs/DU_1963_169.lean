import PlLaw.Ext

/-! DU/1963/169: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1963_169
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1938/290" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1968/13" => .uchylony
  | "DU/1997/741" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2017/1566"⟩, ⟨70, "DU/1997/741"⟩, ⟨78, "DU/1997/741"⟩, ⟨85, "DU/1960/168"⟩, ⟨86, "DU/1960/168"⟩, ⟨88, "DU/1960/168"⟩, ⟨89, "DU/1960/168"⟩, ⟨171, "DU/1964/93"⟩, ⟨180, "DU/1923/718"⟩, ⟨183, "DU/2025/630"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨181, "DU/1938/290"⟩, ⟨184, "DU/1968/13"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1963_169
