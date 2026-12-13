import PlLaw.Ext

/-! DU/2019/1524: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_1524
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2016/961" => .obowiazujacy
  | "DU/2018/1945" => .uchylony
  | "DU/2018/2245" => .obowiazujacy
  | "DU/2018/2389" => .uchylony
  | "DU/2019/1009" => .obowiazujacy
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1435" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1517" => .obowiazujacy
  | "DU/2019/1520" => .obowiazujacy
  | "DU/2019/235" => .obowiazujacy
  | "DU/2019/42" => .obowiazujacy
  | "DU/2019/60" => .obowiazujacy
  | "DU/2019/654" => .uchylony
  | "DU/2019/730" => .obowiazujacy
  | "DU/2019/755" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/2245"⟩, ⟨0, "DU/2019/42"⟩, ⟨0, "DU/2019/60"⟩, ⟨0, "DU/2019/730"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2015/478"⟩, ⟨126, "DU/2019/1309"⟩, ⟨126, "DU/1994/414"⟩, ⟨129, "DU/2019/730"⟩, ⟨129, "DU/2019/1435"⟩, ⟨129, "DU/2019/1495"⟩, ⟨129, "DU/2019/1517"⟩, ⟨129, "DU/2019/1520"⟩, ⟨129, "DU/1997/348"⟩, ⟨152, "DU/2019/60"⟩, ⟨152, "DU/2019/235"⟩, ⟨152, "DU/2019/730"⟩, ⟨152, "DU/2019/1009"⟩, ⟨152, "DU/2003/717"⟩, ⟨155, "DU/2016/961"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2389"⟩, ⟨126, "DU/2019/1186"⟩, ⟨129, "DU/2019/755"⟩, ⟨152, "DU/2018/1945"⟩, ⟨155, "DU/2019/654"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_1524
