import PlLaw.Ext

/-! DU/2023/1693: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1693
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2022/1967" => .obowiazujacy
  | "DU/2022/2243" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2004/593"⟩, ⟨51, "DU/1995/654"⟩, ⟨52, "DU/1997/348"⟩, ⟨53, "DU/2006/1844"⟩, ⟨54, "DU/2009/1240"⟩, ⟨55, "DU/2017/1529"⟩, ⟨56, "DU/2022/1967"⟩, ⟨57, "DU/2022/2243"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1693
