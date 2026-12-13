import PlLaw.Ext

/-! DU/2019/1553: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1553
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1398" => .obowiazujacy
  | "DU/2018/1954" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2354" => .obowiazujacy
  | "DU/2019/1018" => .obowiazujacy
  | "DU/2019/1030" => .obowiazujacy
  | "DU/2019/1043" => .obowiazujacy
  | "DU/2019/1438" => .uchylony
  | "DU/2019/1469" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/300" => .uchylony
  | "DU/2019/303" => .obowiazujacy
  | "DU/2019/643" => .obowiazujacy
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/785" => .uchylony
  | "DU/2019/900" => .uchylony
  | "DU/2019/924" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2019/1501"⟩, ⟨0, "DU/1966/151"⟩, ⟨70, "DU/2019/924"⟩, ⟨70, "DU/2019/1018"⟩, ⟨70, "DU/2019/1495"⟩, ⟨70, "DU/2019/1520"⟩, ⟨70, "DU/1997/926"⟩, ⟨71, "DU/2019/303"⟩, ⟨71, "DU/2019/730"⟩, ⟨71, "DU/2019/1495"⟩, ⟨71, "DU/1998/887"⟩, ⟨74, "DU/2018/2245"⟩, ⟨74, "DU/2018/2354"⟩, ⟨74, "DU/2019/643"⟩, ⟨74, "DU/2019/730"⟩, ⟨74, "DU/2019/1030"⟩, ⟨75, "DU/2019/1043"⟩, ⟨75, "DU/2019/1469"⟩, ⟨75, "DU/2005/1398"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2019/1438"⟩, ⟨70, "DU/2019/900"⟩, ⟨71, "DU/2019/300"⟩, ⟨74, "DU/2018/1954"⟩, ⟨74, "DU/2004/1800"⟩, ⟨75, "DU/2019/785"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1553
