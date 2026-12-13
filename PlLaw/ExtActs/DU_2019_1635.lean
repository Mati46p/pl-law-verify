import PlLaw.Ext

/-! DU/2019/1635: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1635
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1990/179" => .obowiazujacy
  | "DU/1990/462" => .obowiazujacy
  | "DU/1991/400" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1994/36" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2018/138" => .obowiazujacy
  | "DU/2018/1669" => .obowiazujacy
  | "DU/2018/2399" => .obowiazujacy
  | "DU/2018/729" => .obowiazujacy
  | "DU/2018/730" => .obowiazujacy
  | "DU/2019/1091" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1427" => .uchylony
  | "DU/2019/147" => .uchylony
  | "DU/2019/1499" => .uchylony
  | "DU/2019/1556" => .obowiazujacy
  | "DU/2019/1608" => .obowiazujacy
  | "DU/2019/161" => .uchylony
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2019/235" => .obowiazujacy
  | "DU/2019/288" => .uchylony
  | "DU/2019/289" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/828" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/730"⟩, ⟨0, "DU/1994/214"⟩, ⟨11, "DU/2019/125"⟩, ⟨11, "DU/2019/1091"⟩, ⟨11, "DU/2019/1556"⟩, ⟨11, "DU/2019/1608"⟩, ⟨11, "DU/1990/179"⟩, ⟨22, "DU/2019/125"⟩, ⟨22, "DU/2019/235"⟩, ⟨22, "DU/2019/1091"⟩, ⟨22, "DU/2019/1608"⟩, ⟨22, "DU/1990/462"⟩, ⟨35, "DU/1991/400"⟩, ⟨39, "DU/2019/730"⟩, ⟨39, "DU/1994/36"⟩, ⟨43, "DU/2019/1608"⟩, ⟨43, "DU/2010/523"⟩, ⟨50, "DU/2019/1091"⟩, ⟨50, "DU/2018/138"⟩, ⟨62, "DU/2018/729"⟩, ⟨62, "DU/2018/1669"⟩, ⟨62, "DU/2018/2399"⟩, ⟨62, "DU/2019/125"⟩, ⟨62, "DU/2019/1091"⟩, ⟨69, "DU/2018/730"⟩, ⟨69, "DU/2019/303"⟩, ⟨69, "DU/2019/1622"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/288"⟩, ⟨11, "DU/2019/161"⟩, ⟨22, "DU/2019/147"⟩, ⟨35, "DU/2019/1499"⟩, ⟨39, "DU/2019/289"⟩, ⟨43, "DU/2019/1427"⟩, ⟨50, "DU/2019/828"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1635
