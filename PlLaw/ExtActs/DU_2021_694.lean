import PlLaw.Ext

/-! DU/2021/694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/2126" => .obowiazujacy
  | "DU/2019/1835" => .obowiazujacy
  | "DU/2019/2277" => .uchylony
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/1325" => .uchylony
  | "DU/2020/1398" => .uchylony
  | "DU/2020/1423" => .obowiazujacy
  | "DU/2020/1492" => .obowiazujacy
  | "DU/2020/1546" => .uchylony
  | "DU/2020/1565" => .obowiazujacy
  | "DU/2020/1747" => .obowiazujacy
  | "DU/2020/1842" => .uchylony
  | "DU/2020/1845" => .uchylony
  | "DU/2020/2023" => .obowiazujacy
  | "DU/2020/2122" => .obowiazujacy
  | "DU/2020/2123" => .obowiazujacy
  | "DU/2020/2320" => .obowiazujacy
  | "DU/2020/2369" => .obowiazujacy
  | "DU/2020/2419" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/722" => .uchylony
  | "DU/2021/133" => .uchylony
  | "DU/2021/183" => .uchylony
  | "DU/2021/255" => .obowiazujacy
  | "DU/2021/38" => .uchylony
  | "DU/2021/408" => .uchylony
  | "DU/2021/41" => .obowiazujacy
  | "DU/2021/422" => .uchylony
  | "DU/2021/450" => .uchylony
  | "DU/2021/464" => .obowiazujacy
  | "DU/2021/650" => .uchylony
  | "DU/2021/685" => .uchylony
  | "DU/2021/72" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2020/1747"⟩, ⟨0, "DU/2020/2320"⟩, ⟨0, "DU/2020/2419"⟩, ⟨0, "DU/2021/72"⟩, ⟨0, "DU/2021/255"⟩, ⟨0, "DU/2009/11"⟩, ⟨122, "DU/2020/1492"⟩, ⟨122, "DU/2021/41"⟩, ⟨122, "DU/1982/230"⟩, ⟨133, "DU/2021/463"⟩, ⟨133, "DU/1997/602"⟩, ⟨136, "DU/2020/1423"⟩, ⟨136, "DU/2020/2122"⟩, ⟨136, "DU/2020/2123"⟩, ⟨136, "DU/2020/2320"⟩, ⟨136, "DU/2021/72"⟩, ⟨136, "DU/1997/926"⟩, ⟨139, "DU/1999/930"⟩, ⟨161, "DU/2004/535"⟩, ⟨162, "DU/2004/2135"⟩, ⟨163, "DU/2006/1200"⟩, ⟨171, "DU/2020/1565"⟩, ⟨171, "DU/2020/2023"⟩, ⟨171, "DU/2020/2369"⟩, ⟨171, "DU/2021/72"⟩, ⟨171, "DU/2006/1635"⟩, ⟨172, "DU/2015/222"⟩, ⟨173, "DU/2015/1916"⟩, ⟨178, "DU/2021/464"⟩, ⟨178, "DU/2016/1947"⟩, ⟨179, "DU/2017/708"⟩, ⟨180, "DU/2018/2126"⟩, ⟨180, "DU/2019/1835"⟩, ⟨183, "DU/2020/374"⟩, ⟨192, "DU/2020/1106"⟩, ⟨192, "DU/2020/2123"⟩, ⟨195, "DU/2021/255"⟩, ⟨254, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2020/722"⟩, ⟨122, "DU/2019/2277"⟩, ⟨133, "DU/2021/450"⟩, ⟨136, "DU/2020/1325"⟩, ⟨139, "DU/2021/408"⟩, ⟨160, "DU/2021/38"⟩, ⟨160, "DU/2003/1966"⟩, ⟨161, "DU/2021/685"⟩, ⟨162, "DU/2020/1398"⟩, ⟨163, "DU/2021/133"⟩, ⟨171, "DU/2020/1546"⟩, ⟨172, "DU/2021/650"⟩, ⟨173, "DU/2021/183"⟩, ⟨178, "DU/2021/422"⟩, ⟨183, "DU/2020/1842"⟩, ⟨254, "DU/2020/1845"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_694
