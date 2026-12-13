import PlLaw.Ext

/-! DU/2019/2170: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2019_2170
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1985/91" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2003/717" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1227" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2018/1259" => .uchylony
  | "DU/2018/1945" => .uchylony
  | "DU/2018/2081" => .uchylony
  | "DU/2018/2268" => .uchylony
  | "DU/2019/1186" => .uchylony
  | "DU/2019/1248" => .obowiazujacy
  | "DU/2019/125" => .obowiazujacy
  | "DU/2019/1495" => .obowiazujacy
  | "DU/2019/1501" => .obowiazujacy
  | "DU/2019/1568" => .uchylony
  | "DU/2019/1696" => .obowiazujacy
  | "DU/2019/1901" => .obowiazujacy
  | "DU/2019/2168" => .uchylony
  | "DU/2019/534" => .obowiazujacy
  | "DU/2019/945" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/125"⟩, ⟨0, "DU/2019/534"⟩, ⟨0, "DU/2019/1495"⟩, ⟨0, "DU/2017/1566"⟩, ⟨200, "DU/1994/414"⟩, ⟨208, "DU/2019/1248"⟩, ⟨208, "DU/2019/1696"⟩, ⟨208, "DU/1997/943"⟩, ⟨211, "DU/2019/1901"⟩, ⟨211, "DU/2001/43"⟩, ⟨218, "DU/2019/1495"⟩, ⟨218, "DU/2019/1501"⟩, ⟨218, "DU/2007/1033"⟩, ⟨223, "DU/2008/1227"⟩, ⟨224, "DU/1985/91"⟩, ⟨232, "DU/2003/717"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/2268"⟩, ⟨200, "DU/2019/1186"⟩, ⟨208, "DU/2019/945"⟩, ⟨211, "DU/2019/1568"⟩, ⟨218, "DU/2018/1259"⟩, ⟨223, "DU/2018/2081"⟩, ⟨224, "DU/2019/2168"⟩, ⟨232, "DU/2018/1945"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2019_2170
