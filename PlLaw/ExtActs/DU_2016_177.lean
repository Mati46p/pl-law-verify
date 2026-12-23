import PlLaw.Ext

/-! DU/2016/177: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_177
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/740" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/1125" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1353" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/709" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/157" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2016/178" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/904" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨13, "DU/2018/1668"⟩, ⟨67, "DU/1974/141"⟩, ⟨90, "DU/1990/179"⟩, ⟨90, "DU/1990/462"⟩, ⟨90, "DU/1996/491"⟩, ⟨90, "DU/2001/1353"⟩, ⟨90, "DU/2002/676"⟩, ⟨90, "DU/2006/708"⟩, ⟨90, "DU/2006/709"⟩, ⟨90, "DU/2010/523"⟩, ⟨90, "DU/2016/904"⟩, ⟨90, "DU/2016/1947"⟩, ⟨90, "DU/2018/138"⟩, ⟨254, "DU/1997/740"⟩, ⟨254, "DU/2010/523"⟩, ⟨256, "DU/1997/602"⟩, ⟨343, "DU/2009/1240"⟩, ⟨344, "DU/2009/1240"⟩, ⟨345, "DU/2009/1240"⟩, ⟨348, "DU/2022/655"⟩, ⟨363, "DU/1997/555"⟩, ⟨366, "DU/2010/1228"⟩, ⟨402, "DU/2001/1070"⟩, ⟨405, "DU/1960/168"⟩, ⟨405, "DU/2022/655"⟩, ⟨428, "DU/1998/1016"⟩, ⟨449, "DU/2006/1592"⟩, ⟨505, "DU/1982/124"⟩, ⟨505, "DU/1982/145"⟩, ⟨505, "DU/1991/91"⟩, ⟨544, "DU/2001/1070"⟩, ⟨555, "DU/1997/555"⟩, ⟨613, "DU/2001/1198"⟩, ⟨620, "DU/2005/1538"⟩, ⟨630, "DU/2010/1228"⟩, ⟨631, "DU/2001/1198"⟩, ⟨669, "DU/1974/141"⟩, ⟨670, "DU/1974/141"⟩, ⟨671, "DU/1974/141"⟩, ⟨672, "DU/2001/1371"⟩, ⟨701, "DU/1974/141"⟩, ⟨714, "DU/1999/636"⟩, ⟨715, "DU/1999/636"⟩, ⟨716, "DU/1999/636"⟩, ⟨719, "DU/1999/636"⟩, ⟨720, "DU/1999/636"⟩, ⟨729, "DU/2001/1070"⟩, ⟨743, "DU/1999/636"⟩, ⟨750, "DU/2022/655"⟩, ⟨772, "DU/1998/1118"⟩, ⟨795, "DU/1998/887"⟩, ⟨798, "DU/1998/1118"⟩, ⟨799, "DU/1998/887"⟩, ⟨800, "DU/2001/1070"⟩, ⟨801, "DU/2001/1070"⟩, ⟨803, "DU/2001/1070"⟩, ⟨809, "DU/1998/887"⟩, ⟨810, "DU/1994/214"⟩, ⟨817, "DU/1982/214"⟩, ⟨817, "DU/1974/141"⟩, ⟨820, "DU/2022/655"⟩, ⟨823, "DU/1998/1117"⟩, ⟨851, "DU/1997/555"⟩, ⟨857, "DU/1997/553"⟩, ⟨876, "DU/2001/1070"⟩, ⟨878, "DU/1971/114"⟩, ⟨878, "DU/2001/1148"⟩, ⟨943, "DU/2001/1198"⟩, ⟨975, "DU/1997/555"⟩, ⟨1018, "DU/1997/555"⟩, ⟨1025, "DU/1997/555"⟩, ⟨1075, "DU/1997/553"⟩, ⟨1089, "DU/2001/1070"⟩, ⟨1129, "DU/1998/1125"⟩, ⟨1142, "DU/1998/1125"⟩, ⟨1146, "DU/2009/157"⟩, ⟨1158, "DU/1960/168"⟩, ⟨1170, "DU/2019/125"⟩, ⟨1173, "DU/2019/125"⟩, ⟨1174, "DU/2019/125"⟩, ⟨1178, "DU/2019/125"⟩, ⟨1181, "DU/2019/125"⟩, ⟨1182, "DU/2019/125"⟩, ⟨1183, "DU/2019/125"⟩, ⟨1184, "DU/2019/125"⟩, ⟨1186, "DU/2016/178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨504, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_177
