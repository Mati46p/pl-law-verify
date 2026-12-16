import PlLaw.Ext

/-! DU/1997/272: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_272
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/169" => .uchylony
  | "DU/1964/93" => .obowiazujacy
  | "DU/1970/245" => .uchylony
  | "DU/1971/116" => .uchylony
  | "DU/1981/122" => .obowiazujacy
  | "DU/1981/123" => .obowiazujacy
  | "DU/1983/99" => .uchylony
  | "DU/1984/268" => .obowiazujacy
  | "DU/1985/170" => .uchylony
  | "DU/1988/324" => .uchylony
  | "DU/1990/223" => .uchylony
  | "DU/1990/344" => .uchylony
  | "DU/1990/386" => .uchylony
  | "DU/1990/504" => .uchylony
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/452" => .uchylony
  | "DU/1991/460" => .uchylony
  | "DU/1991/492" => .uchylony
  | "DU/1993/248" => .uchylony
  | "DU/1994/509" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/83" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1964/93"⟩, ⟨39, "DU/1981/122"⟩, ⟨40, "DU/1981/123"⟩, ⟨42, "DU/1984/268"⟩, ⟨51, "DU/1991/179"⟩, ⟨64, "DU/1994/83"⟩, ⟨66, "DU/1994/591"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1959/169"⟩, ⟨2, "DU/1970/245"⟩, ⟨38, "DU/1971/116"⟩, ⟨41, "DU/1983/99"⟩, ⟨43, "DU/1985/170"⟩, ⟨44, "DU/1988/324"⟩, ⟨45, "DU/1990/223"⟩, ⟨46, "DU/1990/344"⟩, ⟨49, "DU/1990/386"⟩, ⟨50, "DU/1990/504"⟩, ⟨52, "DU/1991/452"⟩, ⟨58, "DU/1991/460"⟩, ⟨59, "DU/1991/492"⟩, ⟨63, "DU/1993/248"⟩, ⟨65, "DU/1994/509"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_272
