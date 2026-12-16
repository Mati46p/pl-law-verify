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
  | "DU/2003/1966" => .uchylony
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
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2024/1572" => .obowiazujacy
  | "DU/2024/1933" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | "DU/2025/1160" => .obowiazujacy
  | "DU/2026/504" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/2017/59"⟩, ⟨17, "DU/1982/19"⟩, ⟨19, "DU/1982/19"⟩, ⟨20, "DU/2017/59"⟩, ⟨21, "DU/1990/95"⟩, ⟨21, "DU/1998/578"⟩, ⟨21, "DU/1998/576"⟩, ⟨26, "DU/1982/19"⟩, ⟨47, "DU/1989/163"⟩, ⟨47, "DU/2010/489"⟩, ⟨77, "DU/1991/425"⟩, ⟨109, "DU/1995/439"⟩, ⟨110, "DU/2017/2203"⟩, ⟨111, "DU/2017/59"⟩, ⟨126, "DU/1995/439"⟩, ⟨176, "DU/1982/19"⟩, ⟨181, "DU/1991/425"⟩, ⟨194, "DU/2013/1650"⟩, ⟨204, "DU/1994/535"⟩, ⟨223, "DU/1991/425"⟩, ⟨253, "DU/1991/425"⟩, ⟨256, "DU/1991/425"⟩, ⟨260, "DU/1991/425"⟩, ⟨273, "DU/1991/425"⟩, ⟨287, "DU/2022/1700"⟩, ⟨292, "DU/2022/1700"⟩, ⟨351, "DU/1982/19"⟩, ⟨352, "DU/1982/19"⟩, ⟨363, "DU/1982/19"⟩, ⟨364, "DU/1982/19"⟩, ⟨373, "DU/1982/19"⟩, ⟨376, "DU/1991/425"⟩, ⟨377, "DU/1991/425"⟩, ⟨378, "DU/1982/19"⟩, ⟨380, "DU/1982/19"⟩, ⟨440, "DU/1991/425"⟩, ⟨464, "DU/1991/425"⟩, ⟨479, "DU/1982/19"⟩, ⟨483, "DU/1991/425"⟩, ⟨484, "DU/1982/19"⟩, ⟨506, "DU/1982/19"⟩, ⟨510, "DU/1982/19"⟩, ⟨524, "DU/1982/19"⟩, ⟨526, "DU/1998/1118"⟩, ⟨526, "DU/2008/1656"⟩, ⟨532, "DU/2010/1427"⟩, ⟨541, "DU/2010/1427"⟩, ⟨577, "DU/1991/425"⟩, ⟨578, "DU/1995/439"⟩, ⟨601, "DU/1991/425"⟩, ⟨613, "DU/1982/19"⟩, ⟨629, "DU/1982/19"⟩, ⟨638, "DU/1995/439"⟩, ⟨643, "DU/2010/489"⟩, ⟨656, "DU/1991/425"⟩, ⟨661, "DU/1991/425"⟩, ⟨682, "DU/2024/858"⟩, ⟨687, "DU/2010/857"⟩, ⟨696, "DU/1982/19"⟩, ⟨708, "DU/1991/425"⟩, ⟨745, "DU/2016/1579"⟩, ⟨771, "DU/2016/1579"⟩, ⟨858, "DU/1991/425"⟩, ⟨879, "DU/2001/1148"⟩, ⟨889, "DU/1990/95"⟩, ⟨933, "DU/1997/776"⟩, ⟨939, "DU/1982/19"⟩, ⟨952, "DU/1982/19"⟩, ⟨953, "DU/1982/19"⟩, ⟨954, "DU/1982/19"⟩, ⟨956, "DU/1982/19"⟩, ⟨957, "DU/1982/19"⟩, ⟨964, "DU/2017/2203"⟩, ⟨965, "DU/1982/19"⟩, ⟨967, "DU/2017/2203"⟩, ⟨969, "DU/1982/19"⟩, ⟨971, "DU/1982/19"⟩, ⟨974, "DU/1982/19"⟩, ⟨984, "DU/1982/19"⟩, ⟨992, "DU/1982/19"⟩, ⟨993, "DU/1982/19"⟩, ⟨1003, "DU/1982/19"⟩, ⟨1006, "DU/2005/565"⟩, ⟨1007, "DU/1982/19"⟩, ⟨1008, "DU/1982/19"⟩, ⟨1011, "DU/1982/19"⟩, ⟨1015, "DU/1982/19"⟩, ⟨1023, "DU/1982/19"⟩, ⟨1059, "DU/1995/439"⟩, ⟨1060, "DU/1995/439"⟩, ⟨1061, "DU/1995/439"⟩, ⟨1067, "DU/1991/425"⟩, ⟨1083, "DU/1991/425"⟩, ⟨1110, "DU/2024/1933"⟩, ⟨1111, "DU/2026/504"⟩, ⟨1113, "DU/2025/1160"⟩, ⟨1116, "DU/2023/1234"⟩, ⟨1123, "DU/2024/1572"⟩, ⟨1133, "DU/2024/858"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨885, "DU/2004/463"⟩, ⟨1099, "DU/2004/463"⟩, ⟨1107, "DU/2004/463"⟩, ⟨1146, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_814
