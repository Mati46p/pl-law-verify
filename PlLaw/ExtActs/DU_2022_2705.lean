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
  | "DU/2022/655" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨15, "DU/2018/1668"⟩, ⟨17, "DU/2018/1668"⟩, ⟨17, "DU/2013/1650"⟩, ⟨17, "DU/2006/1043"⟩, ⟨18, "DU/2016/65"⟩, ⟨19, "DU/2016/65"⟩, ⟨91, "DU/2016/65"⟩, ⟨111, "DU/2010/1131"⟩, ⟨116, "DU/2010/1131"⟩, ⟨123, "DU/2010/1131"⟩, ⟨138, "DU/2010/1131"⟩, ⟨144, "DU/1960/168"⟩, ⟨159, "DU/2010/1131"⟩, ⟨164, "DU/2019/53"⟩, ⟨165, "DU/2023/1234"⟩, ⟨166, "DU/2023/1234"⟩, ⟨167, "DU/2019/53"⟩, ⟨183, "DU/2006/1410"⟩, ⟨187, "DU/2006/1410"⟩, ⟨190, "DU/2006/1410"⟩, ⟨196, "DU/2018/2024"⟩, ⟨207, "DU/2011/654"⟩, ⟨208, "DU/2011/1241"⟩, ⟨209, "DU/2011/1240"⟩, ⟨210, "DU/2011/981"⟩, ⟨211, "DU/2011/1368"⟩, ⟨213, "DU/1991/351"⟩, ⟨215, "DU/1990/179"⟩, ⟨216, "DU/2018/138"⟩, ⟨217, "DU/1990/462"⟩, ⟨218, "DU/2002/1112"⟩, ⟨219, "DU/2004/2135"⟩, ⟨220, "DU/1982/230"⟩, ⟨221, "DU/2002/1112"⟩, ⟨222, "DU/1990/179"⟩, ⟨224, "DU/2010/523"⟩, ⟨225, "DU/1997/553"⟩, ⟨235, "DU/2006/1410"⟩, ⟨240, "DU/2006/1410"⟩, ⟨241, "DU/2006/1410"⟩, ⟨250, "DU/1960/168"⟩, ⟨282, "DU/2009/417"⟩, ⟨284, "DU/2009/417"⟩, ⟨286, "DU/2001/1381"⟩, ⟨289, "DU/2009/417"⟩, ⟨317, "DU/2011/654"⟩, ⟨414, "DU/2022/655"⟩, ⟨415, "DU/1991/400"⟩, ⟨448, "DU/2017/599"⟩, ⟨555, "DU/1960/168"⟩, ⟨593, "DU/2018/646"⟩, ⟨647, "DU/2016/65"⟩, ⟨648, "DU/2016/65"⟩, ⟨683, "DU/1960/168"⟩, ⟨718, "DU/2004/2135"⟩, ⟨719, "DU/2016/65"⟩, ⟨752, "DU/1974/141"⟩, ⟨767, "DU/2005/565"⟩, ⟨806, "DU/2010/1131"⟩, ⟨809, "DU/2011/657"⟩, ⟨817, "DU/2005/565"⟩, ⟨831, "DU/2011/657"⟩, ⟨950, "DU/2009/417"⟩, ⟨1002, "DU/1997/555"⟩, ⟨1016, "DU/1997/555"⟩, ⟨1028, "DU/1997/555"⟩, ⟨1032, "DU/1997/555"⟩, ⟨1066, "DU/1997/555"⟩, ⟨1071, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2705
