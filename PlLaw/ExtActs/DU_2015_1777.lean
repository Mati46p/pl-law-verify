import PlLaw.Ext

/-! DU/2015/1777: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1777
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/24" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2012/1169" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1914" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2020/164" => .uchylony
  | "DU/2021/1048" => .uchylony
  | "DU/2021/485" => .uchylony
  | "DU/2022/2240" => .uchylony
  | "DU/2022/840" => .uchylony
  | "DU/2022/902" => .obowiazujacy
  | "DU/2023/1054" => .uchylony
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1610" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1693" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/725" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2015/1777"⟩, ⟨1, "DU/2023/28"⟩, ⟨2, "DU/2023/1688"⟩, ⟨4, "DU/2023/28"⟩, ⟨5, "DU/2023/1688"⟩, ⟨11, "DU/2023/28"⟩, ⟨23, "DU/2012/1169"⟩, ⟨23, "DU/2018/1217"⟩, ⟨30, "DU/2022/902"⟩, ⟨30, "DU/2001/1198"⟩, ⟨45, "DU/2018/1914"⟩, ⟨45, "DU/1984/24"⟩, ⟨60, "DU/2003/717"⟩, ⟨62, "DU/2003/717"⟩, ⟨79, "DU/2019/1696"⟩, ⟨82, "DU/2019/1696"⟩, ⟨83, "DU/2019/1696"⟩, ⟨90, "DU/2023/1615"⟩, ⟨90, "DU/2023/1688"⟩, ⟨90, "DU/2023/1762"⟩, ⟨90, "DU/1989/163"⟩, ⟨93, "DU/1989/163"⟩, ⟨96, "DU/2003/717"⟩, ⟨112, "DU/2019/1696"⟩, ⟨119, "DU/2023/725"⟩, ⟨119, "DU/2001/733"⟩, ⟨125, "DU/2003/717"⟩, ⟨126, "DU/1989/163"⟩, ⟨127, "DU/1997/741"⟩, ⟨142, "DU/2023/1688"⟩, ⟨142, "DU/2023/1693"⟩, ⟨142, "DU/1997/741"⟩, ⟨142, "DU/2017/1529"⟩, ⟨152, "DU/2003/717"⟩, ⟨155, "DU/2009/1240"⟩, ⟨169, "DU/1983/173"⟩, ⟨183, "DU/1997/741"⟩, ⟨184, "DU/2017/1529"⟩, ⟨185, "DU/1997/741"⟩, ⟨188, "DU/2001/733"⟩, ⟨191, "DU/2001/733"⟩, ⟨200, "DU/2023/803"⟩, ⟨200, "DU/1960/168"⟩, ⟨201, "DU/2001/733"⟩, ⟨202, "DU/2003/717"⟩, ⟨204, "DU/1997/741"⟩, ⟨206, "DU/1997/741"⟩, ⟨213, "DU/2023/1615"⟩, ⟨213, "DU/2023/1890"⟩, ⟨213, "DU/2023/1933"⟩, ⟨213, "DU/1964/93"⟩, ⟨214, "DU/2023/1688"⟩, ⟨214, "DU/1994/388"⟩, ⟨219, "DU/2023/951"⟩, ⟨219, "DU/2023/1688"⟩, ⟨219, "DU/2023/1904"⟩, ⟨219, "DU/2003/1568"⟩, ⟨221, "DU/2003/1568"⟩, ⟨223, "DU/2023/1720"⟩, ⟨223, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/485"⟩, ⟨60, "DU/2023/977"⟩, ⟨79, "DU/2022/2240"⟩, ⟨90, "DU/2023/1752"⟩, ⟨127, "DU/2023/344"⟩, ⟨142, "DU/2023/1054"⟩, ⟨155, "DU/2023/1270"⟩, ⟨169, "DU/2020/164"⟩, ⟨200, "DU/2023/775"⟩, ⟨213, "DU/2023/1610"⟩, ⟨214, "DU/2021/1048"⟩, ⟨219, "DU/2022/840"⟩, ⟨223, "DU/2023/1605"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1777
