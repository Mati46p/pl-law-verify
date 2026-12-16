import PlLaw.Ext

/-! DU/2023/588: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_588
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2001/508" => .obowiazujacy
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2005/68" => .uchylony
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/1539" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2011/690" => .uchylony
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/623" => .obowiazujacy
  | "DU/2022/1370" => .obowiazujacy
  | "DU/2023/588" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨79, "DU/1960/168"⟩, ⟨324, "DU/2001/44"⟩, ⟨339, "DU/2001/44"⟩, ⟨525, "DU/1997/926"⟩, ⟨526, "DU/2001/508"⟩, ⟨529, "DU/2001/44"⟩, ⟨531, "DU/2023/588"⟩, ⟨532, "DU/2023/588"⟩, ⟨537, "DU/2023/588"⟩, ⟨537, "DU/2022/1370"⟩, ⟨538, "DU/2003/2221"⟩, ⟨539, "DU/2004/287"⟩, ⟨539, "DU/2023/588"⟩, ⟨540, "DU/2006/1225"⟩, ⟨541, "DU/2006/1539"⟩, ⟨551, "DU/2008/634"⟩, ⟨551, "DU/2023/588"⟩, ⟨552, "DU/2016/1947"⟩, ⟨553, "DU/2006/1539"⟩, ⟨555, "DU/2017/623"⟩, ⟨556, "DU/2022/1370"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨539, "DU/2005/68"⟩, ⟨551, "DU/2005/68"⟩, ⟨602, "DU/2005/68"⟩, ⟨603, "DU/2011/690"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_588
