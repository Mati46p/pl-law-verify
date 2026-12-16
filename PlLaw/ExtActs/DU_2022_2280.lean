import PlLaw.Ext

/-! DU/2022/2280: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2280
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1997/152" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/1381" => .obowiazujacy
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/419" => .obowiazujacy
  | "DU/2010/1131" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2022/974" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1897" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2011/654"⟩, ⟨15, "DU/2011/654"⟩, ⟨36, "DU/2017/599"⟩, ⟨37, "DU/1997/152"⟩, ⟨46, "DU/2004/2135"⟩, ⟨75, "DU/2018/1668"⟩, ⟨79, "DU/2018/1668"⟩, ⟨80, "DU/2016/65"⟩, ⟨110, "DU/2009/417"⟩, ⟨157, "DU/1960/168"⟩, ⟨171, "DU/2009/417"⟩, ⟨174, "DU/2009/417"⟩, ⟨182, "DU/2001/1381"⟩, ⟨183, "DU/2022/974"⟩, ⟨184, "DU/2008/1570"⟩, ⟨202, "DU/2011/657"⟩, ⟨205, "DU/2009/419"⟩, ⟨206, "DU/2009/419"⟩, ⟨223, "DU/2019/2019"⟩, ⟨322, "DU/1974/141"⟩, ⟨387, "DU/1960/168"⟩, ⟨401, "DU/2018/1668"⟩, ⟨452, "DU/1974/141"⟩, ⟨453, "DU/1974/141"⟩, ⟨461, "DU/1999/636"⟩, ⟨463, "DU/1974/141"⟩, ⟨523, "DU/1960/168"⟩, ⟨540, "DU/1960/168"⟩, ⟨544, "DU/1960/168"⟩, ⟨552, "DU/1960/168"⟩, ⟨593, "DU/1974/141"⟩, ⟨629, "DU/2001/1198"⟩, ⟨639, "DU/1960/168"⟩, ⟨648, "DU/2019/53"⟩, ⟨649, "DU/2019/53"⟩, ⟨652, "DU/1983/173"⟩, ⟨661, "DU/1960/168"⟩, ⟨685, "DU/2016/65"⟩, ⟨713, "DU/2016/65"⟩, ⟨765, "DU/2018/1668"⟩, ⟨766, "DU/2009/419"⟩, ⟨788, "DU/2017/599"⟩, ⟨819, "DU/2001/1198"⟩, ⟨822, "DU/2011/654"⟩, ⟨848, "DU/2019/53"⟩, ⟨856, "DU/2010/1131"⟩, ⟨860, "DU/2019/53"⟩, ⟨860, "DU/2023/1234"⟩, ⟨888, "DU/2016/65"⟩, ⟨889, "DU/2016/65"⟩, ⟨895, "DU/2011/654"⟩, ⟨904, "DU/2009/417"⟩, ⟨926, "DU/1997/553"⟩, ⟨930, "DU/1997/553"⟩, ⟨992, "DU/1960/168"⟩, ⟨1006, "DU/2011/654"⟩, ⟨1031, "DU/1997/555"⟩, ⟨1035, "DU/1974/141"⟩, ⟨1036, "DU/1974/141"⟩, ⟨1040, "DU/1974/141"⟩, ⟨1223, "DU/1997/555"⟩, ⟨1236, "DU/1997/555"⟩, ⟨1279, "DU/1997/555"⟩, ⟨1343, "DU/2024/1897"⟩, ⟨1346, "DU/2023/1234"⟩, ⟨1347, "DU/2011/654"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1339, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2280
