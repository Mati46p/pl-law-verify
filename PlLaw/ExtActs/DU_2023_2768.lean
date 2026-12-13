import PlLaw.Ext

/-! DU/2023/2768: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_2768
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2023/100" => .uchylony
  | "DU/2023/1047" => .uchylony
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1429" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1938" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/2760" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/852" => .obowiazujacy
  | "DU/2023/901" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2023/173"⟩, ⟨0, "DU/2023/240"⟩, ⟨0, "DU/2023/852"⟩, ⟨0, "DU/2023/1234"⟩, ⟨0, "DU/2023/1429"⟩, ⟨0, "DU/1997/776"⟩, ⟨1, "DU/1997/602"⟩, ⟨3, "DU/2023/1693"⟩, ⟨3, "DU/2023/1938"⟩, ⟨3, "DU/2023/2760"⟩, ⟨3, "DU/2004/593"⟩, ⟨7, "DU/2023/803"⟩, ⟨7, "DU/1960/168"⟩, ⟨8, "DU/2023/852"⟩, ⟨8, "DU/2023/1429"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/100"⟩, ⟨1, "DU/2023/1047"⟩, ⟨3, "DU/2023/901"⟩, ⟨7, "DU/2023/775"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_2768
