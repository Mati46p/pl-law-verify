import PlLaw.Ext

/-! DU/2023/1906: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_1906
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/485" => .uchylony
  | "DU/2022/1969" => .uchylony
  | "DU/2022/2409" => .uchylony
  | "DU/2022/840" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1113" => .obowiazujacy
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1463" => .obowiazujacy
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1506" => .obowiazujacy
  | "DU/2023/1560" => .obowiazujacy
  | "DU/2023/1597" => .obowiazujacy
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1672" => .obowiazujacy
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1872" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/240" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/347" => .obowiazujacy
  | "DU/2023/641" => .obowiazujacy
  | "DU/2023/645" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/742" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2023/1088"⟩, ⟨7, "DU/2023/1234"⟩, ⟨7, "DU/2023/1672"⟩, ⟨7, "DU/2023/1872"⟩, ⟨7, "DU/2018/1668"⟩, ⟨14, "DU/2023/1615"⟩, ⟨14, "DU/2023/1688"⟩, ⟨14, "DU/2023/1762"⟩, ⟨14, "DU/1989/163"⟩, ⟨16, "DU/2023/1720"⟩, ⟨16, "DU/2019/2019"⟩, ⟨18, "DU/2019/2019"⟩, ⟨19, "DU/2023/1113"⟩, ⟨19, "DU/2023/1463"⟩, ⟨19, "DU/2023/1506"⟩, ⟨19, "DU/2023/1688"⟩, ⟨19, "DU/2023/1762"⟩, ⟨19, "DU/1997/741"⟩, ⟨21, "DU/1997/741"⟩, ⟨30, "DU/2008/1227"⟩, ⟨43, "DU/1994/414"⟩, ⟨45, "DU/1997/741"⟩, ⟨51, "DU/2023/1597"⟩, ⟨51, "DU/2023/1688"⟩, ⟨51, "DU/2023/1890"⟩, ⟨51, "DU/1997/741"⟩, ⟨51, "DU/2017/1566"⟩, ⟨53, "DU/2023/760"⟩, ⟨53, "DU/2023/1193"⟩, ⟨53, "DU/2023/1688"⟩, ⟨53, "DU/1985/60"⟩, ⟨54, "DU/2023/240"⟩, ⟨54, "DU/2023/347"⟩, ⟨54, "DU/2023/641"⟩, ⟨54, "DU/2023/1088"⟩, ⟨54, "DU/2023/1560"⟩, ⟨54, "DU/1991/400"⟩, ⟨56, "DU/2023/951"⟩, ⟨56, "DU/2023/1688"⟩, ⟨56, "DU/2023/1904"⟩, ⟨56, "DU/2003/1568"⟩, ⟨57, "DU/2023/1506"⟩, ⟨57, "DU/2023/1597"⟩, ⟨57, "DU/2023/1688"⟩, ⟨57, "DU/2023/1890"⟩, ⟨57, "DU/1989/163"⟩, ⟨75, "DU/1997/741"⟩, ⟨77, "DU/2003/717"⟩, ⟨85, "DU/2023/803"⟩, ⟨85, "DU/1960/168"⟩, ⟨86, "DU/1994/414"⟩, ⟨87, "DU/2023/28"⟩, ⟨87, "DU/2023/1688"⟩, ⟨87, "DU/2015/1777"⟩, ⟨110, "DU/1997/741"⟩, ⟨122, "DU/1960/168"⟩, ⟨124, "DU/2008/1227"⟩, ⟨125, "DU/2008/1227"⟩, ⟨127, "DU/2003/717"⟩, ⟨137, "DU/2023/1688"⟩, ⟨137, "DU/2023/1890"⟩, ⟨137, "DU/2004/880"⟩, ⟨142, "DU/2023/1688"⟩, ⟨142, "DU/1991/444"⟩, ⟨147, "DU/1994/414"⟩, ⟨152, "DU/2017/1566"⟩, ⟨153, "DU/2017/1566"⟩, ⟨159, "DU/2008/1227"⟩, ⟨186, "DU/1997/741"⟩, ⟨188, "DU/1994/414"⟩, ⟨200, "DU/1997/741"⟩, ⟨201, "DU/1997/741"⟩, ⟨219, "DU/2017/1566"⟩, ⟨222, "DU/1997/741"⟩, ⟨236, "DU/1995/78"⟩, ⟨238, "DU/1997/741"⟩, ⟨245, "DU/1960/168"⟩, ⟨247, "DU/1960/168"⟩, ⟨249, "DU/2023/1705"⟩, ⟨249, "DU/2023/1860"⟩, ⟨249, "DU/2002/1270"⟩, ⟨253, "DU/1960/168"⟩, ⟨254, "DU/1960/168"⟩, ⟨260, "DU/2023/1113"⟩, ⟨260, "DU/2023/1463"⟩, ⟨260, "DU/2023/1506"⟩, ⟨260, "DU/2023/1688"⟩, ⟨260, "DU/2023/1762"⟩, ⟨260, "DU/1997/741"⟩, ⟨263, "DU/2008/1227"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨7, "DU/2023/742"⟩, ⟨14, "DU/2023/1752"⟩, ⟨16, "DU/2023/1605"⟩, ⟨19, "DU/2023/344"⟩, ⟨30, "DU/2023/1094"⟩, ⟨43, "DU/2023/682"⟩, ⟨51, "DU/2022/2409"⟩, ⟨51, "DU/2023/1478"⟩, ⟨53, "DU/2023/645"⟩, ⟨54, "DU/2022/1969"⟩, ⟨56, "DU/2022/840"⟩, ⟨57, "DU/2023/977"⟩, ⟨85, "DU/2023/775"⟩, ⟨87, "DU/2021/485"⟩, ⟨137, "DU/2023/1336"⟩, ⟨142, "DU/2023/1356"⟩, ⟨249, "DU/2023/1634"⟩, ⟨260, "DU/2023/344"⟩, ⟨263, "DU/2023/1094"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_1906
