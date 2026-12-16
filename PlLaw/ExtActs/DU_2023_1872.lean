import PlLaw.Ext

/-! DU/2023/1872: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1872
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2015/1322" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1322"⟩, ⟨41, "DU/1994/36"⟩, ⟨44, "DU/1995/433"⟩, ⟨72, "DU/2004/2135"⟩, ⟨75, "DU/2006/1592"⟩, ⟨76, "DU/2009/1240"⟩, ⟨79, "DU/2011/151"⟩, ⟨93, "DU/2018/1668"⟩, ⟨94, "DU/2019/53"⟩, ⟨97, "DU/2022/655"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1872
