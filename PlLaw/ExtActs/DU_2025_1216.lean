import PlLaw.Ext

/-! DU/2025/1216: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2025_1216
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2003/1153" => .obowiazujacy
  | "DU/2004/1205" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2018/2215" => .obowiazujacy
  | "DU/2019/1572" => .obowiazujacy
  | "DU/2022/350" => .obowiazujacy
  | "DU/2023/1941" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨1, "DU/1997/934"⟩, ⟨10, "DU/1997/939"⟩, ⟨12, "DU/1997/934"⟩, ⟨12, "DU/2003/1153"⟩, ⟨12, "DU/2004/1207"⟩, ⟨12, "DU/2010/1427"⟩, ⟨12, "DU/2019/1572"⟩, ⟨13, "DU/1998/887"⟩, ⟨21, "DU/2003/1153"⟩, ⟨22, "DU/2004/1205"⟩, ⟨27, "DU/2004/1207"⟩, ⟨34, "DU/2004/1546"⟩, ⟨35, "DU/2005/1538"⟩, ⟨36, "DU/2010/1427"⟩, ⟨39, "DU/2015/1844"⟩, ⟨40, "DU/2018/2215"⟩, ⟨43, "DU/1998/887"⟩, ⟨44, "DU/2019/1572"⟩, ⟨45, "DU/2022/350"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/1941"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2025_1216
