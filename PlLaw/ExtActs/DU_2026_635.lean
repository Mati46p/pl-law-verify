import PlLaw.Ext

/-! DU/2026/635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2026_635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/266" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/484" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2006/61" => .obowiazujacy
  | "DU/2008/1459" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2015/1925" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2018/2161" => .obowiazujacy
  | "DU/2019/1901" => .obowiazujacy
  | "DU/2019/823" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2020/568" => .obowiazujacy
  | "DU/2021/2133" => .obowiazujacy
  | "DU/2022/583" => .obowiazujacy
  | "DU/2022/655" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/1240"⟩, ⟨18, "DU/1991/266"⟩, ⟨18, "DU/2009/1240"⟩, ⟨19, "DU/1994/627"⟩, ⟨25, "DU/1997/484"⟩, ⟨28, "DU/2001/627"⟩, ⟨31, "DU/2002/1922"⟩, ⟨36, "DU/2006/61"⟩, ⟨43, "DU/2008/1459"⟩, ⟨50, "DU/2015/1925"⟩, ⟨54, "DU/2018/1668"⟩, ⟨67, "DU/2018/2161"⟩, ⟨73, "DU/2019/823"⟩, ⟨76, "DU/2019/1901"⟩, ⟨86, "DU/2020/374"⟩, ⟨90, "DU/2020/568"⟩, ⟨98, "DU/2021/2133"⟩, ⟨101, "DU/2022/655"⟩, ⟨104, "DU/2022/583"⟩, ⟨122, "DU/1991/266"⟩, ⟨122, "DU/1997/484"⟩, ⟨122, "DU/2006/61"⟩, ⟨122, "DU/2018/1668"⟩, ⟨122, "DU/2019/1901"⟩, ⟨122, "DU/2020/568"⟩, ⟨122, "DU/2021/2133"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2026_635
