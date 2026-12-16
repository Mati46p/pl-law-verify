import PlLaw.Ext

/-! DU/2001/353: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_353
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1959/169" => .uchylony
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/55" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2025/769" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/1996/55"⟩, ⟨9, "DU/1960/168"⟩, ⟨13, "DU/2018/646"⟩, ⟨14, "DU/2018/646"⟩, ⟨27, "DU/1997/926"⟩, ⟨27, "DU/2009/11"⟩, ⟨56, "DU/1996/55"⟩, ⟨70, "DU/2018/646"⟩, ⟨96, "DU/2018/646"⟩, ⟨131, "DU/2018/1629"⟩, ⟨139, "DU/2018/646"⟩, ⟨184, "DU/2025/769"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨181, "DU/1959/169"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_353
