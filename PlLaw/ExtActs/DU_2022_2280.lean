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
  | "DU/2001/1148" => .obowiazujacy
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
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2011/654"⟩, ⟨15, "DU/2011/654"⟩, ⟨36, "DU/2017/599"⟩, ⟨37, "DU/1997/152"⟩, ⟨46, "DU/2004/2135"⟩, ⟨75, "DU/2018/1668"⟩, ⟨79, "DU/2018/1668"⟩, ⟨80, "DU/2016/65"⟩, ⟨81, "DU/2016/65"⟩, ⟨109, "DU/2009/417"⟩, ⟨156, "DU/1960/168"⟩, ⟨170, "DU/2009/417"⟩, ⟨173, "DU/2009/417"⟩, ⟨181, "DU/2001/1381"⟩, ⟨182, "DU/2022/974"⟩, ⟨183, "DU/2008/1570"⟩, ⟨201, "DU/2011/657"⟩, ⟨204, "DU/2009/419"⟩, ⟨205, "DU/2009/419"⟩, ⟨223, "DU/2019/2019"⟩, ⟨321, "DU/1974/141"⟩, ⟨386, "DU/1960/168"⟩, ⟨400, "DU/2018/1668"⟩, ⟨451, "DU/1974/141"⟩, ⟨452, "DU/1974/141"⟩, ⟨460, "DU/1999/636"⟩, ⟨462, "DU/1974/141"⟩, ⟨524, "DU/1960/168"⟩, ⟨541, "DU/1960/168"⟩, ⟨545, "DU/1960/168"⟩, ⟨550, "DU/1960/168"⟩, ⟨553, "DU/1960/168"⟩, ⟨594, "DU/1974/141"⟩, ⟨630, "DU/2001/1198"⟩, ⟨640, "DU/1960/168"⟩, ⟨649, "DU/2019/53"⟩, ⟨650, "DU/2019/53"⟩, ⟨653, "DU/1983/173"⟩, ⟨662, "DU/1960/168"⟩, ⟨685, "DU/2016/65"⟩, ⟨713, "DU/2016/65"⟩, ⟨765, "DU/2018/1668"⟩, ⟨766, "DU/2009/419"⟩, ⟨787, "DU/2017/599"⟩, ⟨817, "DU/2001/1198"⟩, ⟨820, "DU/2011/654"⟩, ⟨846, "DU/2019/53"⟩, ⟨854, "DU/2010/1131"⟩, ⟨858, "DU/2019/53"⟩, ⟨859, "DU/2023/1234"⟩, ⟨860, "DU/2023/1234"⟩, ⟨888, "DU/2016/65"⟩, ⟨889, "DU/2016/65"⟩, ⟨895, "DU/2011/654"⟩, ⟨904, "DU/2009/417"⟩, ⟨926, "DU/1997/553"⟩, ⟨930, "DU/1997/553"⟩, ⟨992, "DU/1960/168"⟩, ⟨1007, "DU/2011/654"⟩, ⟨1032, "DU/1997/555"⟩, ⟨1036, "DU/1974/141"⟩, ⟨1037, "DU/1974/141"⟩, ⟨1041, "DU/1974/141"⟩, ⟨1224, "DU/1997/555"⟩, ⟨1237, "DU/1997/555"⟩, ⟨1280, "DU/1997/555"⟩, ⟨1287, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1347, "DU/2001/1083"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2280
