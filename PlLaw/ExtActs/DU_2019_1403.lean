import PlLaw.Ext

/-! DU/2019/1403: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1403
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1996/622" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/639" => .obowiazujacy
  | "DU/2009/666" => .obowiazujacy
  | "DU/2013/21" => .obowiazujacy
  | "DU/2013/888" => .obowiazujacy
  | "DU/2015/1688" => .obowiazujacy
  | "DU/2017/2422" => .obowiazujacy
  | "DU/2018/1454" => .uchylony
  | "DU/2018/1466" => .uchylony
  | "DU/2018/1479" => .obowiazujacy
  | "DU/2018/1544" => .obowiazujacy
  | "DU/2018/1629" => .obowiazujacy
  | "DU/2018/1932" => .uchylony
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1396" => .uchylony
  | "DU/2019/521" => .uchylony
  | "DU/2019/542" => .uchylony
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/701" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/848" => .obowiazujacy
  | "DU/2019/934" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/730"⟩, ⟨0, "DU/2013/21"⟩, ⟨68, "DU/2018/1629"⟩, ⟨68, "DU/2019/730"⟩, ⟨68, "DU/1996/622"⟩, ⟨81, "DU/2001/627"⟩, ⟨85, "DU/2001/639"⟩, ⟨95, "DU/2009/666"⟩, ⟨110, "DU/2013/21"⟩, ⟨113, "DU/2013/888"⟩, ⟨138, "DU/2018/1479"⟩, ⟨138, "DU/2019/125"⟩, ⟨138, "DU/2015/1688"⟩, ⟨159, "DU/2017/2422"⟩, ⟨159, "DU/2018/1544"⟩, ⟨159, "DU/2019/60"⟩, ⟨165, "DU/2019/60"⟩, ⟨165, "DU/2019/848"⟩, ⟨165, "DU/2019/934"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/701"⟩, ⟨68, "DU/2018/1454"⟩, ⟨81, "DU/2019/1396"⟩, ⟨85, "DU/2018/1932"⟩, ⟨95, "DU/2019/521"⟩, ⟨113, "DU/2019/542"⟩, ⟨138, "DU/2018/1466"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1403
