import PlLaw.Ext

/-! DU/2022/872: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_872
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/147" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/940" => .obowiazujacy
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/594" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1379" => .obowiazujacy
  | "DU/2015/238" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2016/68" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | "DU/2017/819" => .obowiazujacy
  | "DU/2019/1821" => .uchylony
  | "DU/2019/1836" => .uchylony
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2019/2204" => .uchylony
  | "DU/2020/1027" => .uchylony
  | "DU/2020/1228" => .uchylony
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2021/1128" => .uchylony
  | "DU/2021/1129" => .uchylony
  | "DU/2021/1177" => .obowiazujacy
  | "DU/2021/1595" => .obowiazujacy
  | "DU/2021/1598" => .obowiazujacy
  | "DU/2021/1800" => .uchylony
  | "DU/2021/1933" => .uchylony
  | "DU/2021/1978" => .obowiazujacy
  | "DU/2021/1983" => .uchylony
  | "DU/2021/2054" => .obowiazujacy
  | "DU/2021/2071" => .obowiazujacy
  | "DU/2021/2140" => .obowiazujacy
  | "DU/2021/2180" => .uchylony
  | "DU/2021/2269" => .obowiazujacy
  | "DU/2021/2439" => .uchylony
  | "DU/2021/2447" => .obowiazujacy
  | "DU/2021/605" => .uchylony
  | "DU/2022/100" => .uchylony
  | "DU/2022/25" => .obowiazujacy
  | "DU/2022/454" => .uchylony
  | "DU/2022/456" => .uchylony
  | "DU/2022/581" => .uchylony
  | "DU/2022/660" => .uchylony
  | "DU/2022/793" => .uchylony
  | "DU/2022/807" => .obowiazujacy
  | "DU/2022/830" => .obowiazujacy
  | "DU/2022/861" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1997/940"⟩, ⟨45, "DU/2021/1177"⟩, ⟨45, "DU/2021/1978"⟩, ⟨45, "DU/1982/147"⟩, ⟨46, "DU/1991/350"⟩, ⟨47, "DU/1992/86"⟩, ⟨55, "DU/2021/2447"⟩, ⟨55, "DU/2022/830"⟩, ⟨55, "DU/1997/939"⟩, ⟨66, "DU/2000/1252"⟩, ⟨73, "DU/2003/535"⟩, ⟨80, "DU/2003/594"⟩, ⟨81, "DU/2021/1595"⟩, ⟨81, "DU/2021/2140"⟩, ⟨81, "DU/2004/1546"⟩, ⟨84, "DU/2005/1538"⟩, ⟨85, "DU/2021/2140"⟩, ⟨85, "DU/2005/1539"⟩, ⟨150, "DU/2006/1119"⟩, ⟨157, "DU/2021/2071"⟩, ⟨157, "DU/2022/241"⟩, ⟨157, "DU/2007/1379"⟩, ⟨164, "DU/2015/238"⟩, ⟨167, "DU/2016/68"⟩, ⟨168, "DU/2016/996"⟩, ⟨252, "DU/2022/807"⟩, ⟨252, "DU/2016/2261"⟩, ⟨253, "DU/2022/807"⟩, ⟨253, "DU/2016/2259"⟩, ⟨256, "DU/2020/2320"⟩, ⟨256, "DU/2017/819"⟩, ⟨257, "DU/2021/1598"⟩, ⟨257, "DU/2021/2054"⟩, ⟨257, "DU/2021/2269"⟩, ⟨257, "DU/2022/25"⟩, ⟨257, "DU/2019/2019"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2022/581"⟩, ⟨45, "DU/2019/2204"⟩, ⟨46, "DU/2021/1128"⟩, ⟨47, "DU/2021/1800"⟩, ⟨55, "DU/2021/2439"⟩, ⟨66, "DU/2022/456"⟩, ⟨73, "DU/2020/1228"⟩, ⟨80, "DU/2022/100"⟩, ⟨81, "DU/2021/605"⟩, ⟨84, "DU/2022/861"⟩, ⟨85, "DU/2021/1983"⟩, ⟨150, "DU/2022/660"⟩, ⟨157, "DU/2019/1821"⟩, ⟨164, "DU/2022/454"⟩, ⟨167, "DU/2019/1836"⟩, ⟨168, "DU/2022/793"⟩, ⟨252, "DU/2021/2180"⟩, ⟨253, "DU/2021/1933"⟩, ⟨256, "DU/2020/1027"⟩, ⟨257, "DU/2021/1129"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_872
