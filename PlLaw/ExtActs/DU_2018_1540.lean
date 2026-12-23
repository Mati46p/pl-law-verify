import PlLaw.Ext

/-! DU/2018/1540: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_1540
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/350" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1994/414" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1844" => .obowiazujacy
  | "DU/2007/1280" => .obowiazujacy
  | "DU/2013/1650" => .obowiazujacy
  | "DU/2015/1777" => .obowiazujacy
  | "DU/2021/223" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2003/2255"⟩, ⟨5, "DU/2002/1922"⟩, ⟨10, "DU/2015/1777"⟩, ⟨11, "DU/2015/1777"⟩, ⟨12, "DU/1994/388"⟩, ⟨20, "DU/2001/733"⟩, ⟨22, "DU/2001/733"⟩, ⟨26, "DU/2003/2255"⟩, ⟨27, "DU/2003/2255"⟩, ⟨37, "DU/2006/1043"⟩, ⟨38, "DU/2013/1650"⟩, ⟨41, "DU/2013/1650"⟩, ⟨42, "DU/2013/1650"⟩, ⟨47, "DU/1995/654"⟩, ⟨48, "DU/1995/654"⟩, ⟨68, "DU/1998/1118"⟩, ⟨77, "DU/1998/930"⟩, ⟨77, "DU/2003/2255"⟩, ⟨83, "DU/1995/654"⟩, ⟨85, "DU/1994/414"⟩, ⟨86, "DU/1994/414"⟩, ⟨101, "DU/2021/223"⟩, ⟨115, "DU/1997/776"⟩, ⟨116, "DU/1997/776"⟩, ⟨117, "DU/2007/1280"⟩, ⟨127, "DU/1995/654"⟩, ⟨128, "DU/1995/654"⟩, ⟨183, "DU/2001/733"⟩, ⟨183, "DU/2006/1844"⟩, ⟨187, "DU/2001/733"⟩, ⟨213, "DU/1991/350"⟩, ⟨216, "DU/1998/930"⟩, ⟨221, "DU/2003/2255"⟩, ⟨259, "DU/1998/1118"⟩, ⟨322, "DU/1995/654"⟩, ⟨333, "DU/2001/733"⟩, ⟨346, "DU/2002/1922"⟩, ⟨348, "DU/2002/1922"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_1540
