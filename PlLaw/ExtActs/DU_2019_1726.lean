import PlLaw.Ext

/-! DU/2019/1726: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1726
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/1995/433" => .obowiazujacy
  | "DU/1997/24" => .obowiazujacy
  | "DU/1998/1117" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2003/1750" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2011/1203" => .obowiazujacy
  | "DU/2014/1510" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2356" => .uchylony
  | "DU/2018/2387" => .uchylony
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2019/1091" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1373" => .uchylony
  | "DU/2019/1387" => .uchylony
  | "DU/2019/1394" => .obowiazujacy
  | "DU/2019/147" => .uchylony
  | "DU/2019/1499" => .uchylony
  | "DU/2019/1529" => .uchylony
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1569" => .uchylony
  | "DU/2019/1590" => .obowiazujacy
  | "DU/2019/1608" => .obowiazujacy
  | "DU/2019/161" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/1635" => .obowiazujacy
  | "DU/2019/1694" => .obowiazujacy
  | "DU/2019/235" => .obowiazujacy
  | "DU/2019/289" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/330" => .uchylony
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/828" => .uchylony
  | "DU/2019/917" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2011/1203"⟩, ⟨56, "DU/2019/125"⟩, ⟨56, "DU/2019/1091"⟩, ⟨56, "DU/2019/1556"⟩, ⟨56, "DU/2019/1608"⟩, ⟨56, "DU/2019/1635"⟩, ⟨56, "DU/1990/179"⟩, ⟨60, "DU/2019/125"⟩, ⟨60, "DU/2019/235"⟩, ⟨60, "DU/2019/1091"⟩, ⟨60, "DU/2019/1608"⟩, ⟨60, "DU/2019/1635"⟩, ⟨60, "DU/1990/462"⟩, ⟨67, "DU/1991/350"⟩, ⟨71, "DU/2019/1635"⟩, ⟨71, "DU/1991/400"⟩, ⟨78, "DU/2019/730"⟩, ⟨78, "DU/2019/1635"⟩, ⟨78, "DU/1994/36"⟩, ⟨79, "DU/1995/433"⟩, ⟨87, "DU/1997/24"⟩, ⟨88, "DU/1998/1117"⟩, ⟨89, "DU/2018/2245"⟩, ⟨89, "DU/2018/2399"⟩, ⟨89, "DU/2019/53"⟩, ⟨89, "DU/2019/125"⟩, ⟨89, "DU/2019/1091"⟩, ⟨89, "DU/2002/676"⟩, ⟨94, "DU/2019/730"⟩, ⟨102, "DU/2019/1394"⟩, ⟨102, "DU/2019/1590"⟩, ⟨102, "DU/2019/1694"⟩, ⟨102, "DU/2004/2135"⟩, ⟨119, "DU/2006/710"⟩, ⟨123, "DU/2019/1091"⟩, ⟨123, "DU/2019/1635"⟩, ⟨123, "DU/2018/138"⟩, ⟨127, "DU/2018/730"⟩, ⟨127, "DU/2019/303"⟩, ⟨127, "DU/2019/1622"⟩, ⟨127, "DU/2019/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1569"⟩, ⟨56, "DU/2019/161"⟩, ⟨60, "DU/2019/147"⟩, ⟨67, "DU/2019/1387"⟩, ⟨71, "DU/2019/1499"⟩, ⟨78, "DU/2019/289"⟩, ⟨79, "DU/2018/2356"⟩, ⟨87, "DU/2019/917"⟩, ⟨88, "DU/2014/1510"⟩, ⟨89, "DU/2018/2387"⟩, ⟨94, "DU/2019/330"⟩, ⟨94, "DU/2003/1750"⟩, ⟨102, "DU/2019/1373"⟩, ⟨119, "DU/2019/1529"⟩, ⟨123, "DU/2019/828"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1726
