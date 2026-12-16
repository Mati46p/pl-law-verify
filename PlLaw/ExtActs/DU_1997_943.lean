import PlLaw.Ext

/-! DU/1997/943: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1997_943
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/56" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2015/1255" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2020/425" => .obowiazujacy
  | "DU/2021/464" => .obowiazujacy
  | "DU/2025/1846" => .obowiazujacy
  | "DU/2026/160" => .obowiazujacy
  | "DU/2026/187" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/1996/492"⟩, ⟨357, "DU/2017/1529"⟩, ⟨378, "DU/2015/1255"⟩, ⟨467, "DU/2021/464"⟩, ⟨522, "DU/1960/168"⟩, ⟨553, "DU/1996/56"⟩, ⟨555, "DU/2026/160"⟩, ⟨558, "DU/2026/187"⟩, ⟨559, "DU/2020/425"⟩, ⟨560, "DU/2025/1846"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨559, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1997_943
