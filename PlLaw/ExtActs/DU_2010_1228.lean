import PlLaw.Ext

/-! DU/2010/1228: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2010_1228
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1989/163" => .obowiazujacy
  | "DU/1995/59" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2015/21" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/749" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2024/1221" => .obowiazujacy
  | "DU/2024/1222" => .obowiazujacy
  | "DU/2025/820" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨32, "DU/2002/1204"⟩, ⟨39, "DU/2018/646"⟩, ⟨46, "DU/1960/168"⟩, ⟨59, "DU/2015/21"⟩, ⟨59, "DU/1997/555"⟩, ⟨94, "DU/1998/1016"⟩, ⟨95, "DU/2006/1592"⟩, ⟨96, "DU/2016/749"⟩, ⟨145, "DU/1995/59"⟩, ⟨229, "DU/2011/1039"⟩, ⟨266, "DU/2025/820"⟩, ⟨310, "DU/1997/555"⟩, ⟨311, "DU/1997/939"⟩, ⟨311, "DU/1997/926"⟩, ⟨311, "DU/2016/1947"⟩, ⟨613, "DU/2024/1221"⟩, ⟨637, "DU/2011/1039"⟩, ⟨711, "DU/2011/1039"⟩, ⟨814, "DU/1996/491"⟩, ⟨820, "DU/1983/173"⟩, ⟨858, "DU/2010/1228"⟩, ⟨895, "DU/2006/1592"⟩, ⟨896, "DU/2010/1228"⟩, ⟨901, "DU/2024/1222"⟩, ⟨903, "DU/1983/173"⟩, ⟨904, "DU/1989/163"⟩, ⟨907, "DU/2018/1000"⟩, ⟨907, "DU/2019/125"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨857, "DU/1999/95"⟩, ⟨858, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2010_1228
