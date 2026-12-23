import PlLaw.Ext

/-! DU/2023/497: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_497
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/604" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2000/985" => .obowiazujacy
  | "DU/2003/507" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2019/741" => .uchylony
  | "DU/2020/851" => .uchylony
  | "DU/2022/1110" => .uchylony
  | "DU/2022/1191" => .uchylony
  | "DU/2022/1277" => .uchylony
  | "DU/2022/1634" => .uchylony
  | "DU/2022/2418" => .obowiazujacy
  | "DU/2022/372" => .uchylony
  | "DU/2023/159" => .uchylony
  | "DU/2023/342" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2022/2418"⟩, ⟨0, "DU/2011/112"⟩, ⟨249, "DU/1997/604"⟩, ⟨262, "DU/1997/679"⟩, ⟨263, "DU/2000/580"⟩, ⟨264, "DU/2000/985"⟩, ⟨267, "DU/2003/507"⟩, ⟨273, "DU/2006/1592"⟩, ⟨280, "DU/2009/1240"⟩, ⟨281, "DU/2010/1427"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/1277"⟩, ⟨249, "DU/2022/372"⟩, ⟨262, "DU/2022/1110"⟩, ⟨263, "DU/2023/159"⟩, ⟨264, "DU/2019/741"⟩, ⟨267, "DU/2020/851"⟩, ⟨273, "DU/2023/342"⟩, ⟨280, "DU/2022/1634"⟩, ⟨281, "DU/2022/1191"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_497
