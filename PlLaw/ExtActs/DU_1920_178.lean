import PlLaw.Ext

/-! DU/1920/178: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1920_178
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1920/178" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2003/592" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1892" => .uchylony
  | "DU/2016/1061" => .uchylony
  | "DU/2016/1896" => .uchylony
  | "DU/2016/1948" => .obowiazujacy
  | "DU/2016/1990" => .uchylony
  | "DU/2016/2052" => .uchylony
  | "DU/2016/2066" => .obowiazujacy
  | "DU/2016/2175" => .obowiazujacy
  | "DU/2016/2260" => .obowiazujacy
  | "DU/2017/1523" => .uchylony
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2017/1543" => .obowiazujacy
  | "DU/2017/1577" => .uchylony
  | "DU/2017/60" => .obowiazujacy
  | "DU/2017/624" => .obowiazujacy
  | "DU/2017/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/2175"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/1920/178"⟩, ⟨1, "DU/2016/2175"⟩, ⟨11, "DU/2000/1037"⟩, ⟨13, "DU/2017/1529"⟩, ⟨13, "DU/1994/388"⟩, ⟨22, "DU/2016/1948"⟩, ⟨22, "DU/2016/2066"⟩, ⟨22, "DU/2017/60"⟩, ⟨22, "DU/2017/858"⟩, ⟨22, "DU/2017/1543"⟩, ⟨22, "DU/2013/1650"⟩, ⟨35, "DU/2016/2260"⟩, ⟨35, "DU/2017/60"⟩, ⟨35, "DU/2017/624"⟩, ⟨35, "DU/2003/592"⟩, ⟨78, "DU/2000/1037"⟩, ⟨83, "DU/2004/1546"⟩, ⟨87, "DU/1994/388"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/1523"⟩, ⟨0, "DU/2016/1061"⟩, ⟨11, "DU/2017/1577"⟩, ⟨13, "DU/2015/1892"⟩, ⟨22, "DU/2016/1990"⟩, ⟨35, "DU/2016/2052"⟩, ⟨83, "DU/2016/1896"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1920_178
