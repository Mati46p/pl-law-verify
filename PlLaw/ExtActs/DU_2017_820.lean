import PlLaw.Ext

/-! DU/2017/820: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_820
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/44" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2011/981" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/820" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/1644" => .uchylony
  | "DU/2021/485" => .uchylony
  | "DU/2022/840" => .uchylony
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/1336" => .uchylony
  | "DU/2023/1356" => .uchylony
  | "DU/2023/1478" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1786" => .uchylony
  | "DU/2023/1796" => .obowiazujacy
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/1933" => .obowiazujacy
  | "DU/2023/1963" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/28" => .obowiazujacy
  | "DU/2023/344" => .uchylony
  | "DU/2023/633" => .uchylony
  | "DU/2023/645" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/960" => .uchylony
  | "DU/2023/977" => .uchylony
  | "DU/2024/82" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1688"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2017/820"⟩, ⟨1, "DU/2023/1688"⟩, ⟨21, "DU/2023/1615"⟩, ⟨21, "DU/2023/1688"⟩, ⟨21, "DU/2023/1762"⟩, ⟨21, "DU/1989/163"⟩, ⟨22, "DU/2023/1720"⟩, ⟨22, "DU/2019/2019"⟩, ⟨23, "DU/1997/741"⟩, ⟨25, "DU/1997/741"⟩, ⟨40, "DU/1994/414"⟩, ⟨45, "DU/2008/1227"⟩, ⟨46, "DU/2008/1227"⟩, ⟨47, "DU/1997/741"⟩, ⟨55, "DU/2023/1688"⟩, ⟨55, "DU/2023/2029"⟩, ⟨55, "DU/2011/981"⟩, ⟨60, "DU/2023/1688"⟩, ⟨60, "DU/2023/2029"⟩, ⟨60, "DU/1991/131"⟩, ⟨61, "DU/2024/82"⟩, ⟨61, "DU/2023/1688"⟩, ⟨61, "DU/2023/1890"⟩, ⟨61, "DU/2023/1963"⟩, ⟨61, "DU/2023/2029"⟩, ⟨61, "DU/1995/78"⟩, ⟨61, "DU/2017/1566"⟩, ⟨64, "DU/2023/951"⟩, ⟨64, "DU/2023/1688"⟩, ⟨64, "DU/2023/1904"⟩, ⟨64, "DU/2003/1568"⟩, ⟨65, "DU/2023/760"⟩, ⟨65, "DU/2023/1193"⟩, ⟨65, "DU/2023/1688"⟩, ⟨65, "DU/1985/60"⟩, ⟨66, "DU/2023/1720"⟩, ⟨66, "DU/2023/2029"⟩, ⟨66, "DU/2003/789"⟩, ⟨68, "DU/2023/1796"⟩, ⟨68, "DU/1997/44"⟩, ⟨69, "DU/1989/163"⟩, ⟨75, "DU/2023/803"⟩, ⟨75, "DU/1960/168"⟩, ⟨90, "DU/2003/717"⟩, ⟨99, "DU/1960/168"⟩, ⟨100, "DU/1994/414"⟩, ⟨101, "DU/2023/28"⟩, ⟨101, "DU/2023/1688"⟩, ⟨101, "DU/2015/1777"⟩, ⟨125, "DU/1997/741"⟩, ⟨135, "DU/2008/1227"⟩, ⟨136, "DU/2008/1227"⟩, ⟨138, "DU/2003/717"⟩, ⟨148, "DU/2023/1688"⟩, ⟨148, "DU/2023/1890"⟩, ⟨148, "DU/2004/880"⟩, ⟨157, "DU/2017/1566"⟩, ⟨159, "DU/2017/1566"⟩, ⟨160, "DU/2017/1566"⟩, ⟨168, "DU/2008/1227"⟩, ⟨170, "DU/1960/168"⟩, ⟨180, "DU/2008/1227"⟩, ⟨181, "DU/1960/168"⟩, ⟨195, "DU/1997/741"⟩, ⟨196, "DU/1997/44"⟩, ⟨215, "DU/1997/741"⟩, ⟨218, "DU/1997/741"⟩, ⟨223, "DU/2017/1566"⟩, ⟨226, "DU/2023/1688"⟩, ⟨226, "DU/2023/1933"⟩, ⟨226, "DU/1991/444"⟩, ⟨231, "DU/1997/741"⟩, ⟨235, "DU/2019/2019"⟩, ⟨240, "DU/1960/168"⟩, ⟨242, "DU/1960/168"⟩, ⟨244, "DU/2023/1705"⟩, ⟨244, "DU/2023/1860"⟩, ⟨244, "DU/2002/1270"⟩, ⟨248, "DU/1960/168"⟩, ⟨249, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/1644"⟩, ⟨21, "DU/2023/1752"⟩, ⟨22, "DU/2023/1605"⟩, ⟨23, "DU/2023/344"⟩, ⟨40, "DU/2023/682"⟩, ⟨45, "DU/2023/1094"⟩, ⟨55, "DU/2023/633"⟩, ⟨60, "DU/2023/960"⟩, ⟨61, "DU/2023/1478"⟩, ⟨64, "DU/2022/840"⟩, ⟨65, "DU/2023/645"⟩, ⟨66, "DU/2023/1786"⟩, ⟨69, "DU/2023/977"⟩, ⟨75, "DU/2023/775"⟩, ⟨101, "DU/2021/485"⟩, ⟨148, "DU/2023/1336"⟩, ⟨226, "DU/2023/1356"⟩, ⟨244, "DU/2023/1634"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_820
