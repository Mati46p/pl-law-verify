import PlLaw.Ext

/-! DU/2026/187: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_187
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/19" => .obowiazujacy
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/593" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/763" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2005/565" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/151" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2014/1741" => .obowiazujacy
  | "DU/2015/1418" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/65" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/599" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1820" => .obowiazujacy
  | "DU/2026/187" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨12, "DU/2009/417"⟩, ⟨31, "DU/2018/1668"⟩, ⟨32, "DU/2016/65"⟩, ⟨40, "DU/2005/565"⟩, ⟨101, "DU/2014/1741"⟩, ⟨103, "DU/2016/65"⟩, ⟨113, "DU/2002/1270"⟩, ⟨131, "DU/2016/65"⟩, ⟨150, "DU/1960/168"⟩, ⟨263, "DU/2017/599"⟩, ⟨263, "DU/2011/654"⟩, ⟨264, "DU/1997/553"⟩, ⟨289, "DU/2011/654"⟩, ⟨301, "DU/2009/417"⟩, ⟨303, "DU/1964/296"⟩, ⟨318, "DU/2009/417"⟩, ⟨320, "DU/2009/417"⟩, ⟨400, "DU/2002/1204"⟩, ⟨404, "DU/2002/1204"⟩, ⟨447, "DU/1966/151"⟩, ⟨470, "DU/2012/1529"⟩, ⟨805, "DU/1966/151"⟩, ⟨839, "DU/1966/151"⟩, ⟨848, "DU/1997/555"⟩, ⟨861, "DU/1997/555"⟩, ⟨872, "DU/1997/555"⟩, ⟨876, "DU/1997/555"⟩, ⟨925, "DU/1997/555"⟩, ⟨936, "DU/2001/1148"⟩, ⟨937, "DU/1997/555"⟩, ⟨938, "DU/1982/19"⟩, ⟨945, "DU/1990/179"⟩, ⟨948, "DU/1990/462"⟩, ⟨951, "DU/1994/535"⟩, ⟨954, "DU/1997/555"⟩, ⟨955, "DU/1997/593"⟩, ⟨956, "DU/1997/943"⟩, ⟨957, "DU/1999/549"⟩, ⟨958, "DU/2000/1037"⟩, ⟨959, "DU/2001/763"⟩, ⟨960, "DU/2011/151"⟩, ⟨965, "DU/2011/887"⟩, ⟨968, "DU/2015/1418"⟩, ⟨971, "DU/2016/862"⟩, ⟨971, "DU/2026/187"⟩, ⟨972, "DU/2017/59"⟩, ⟨984, "DU/2018/1668"⟩, ⟨987, "DU/2019/1820"⟩, ⟨987, "DU/2026/187"⟩, ⟨993, "DU/2018/1668"⟩, ⟨1023, "DU/1997/769"⟩, ⟨1075, "DU/2016/1579"⟩, ⟨1099, "DU/2009/1240"⟩, ⟨1116, "DU/2001/763"⟩, ⟨1120, "DU/1982/19"⟩, ⟨1120, "DU/1997/555"⟩, ⟨1120, "DU/2000/1037"⟩, ⟨1120, "DU/2011/887"⟩, ⟨1120, "DU/2017/59"⟩, ⟨1120, "DU/2001/763"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_187
