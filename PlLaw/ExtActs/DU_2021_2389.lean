import PlLaw.Ext

/-! DU/2021/2389: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_2389
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/721" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2005/1399" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/340" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2015/978" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | "DU/2021/2389" => .obowiazujacy
  | "DU/2021/679" => .obowiazujacy
  | "DU/2022/1233" => .uchylony
  | "DU/2022/2094" => .uchylony
  | "DU/2022/2309" => .uchylony
  | "DU/2022/840" => .uchylony
  | "DU/2023/1053" => .obowiazujacy
  | "DU/2023/1094" => .uchylony
  | "DU/2023/1193" => .obowiazujacy
  | "DU/2023/1270" => .uchylony
  | "DU/2023/1336" => .uchylony
  | "DU/2023/151" => .uchylony
  | "DU/2023/1605" => .uchylony
  | "DU/2023/1615" => .obowiazujacy
  | "DU/2023/162" => .uchylony
  | "DU/2023/1634" => .uchylony
  | "DU/2023/1688" => .obowiazujacy
  | "DU/2023/1692" => .obowiazujacy
  | "DU/2023/1705" => .obowiazujacy
  | "DU/2023/1720" => .obowiazujacy
  | "DU/2023/1723" => .obowiazujacy
  | "DU/2023/1752" => .uchylony
  | "DU/2023/1762" => .obowiazujacy
  | "DU/2023/1786" => .uchylony
  | "DU/2023/1860" => .obowiazujacy
  | "DU/2023/1890" => .obowiazujacy
  | "DU/2023/2029" => .obowiazujacy
  | "DU/2023/2110" => .uchylony
  | "DU/2023/344" => .uchylony
  | "DU/2023/572" => .obowiazujacy
  | "DU/2023/645" => .uchylony
  | "DU/2023/682" => .uchylony
  | "DU/2023/733" => .uchylony
  | "DU/2023/760" => .obowiazujacy
  | "DU/2023/775" => .uchylony
  | "DU/2023/803" => .obowiazujacy
  | "DU/2023/851" => .uchylony
  | "DU/2023/951" => .obowiazujacy
  | "DU/2023/977" => .uchylony
  | "DU/2023/979" => .uchylony
  | "DU/2024/18" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1053"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2021/2389"⟩, ⟨1, "DU/2023/1053"⟩, ⟨13, "DU/2021/679"⟩, ⟨13, "DU/1997/43"⟩, ⟨17, "DU/2023/1890"⟩, ⟨17, "DU/2023/2029"⟩, ⟨17, "DU/2003/721"⟩, ⟨18, "DU/1997/741"⟩, ⟨18, "DU/2003/717"⟩, ⟨20, "DU/2023/1720"⟩, ⟨20, "DU/2019/2019"⟩, ⟨25, "DU/1993/211"⟩, ⟨45, "DU/2009/1240"⟩, ⟨46, "DU/2009/1240"⟩, ⟨49, "DU/2009/1240"⟩, ⟨52, "DU/2023/572"⟩, ⟨52, "DU/2023/1688"⟩, ⟨52, "DU/1998/576"⟩, ⟨61, "DU/2023/1723"⟩, ⟨61, "DU/2023/1860"⟩, ⟨61, "DU/2015/978"⟩, ⟨67, "DU/1994/414"⟩, ⟨68, "DU/2008/1227"⟩, ⟨74, "DU/2024/18"⟩, ⟨74, "DU/2000/1037"⟩, ⟨102, "DU/1997/43"⟩, ⟨121, "DU/2008/1227"⟩, ⟨123, "DU/2023/1688"⟩, ⟨123, "DU/2023/1692"⟩, ⟨123, "DU/2005/1399"⟩, ⟨126, "DU/2023/951"⟩, ⟨126, "DU/2023/1688"⟩, ⟨126, "DU/2023/1904"⟩, ⟨126, "DU/2003/1568"⟩, ⟨130, "DU/2023/1688"⟩, ⟨130, "DU/2023/1890"⟩, ⟨130, "DU/2004/880"⟩, ⟨132, "DU/2002/1112"⟩, ⟨142, "DU/2023/1615"⟩, ⟨142, "DU/2023/1688"⟩, ⟨142, "DU/2023/1762"⟩, ⟨142, "DU/1989/163"⟩, ⟨142, "DU/2003/717"⟩, ⟨159, "DU/2023/1720"⟩, ⟨159, "DU/2023/2029"⟩, ⟨159, "DU/2003/789"⟩, ⟨160, "DU/2023/2029"⟩, ⟨160, "DU/2009/340"⟩, ⟨161, "DU/2023/1688"⟩, ⟨161, "DU/2010/675"⟩, ⟨162, "DU/2008/1227"⟩, ⟨164, "DU/2023/760"⟩, ⟨164, "DU/2023/1193"⟩, ⟨164, "DU/2023/1688"⟩, ⟨164, "DU/1985/60"⟩, ⟨165, "DU/1994/414"⟩, ⟨166, "DU/1997/741"⟩, ⟨168, "DU/2003/717"⟩, ⟨171, "DU/1994/414"⟩, ⟨174, "DU/2023/1705"⟩, ⟨174, "DU/2023/1860"⟩, ⟨174, "DU/2002/1270"⟩, ⟨179, "DU/2023/803"⟩, ⟨179, "DU/1960/168"⟩, ⟨180, "DU/1960/168"⟩, ⟨182, "DU/2008/1227"⟩, ⟨187, "DU/1997/741"⟩, ⟨189, "DU/1960/168"⟩, ⟨199, "DU/2009/1240"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2023/851"⟩, ⟨17, "DU/2023/162"⟩, ⟨18, "DU/2023/344"⟩, ⟨18, "DU/2023/977"⟩, ⟨20, "DU/2023/1605"⟩, ⟨25, "DU/2022/1233"⟩, ⟨45, "DU/2023/1270"⟩, ⟨52, "DU/2022/2094"⟩, ⟨61, "DU/2022/2309"⟩, ⟨67, "DU/2023/682"⟩, ⟨68, "DU/2023/1094"⟩, ⟨123, "DU/2023/151"⟩, ⟨126, "DU/2022/840"⟩, ⟨130, "DU/2023/1336"⟩, ⟨132, "DU/2023/2110"⟩, ⟨142, "DU/2023/1752"⟩, ⟨159, "DU/2023/1786"⟩, ⟨160, "DU/2023/979"⟩, ⟨161, "DU/2023/733"⟩, ⟨164, "DU/2023/645"⟩, ⟨174, "DU/2023/1634"⟩, ⟨179, "DU/2023/775"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_2389
