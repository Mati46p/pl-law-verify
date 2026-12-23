import PlLaw.Ext

/-! DU/2019/1091: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1091
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2006/710" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2018/1313" => .uchylony
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1516" => .uchylony
  | "DU/2018/1542" => .uchylony
  | "DU/2018/1592" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/1987" => .uchylony
  | "DU/2018/2104" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2387" => .uchylony
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2018/475" => .uchylony
  | "DU/2018/729" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/147" => .uchylony
  | "DU/2019/150" => .obowiazujacy
  | "DU/2019/161" => .uchylony
  | "DU/2019/235" => .obowiazujacy
  | "DU/2019/53" => .obowiazujacy
  | "DU/2019/679" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/828" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/125"⟩, ⟨0, "DU/1990/179"⟩, ⟨13, "DU/2019/125"⟩, ⟨13, "DU/2019/235"⟩, ⟨13, "DU/1990/462"⟩, ⟨16, "DU/2018/1592"⟩, ⟨16, "DU/2018/1669"⟩, ⟨16, "DU/2019/730"⟩, ⟨16, "DU/1991/400"⟩, ⟨19, "DU/2018/2245"⟩, ⟨19, "DU/2018/2399"⟩, ⟨19, "DU/2019/53"⟩, ⟨19, "DU/2019/125"⟩, ⟨19, "DU/2002/676"⟩, ⟨22, "DU/2018/2399"⟩, ⟨22, "DU/2019/53"⟩, ⟨22, "DU/2019/125"⟩, ⟨22, "DU/2006/708"⟩, ⟨29, "DU/2018/1669"⟩, ⟨29, "DU/2006/710"⟩, ⟨38, "DU/2018/1669"⟩, ⟨38, "DU/2018/2245"⟩, ⟨38, "DU/2018/2399"⟩, ⟨38, "DU/2019/125"⟩, ⟨38, "DU/2010/523"⟩, ⟨50, "DU/2018/138"⟩, ⟨60, "DU/2018/729"⟩, ⟨60, "DU/2018/1669"⟩, ⟨60, "DU/2018/2399"⟩, ⟨60, "DU/2019/125"⟩, ⟨67, "DU/2019/53"⟩, ⟨68, "DU/2018/2399"⟩, ⟨72, "DU/2018/2399"⟩, ⟨72, "DU/2019/150"⟩, ⟨72, "DU/2019/679"⟩, ⟨72, "DU/1997/555"⟩, ⟨72, "DU/2001/1148"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/161"⟩, ⟨13, "DU/2019/147"⟩, ⟨16, "DU/2018/1313"⟩, ⟨19, "DU/2018/2387"⟩, ⟨22, "DU/2018/2104"⟩, ⟨29, "DU/2018/1516"⟩, ⟨38, "DU/2018/1542"⟩, ⟨50, "DU/2019/828"⟩, ⟨72, "DU/2018/1987"⟩, ⟨72, "DU/2018/475"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1091
