import PlLaw.Ext

/-! DU/2013/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2004/593" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/731" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/2024/1221"⟩, ⟨67, "DU/1991/351"⟩, ⟨75, "DU/2007/590"⟩, ⟨80, "DU/1997/553"⟩, ⟨90, "DU/2024/731"⟩, ⟨142, "DU/2024/1221"⟩, ⟨143, "DU/1989/163"⟩, ⟨145, "DU/2024/1221"⟩, ⟨201, "DU/2006/1410"⟩, ⟨201, "DU/2022/2705"⟩, ⟨202, "DU/2004/593"⟩, ⟨220, "DU/2004/593"⟩, ⟨243, "DU/2024/1221"⟩, ⟨259, "DU/2006/1410"⟩, ⟨278, "DU/1964/296"⟩, ⟨290, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1635
