import PlLaw.Ext

/-! DU/2011/168: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_168
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/291" => .uchylony
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/956" => .uchylony
  | "DU/2006/64" => .uchylony
  | "DU/2007/125" => .obowiazujacy
  | "DU/2011/168" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2021/678" => .uchylony
  | "DU/2022/1688" => .uchylony
  | "DU/2022/1933" => .obowiazujacy
  | "DU/2022/2185" => .obowiazujacy
  | "DU/2022/2254" => .obowiazujacy
  | "DU/2022/2651" => .uchylony
  | "DU/2022/883" => .obowiazujacy
  | "DU/2022/896" => .uchylony
  | "DU/2023/1088" => .obowiazujacy
  | "DU/2023/1234" => .obowiazujacy
  | "DU/2023/1273" => .obowiazujacy
  | "DU/2023/1590" => .uchylony
  | "DU/2023/1598" => .obowiazujacy
  | "DU/2023/177" => .obowiazujacy
  | "DU/2023/412" => .obowiazujacy
  | "DU/2023/475" => .uchylony
  | "DU/2023/571" => .uchylony
  | "DU/2023/588" => .obowiazujacy
  | "DU/2023/742" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2023/1273"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2011/168"⟩, ⟨1, "DU/2023/1273"⟩, ⟨20, "DU/1960/168"⟩, ⟨24, "DU/2023/1273"⟩, ⟨24, "DU/2015/222"⟩, ⟨28, "DU/2022/2185"⟩, ⟨28, "DU/2022/2254"⟩, ⟨28, "DU/2023/177"⟩, ⟨28, "DU/2023/412"⟩, ⟨28, "DU/2023/588"⟩, ⟨28, "DU/2001/44"⟩, ⟨55, "DU/2023/1088"⟩, ⟨55, "DU/2023/1234"⟩, ⟨55, "DU/2018/1668"⟩, ⟨77, "DU/2022/883"⟩, ⟨77, "DU/1985/91"⟩, ⟨78, "DU/2018/1668"⟩, ⟨96, "DU/1960/168"⟩, ⟨172, "DU/2022/1933"⟩, ⟨172, "DU/2022/2042"⟩, ⟨172, "DU/2012/1529"⟩, ⟨172, "DU/1960/168"⟩, ⟨246, "DU/1960/168"⟩, ⟨379, "DU/1985/91"⟩, ⟨418, "DU/2023/1598"⟩, ⟨418, "DU/2004/622"⟩, ⟨420, "DU/2003/873"⟩, ⟨478, "DU/1997/926"⟩, ⟨498, "DU/2007/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2021/678"⟩, ⟨24, "DU/2023/475"⟩, ⟨28, "DU/2022/1688"⟩, ⟨55, "DU/2023/742"⟩, ⟨172, "DU/2022/896"⟩, ⟨418, "DU/2023/1590"⟩, ⟨420, "DU/2023/571"⟩, ⟨478, "DU/2022/2651"⟩, ⟨498, "DU/2004/291"⟩, ⟨498, "DU/2004/956"⟩, ⟨498, "DU/2006/64"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_168
