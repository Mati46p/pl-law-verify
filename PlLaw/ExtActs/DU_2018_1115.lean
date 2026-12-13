import PlLaw.Ext

/-! DU/2018/1115: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1115
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2006/1410" => .obowiazujacy
  | "DU/2009/417" => .obowiazujacy
  | "DU/2011/1240" => .obowiazujacy
  | "DU/2011/1241" => .obowiazujacy
  | "DU/2013/1635" => .obowiazujacy
  | "DU/2013/7" => .obowiazujacy
  | "DU/2016/656" => .uchylony
  | "DU/2017/1318" => .uchylony
  | "DU/2017/1524" => .obowiazujacy
  | "DU/2017/1566" => .obowiazujacy
  | "DU/2017/1938" => .uchylony
  | "DU/2017/2183" => .uchylony
  | "DU/2017/2195" => .uchylony
  | "DU/2018/650" => .obowiazujacy
  | "DU/2018/867" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2018/650"⟩, ⟨0, "DU/2006/1410"⟩, ⟨109, "DU/2004/2135"⟩, ⟨118, "DU/2017/1524"⟩, ⟨118, "DU/2009/417"⟩, ⟨119, "DU/2017/1566"⟩, ⟨119, "DU/2011/1240"⟩, ⟨127, "DU/2011/1241"⟩, ⟨127, "DU/2013/7"⟩, ⟨135, "DU/2013/1635"⟩, ⟨148, "DU/2013/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2017/2195"⟩, ⟨109, "DU/2017/1938"⟩, ⟨115, "DU/2017/2183"⟩, ⟨115, "DU/2005/1365"⟩, ⟨118, "DU/2017/1318"⟩, ⟨119, "DU/2016/656"⟩, ⟨135, "DU/2018/867"⟩, ⟨148, "DU/2018/867"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1115
