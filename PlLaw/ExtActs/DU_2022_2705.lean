import PlLaw.Ext

/-! DU/2022/2705: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2705
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/351" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2011/1368" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2024" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2018/1668"⟩, ⟨17, "DU/2018/1668"⟩, ⟨17, "DU/2013/1650"⟩, ⟨17, "DU/2006/1043"⟩, ⟨18, "DU/2016/65"⟩, ⟨19, "DU/2016/65"⟩, ⟨92, "DU/2016/65"⟩, ⟨112, "DU/2010/1131"⟩, ⟨117, "DU/2010/1131"⟩, ⟨124, "DU/2010/1131"⟩, ⟨139, "DU/2010/1131"⟩, ⟨144, "DU/1960/168"⟩, ⟨158, "DU/2010/1131"⟩, ⟨163, "DU/2019/53"⟩, ⟨163, "DU/2010/1131"⟩, ⟨163, "DU/2023/1234"⟩, ⟨164, "DU/2019/53"⟩, ⟨180, "DU/2006/1410"⟩, ⟨184, "DU/2006/1410"⟩, ⟨187, "DU/2006/1410"⟩, ⟨192, "DU/2018/2024"⟩, ⟨204, "DU/2011/654"⟩, ⟨205, "DU/2011/1241"⟩, ⟨206, "DU/2011/1240"⟩, ⟨207, "DU/2011/981"⟩, ⟨208, "DU/2011/1368"⟩, ⟨210, "DU/1991/351"⟩, ⟨212, "DU/1990/179"⟩, ⟨213, "DU/2018/138"⟩, ⟨214, "DU/1990/462"⟩, ⟨215, "DU/2002/1112"⟩, ⟨216, "DU/2004/2135"⟩, ⟨217, "DU/1982/230"⟩, ⟨218, "DU/2002/1112"⟩, ⟨219, "DU/1990/179"⟩, ⟨221, "DU/2010/523"⟩, ⟨222, "DU/1997/553"⟩, ⟨231, "DU/2006/1410"⟩, ⟨236, "DU/2006/1410"⟩, ⟨237, "DU/2006/1410"⟩, ⟨246, "DU/1960/168"⟩, ⟨278, "DU/2009/417"⟩, ⟨280, "DU/2009/417"⟩, ⟨282, "DU/2001/1381"⟩, ⟨285, "DU/2009/417"⟩, ⟨313, "DU/2011/654"⟩, ⟨414, "DU/2022/655"⟩, ⟨415, "DU/1991/400"⟩, ⟨448, "DU/2017/599"⟩, ⟨556, "DU/1960/168"⟩, ⟨594, "DU/2018/646"⟩, ⟨648, "DU/2016/65"⟩, ⟨683, "DU/1960/168"⟩, ⟨718, "DU/2004/2135"⟩, ⟨719, "DU/2016/65"⟩, ⟨752, "DU/1974/141"⟩, ⟨764, "DU/2005/565"⟩, ⟨801, "DU/2010/1131"⟩, ⟨804, "DU/2011/657"⟩, ⟨812, "DU/2005/565"⟩, ⟨826, "DU/2011/657"⟩, ⟨945, "DU/2009/417"⟩, ⟨997, "DU/1997/555"⟩, ⟨1011, "DU/1997/555"⟩, ⟨1023, "DU/1997/555"⟩, ⟨1027, "DU/1997/555"⟩, ⟨1061, "DU/1997/555"⟩, ⟨1062, "DU/1997/553"⟩, ⟨1066, "DU/2001/1148"⟩, ⟨1128, "DU/2023/1234"⟩, ⟨1130, "DU/2024/1897"⟩, ⟨1141, "DU/2006/1410"⟩, ⟨1147, "DU/2020/374"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2705
