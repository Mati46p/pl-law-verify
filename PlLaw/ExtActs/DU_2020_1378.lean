import PlLaw.Ext

/-! DU/2020/1378: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2020_1378
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1990/95" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1998/576" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2003/789" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2009/700" => .obowiazujacy
  | "DU/2010/675" => .obowiazujacy
  | "DU/2011/13" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | "DU/2017/730" => .obowiazujacy
  | "DU/2018/1089" => .obowiazujacy
  | "DU/2019/630" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2006/1658"⟩, ⟨94, "DU/1990/95"⟩, ⟨95, "DU/1991/131"⟩, ⟨102, "DU/1997/348"⟩, ⟨103, "DU/1998/576"⟩, ⟨105, "DU/2006/1658"⟩, ⟨114, "DU/2001/627"⟩, ⟨117, "DU/2002/1112"⟩, ⟨123, "DU/2003/717"⟩, ⟨126, "DU/2006/1658"⟩, ⟨163, "DU/2003/789"⟩, ⟨163, "DU/2003/717"⟩, ⟨164, "DU/2003/1568"⟩, ⟨171, "DU/2004/880"⟩, ⟨171, "DU/2001/627"⟩, ⟨172, "DU/2008/1227"⟩, ⟨175, "DU/2009/700"⟩, ⟨176, "DU/2010/675"⟩, ⟨177, "DU/2011/13"⟩, ⟨178, "DU/2016/961"⟩, ⟨179, "DU/2017/59"⟩, ⟨180, "DU/2017/730"⟩, ⟨185, "DU/2017/1566"⟩, ⟨190, "DU/2018/1089"⟩, ⟨195, "DU/2019/630"⟩, ⟨195, "DU/1991/131"⟩, ⟨224, "DU/1990/95"⟩, ⟨224, "DU/1998/576"⟩, ⟨224, "DU/2003/789"⟩, ⟨224, "DU/2009/700"⟩, ⟨224, "DU/2011/13"⟩, ⟨224, "DU/2017/730"⟩, ⟨224, "DU/2019/630"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨121, "DU/1967/220"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2020_1378
