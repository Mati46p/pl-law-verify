import PlLaw.Ext

/-! DU/2004/76: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_76
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1363" => .uchylony
  | "DU/2003/2273" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/427" => .obowiazujacy
  | "DU/2008/634" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2015/349" => .obowiazujacy
  | "DU/2022/2727" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2025/368" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2000/983"⟩, ⟨25, "DU/2023/412"⟩, ⟨26, "DU/2023/412"⟩, ⟨31, "DU/1960/168"⟩, ⟨36, "DU/1960/168"⟩, ⟨52, "DU/2025/368"⟩, ⟨66, "DU/2008/634"⟩, ⟨96, "DU/2022/2727"⟩, ⟨109, "DU/2023/412"⟩, ⟨120, "DU/2022/2727"⟩, ⟨124, "DU/2007/427"⟩, ⟨125, "DU/2015/349"⟩, ⟨139, "DU/2015/349"⟩, ⟨140, "DU/2023/412"⟩, ⟨141, "DU/2007/427"⟩, ⟨142, "DU/2003/2273"⟩, ⟨153, "DU/2008/634"⟩, ⟨166, "DU/2005/565"⟩, ⟨167, "DU/2005/565"⟩, ⟨181, "DU/2010/489"⟩, ⟨185, "DU/2023/412"⟩, ⟨204, "DU/2025/1700"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨198, "DU/2001/1363"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_76
