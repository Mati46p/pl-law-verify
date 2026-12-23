import PlLaw.Ext

/-! DU/2006/1410: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1410
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2007/590" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2009/504" => .obowiazujacy
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1092" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2490" => .obowiazujacy
  | "DU/2022/2705" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨17, "DU/1997/152"⟩, ⟨18, "DU/1997/152"⟩, ⟨38, "DU/2013/1635"⟩, ⟨41, "DU/2013/1635"⟩, ⟨45, "DU/1997/553"⟩, ⟨51, "DU/1964/93"⟩, ⟨54, "DU/2017/59"⟩, ⟨59, "DU/1982/19"⟩, ⟨63, "DU/2022/2705"⟩, ⟨91, "DU/2011/1368"⟩, ⟨92, "DU/2021/2490"⟩, ⟨121, "DU/2011/1241"⟩, ⟨122, "DU/2011/1240"⟩, ⟨123, "DU/2011/981"⟩, ⟨124, "DU/2011/1368"⟩, ⟨135, "DU/2022/2705"⟩, ⟨240, "DU/2011/654"⟩, ⟨240, "DU/2010/618"⟩, ⟨358, "DU/2011/654"⟩, ⟨359, "DU/2011/1092"⟩, ⟨411, "DU/2013/1635"⟩, ⟨453, "DU/2001/1198"⟩, ⟨475, "DU/2011/654"⟩, ⟨486, "DU/2011/654"⟩, ⟨487, "DU/2011/654"⟩, ⟨493, "DU/2011/657"⟩, ⟨570, "DU/2024/1221"⟩, ⟨571, "DU/1989/163"⟩, ⟨575, "DU/2011/657"⟩, ⟨583, "DU/2011/657"⟩, ⟨588, "DU/2009/419"⟩, ⟨594, "DU/2011/657"⟩, ⟨596, "DU/2009/417"⟩, ⟨608, "DU/2009/417"⟩, ⟨617, "DU/2013/1635"⟩, ⟨618, "DU/2013/1635"⟩, ⟨625, "DU/2013/1635"⟩, ⟨626, "DU/2001/1198"⟩, ⟨647, "DU/2013/1635"⟩, ⟨655, "DU/1974/141"⟩, ⟨717, "DU/2019/2019"⟩, ⟨723, "DU/2002/1112"⟩, ⟨725, "DU/2002/1112"⟩, ⟨750, "DU/2007/590"⟩, ⟨752, "DU/2011/654"⟩, ⟨848, "DU/2007/590"⟩, ⟨864, "DU/2002/558"⟩, ⟨868, "DU/2004/2135"⟩, ⟨875, "DU/2011/654"⟩, ⟨882, "DU/1974/141"⟩, ⟨927, "DU/2011/151"⟩, ⟨936, "DU/2002/1112"⟩, ⟨980, "DU/2009/1240"⟩, ⟨995, "DU/2009/1240"⟩, ⟨1000, "DU/2018/1668"⟩, ⟨1025, "DU/2018/1668"⟩, ⟨1051, "DU/1991/351"⟩, ⟨1054, "DU/1991/351"⟩, ⟨1055, "DU/2009/504"⟩, ⟨1056, "DU/2016/904"⟩, ⟨1058, "DU/1991/351"⟩, ⟨1060, "DU/2016/904"⟩, ⟨1062, "DU/2016/65"⟩, ⟨1078, "DU/2011/654"⟩, ⟨1081, "DU/2004/2135"⟩, ⟨1091, "DU/2004/2135"⟩, ⟨1092, "DU/2004/2135"⟩, ⟨1111, "DU/2004/2135"⟩, ⟨1120, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1410
