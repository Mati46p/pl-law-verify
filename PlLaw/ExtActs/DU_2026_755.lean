import PlLaw.Ext

/-! DU/2026/755: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_755
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2004/625" => .obowiazujacy
  | "DU/2004/95" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2015/266" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2025/1795" => .obowiazujacy
  | "DU/2026/755" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/1997/724"⟩, ⟨22, "DU/1991/27"⟩, ⟨23, "DU/2025/1795"⟩, ⟨24, "DU/2004/625"⟩, ⟨32, "DU/2005/565"⟩, ⟨41, "DU/1997/724"⟩, ⟨42, "DU/1991/31"⟩, ⟨58, "DU/2015/266"⟩, ⟨59, "DU/2015/266"⟩, ⟨60, "DU/2004/625"⟩, ⟨62, "DU/1997/724"⟩, ⟨63, "DU/1997/724"⟩, ⟨74, "DU/2004/625"⟩, ⟨84, "DU/2015/266"⟩, ⟨86, "DU/2015/266"⟩, ⟨90, "DU/2015/266"⟩, ⟨95, "DU/2004/95"⟩, ⟨96, "DU/2004/625"⟩, ⟨98, "DU/2015/266"⟩, ⟨104, "DU/2004/625"⟩, ⟨106, "DU/2015/266"⟩, ⟨109, "DU/2015/266"⟩, ⟨114, "DU/2004/625"⟩, ⟨116, "DU/2015/266"⟩, ⟨131, "DU/2004/625"⟩, ⟨141, "DU/1998/1118"⟩, ⟨142, "DU/2023/1234"⟩, ⟨152, "DU/2015/266"⟩, ⟨153, "DU/1991/27"⟩, ⟨159, "DU/2015/266"⟩, ⟨169, "DU/2015/266"⟩, ⟨185, "DU/2015/266"⟩, ⟨186, "DU/1991/27"⟩, ⟨190, "DU/2025/1795"⟩, ⟨195, "DU/1991/27"⟩, ⟨196, "DU/1991/27"⟩, ⟨201, "DU/1991/27"⟩, ⟨202, "DU/2004/625"⟩, ⟨217, "DU/2005/565"⟩, ⟨220, "DU/2010/1427"⟩, ⟨224, "DU/2022/655"⟩, ⟨226, "DU/2010/523"⟩, ⟨227, "DU/1990/179"⟩, ⟨228, "DU/1991/400"⟩, ⟨229, "DU/1990/462"⟩, ⟨230, "DU/2018/138"⟩, ⟨231, "DU/2018/729"⟩, ⟨232, "DU/2016/1947"⟩, ⟨242, "DU/2001/627"⟩, ⟨247, "DU/2004/625"⟩, ⟨260, "DU/1998/1118"⟩, ⟨274, "DU/2001/1148"⟩, ⟨276, "DU/1997/724"⟩, ⟨287, "DU/2026/755"⟩, ⟨313, "DU/2025/1795"⟩, ⟨314, "DU/2004/625"⟩, ⟨319, "DU/2025/1795"⟩, ⟨319, "DU/1997/724"⟩, ⟨321, "DU/2015/266"⟩, ⟨324, "DU/2015/266"⟩, ⟨334, "DU/1998/1118"⟩, ⟨342, "DU/2001/1148"⟩, ⟨361, "DU/1997/724"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_755
