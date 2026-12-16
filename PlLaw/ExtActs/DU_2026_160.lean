import PlLaw.Ext

/-! DU/2026/160: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_160
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1414" => .obowiazujacy
  | "DU/2005/1493" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2007/1219" => .obowiazujacy
  | "DU/2007/589" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2010/1700" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2015/1705" => .uchylony
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | "DU/2022/1095" => .obowiazujacy
  | "DU/2022/2731" => .obowiazujacy
  | "DU/2023/1831" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1982/214"⟩, ⟨1, "DU/1996/492"⟩, ⟨12, "DU/1997/679"⟩, ⟨12, "DU/2002/1679"⟩, ⟨13, "DU/1997/943"⟩, ⟨19, "DU/2005/565"⟩, ⟨22, "DU/2005/1414"⟩, ⟨30, "DU/2005/1493"⟩, ⟨35, "DU/2007/589"⟩, ⟨35, "DU/2010/1700"⟩, ⟨36, "DU/2007/1219"⟩, ⟨37, "DU/2008/1505"⟩, ⟨38, "DU/2010/618"⟩, ⟨41, "DU/2010/1700"⟩, ⟨49, "DU/2016/2259"⟩, ⟨50, "DU/2020/568"⟩, ⟨51, "DU/2022/1095"⟩, ⟨70, "DU/2022/2731"⟩, ⟨70, "DU/1996/492"⟩, ⟨71, "DU/2023/1831"⟩, ⟨98, "DU/2009/1240"⟩, ⟨99, "DU/2009/1240"⟩, ⟨102, "DU/2009/1240"⟩, ⟨105, "DU/2009/1240"⟩, ⟨106, "DU/2009/1240"⟩, ⟨112, "DU/2016/2260"⟩, ⟨115, "DU/2016/2259"⟩, ⟨116, "DU/2016/2259"⟩, ⟨118, "DU/2016/2260"⟩, ⟨121, "DU/1974/141"⟩, ⟨122, "DU/2008/1505"⟩, ⟨126, "DU/2021/255"⟩, ⟨126, "DU/2016/2259"⟩, ⟨135, "DU/1982/214"⟩, ⟨135, "DU/1997/943"⟩, ⟨135, "DU/2005/1493"⟩, ⟨135, "DU/2008/1505"⟩, ⟨135, "DU/2022/1095"⟩, ⟨135, "DU/2023/1831"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨46, "DU/2015/1705"⟩, ⟨135, "DU/2015/1705"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_160
