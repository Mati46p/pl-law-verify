import PlLaw.Ext

/-! DU/2011/814: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_814
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/19" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/425" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1995/439" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/1998/578" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2004/463" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2008/1656" => .obowiazujacy
  | "DU/2010/1427" => .obowiazujacy
  | "DU/2010/489" => .obowiazujacy
  | "DU/2010/857" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2022/1700" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2017/59"⟩, ⟨17, "DU/1982/19"⟩, ⟨19, "DU/1982/19"⟩, ⟨20, "DU/2017/59"⟩, ⟨21, "DU/1990/95"⟩, ⟨21, "DU/1998/578"⟩, ⟨21, "DU/1998/576"⟩, ⟨25, "DU/1982/19"⟩, ⟨46, "DU/1989/163"⟩, ⟨46, "DU/2010/489"⟩, ⟨75, "DU/1991/425"⟩, ⟨109, "DU/1995/439"⟩, ⟨110, "DU/2017/2203"⟩, ⟨111, "DU/2017/59"⟩, ⟨127, "DU/1995/439"⟩, ⟨178, "DU/1982/19"⟩, ⟨183, "DU/1991/425"⟩, ⟨196, "DU/2013/1650"⟩, ⟨209, "DU/1994/535"⟩, ⟨210, "DU/1994/535"⟩, ⟨232, "DU/1991/425"⟩, ⟨263, "DU/1991/425"⟩, ⟨267, "DU/1991/425"⟩, ⟨272, "DU/1991/425"⟩, ⟨289, "DU/1991/425"⟩, ⟨302, "DU/2022/1700"⟩, ⟨306, "DU/2022/1700"⟩, ⟨365, "DU/1982/19"⟩, ⟨366, "DU/1982/19"⟩, ⟨367, "DU/1982/19"⟩, ⟨368, "DU/1982/19"⟩, ⟨379, "DU/1982/19"⟩, ⟨380, "DU/1982/19"⟩, ⟨389, "DU/1982/19"⟩, ⟨392, "DU/1991/425"⟩, ⟨393, "DU/1991/425"⟩, ⟨394, "DU/1982/19"⟩, ⟨396, "DU/1982/19"⟩, ⟨457, "DU/1991/425"⟩, ⟨481, "DU/1991/425"⟩, ⟨497, "DU/1982/19"⟩, ⟨501, "DU/1991/425"⟩, ⟨502, "DU/1982/19"⟩, ⟨524, "DU/1982/19"⟩, ⟨528, "DU/1982/19"⟩, ⟨542, "DU/1982/19"⟩, ⟨543, "DU/1998/1118"⟩, ⟨543, "DU/2008/1656"⟩, ⟨550, "DU/2010/1427"⟩, ⟨559, "DU/2010/1427"⟩, ⟨596, "DU/1991/425"⟩, ⟨597, "DU/1995/439"⟩, ⟨622, "DU/1991/425"⟩, ⟨634, "DU/1982/19"⟩, ⟨651, "DU/1982/19"⟩, ⟨660, "DU/1995/439"⟩, ⟨665, "DU/2010/489"⟩, ⟨678, "DU/1991/425"⟩, ⟨683, "DU/1991/425"⟩, ⟨704, "DU/2024/858"⟩, ⟨709, "DU/2010/857"⟩, ⟨718, "DU/1982/19"⟩, ⟨730, "DU/1991/425"⟩, ⟨767, "DU/2016/1579"⟩, ⟨795, "DU/2016/1579"⟩, ⟨885, "DU/1991/425"⟩, ⟨905, "DU/2001/1148"⟩, ⟨915, "DU/1990/95"⟩, ⟨959, "DU/1997/776"⟩, ⟨965, "DU/1982/19"⟩, ⟨978, "DU/1982/19"⟩, ⟨979, "DU/1982/19"⟩, ⟨980, "DU/1982/19"⟩, ⟨982, "DU/1982/19"⟩, ⟨983, "DU/1982/19"⟩, ⟨990, "DU/2017/2203"⟩, ⟨991, "DU/1982/19"⟩, ⟨993, "DU/2017/2203"⟩, ⟨995, "DU/1982/19"⟩, ⟨997, "DU/1982/19"⟩, ⟨1000, "DU/1982/19"⟩, ⟨1010, "DU/1982/19"⟩, ⟨1018, "DU/1982/19"⟩, ⟨1019, "DU/1982/19"⟩, ⟨1029, "DU/1982/19"⟩, ⟨1032, "DU/2005/565"⟩, ⟨1033, "DU/1982/19"⟩, ⟨1034, "DU/1982/19"⟩, ⟨1037, "DU/1982/19"⟩, ⟨1041, "DU/1982/19"⟩, ⟨1049, "DU/1982/19"⟩, ⟨1086, "DU/1995/439"⟩, ⟨1087, "DU/1995/439"⟩, ⟨1088, "DU/1995/439"⟩, ⟨1094, "DU/1991/425"⟩, ⟨1115, "DU/1991/425"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨911, "DU/2004/463"⟩, ⟨1130, "DU/2004/463"⟩, ⟨1138, "DU/2004/463"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_814
