import PlLaw.Ext

/-! DU/2018/5: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_5
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1991/179" => .obowiazujacy
  | "DU/1991/27" => .obowiazujacy
  | "DU/1991/91" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/753" => .obowiazujacy
  | "DU/1998/1016" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1083" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2002/2052" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/1708" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/714" => .obowiazujacy
  | "DU/2015/1994" => .obowiazujacy
  | "DU/2018/2507" => .obowiazujacy
  | "DU/2023/1030" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/2001/1070"⟩, ⟨39, "DU/1982/214"⟩, ⟨39, "DU/1974/141"⟩, ⟨167, "DU/1997/555"⟩, ⟨167, "DU/1999/930"⟩, ⟨167, "DU/2001/1148"⟩, ⟨180, "DU/2023/1030"⟩, ⟨240, "DU/1964/296"⟩, ⟨270, "DU/1998/1016"⟩, ⟨279, "DU/2006/1592"⟩, ⟨281, "DU/2011/714"⟩, ⟨306, "DU/1998/1016"⟩, ⟨317, "DU/2006/1592"⟩, ⟨318, "DU/2006/1592"⟩, ⟨319, "DU/2006/1592"⟩, ⟨320, "DU/1982/124"⟩, ⟨351, "DU/2010/1228"⟩, ⟨371, "DU/2001/1070"⟩, ⟨373, "DU/2001/1070"⟩, ⟨380, "DU/1998/1118"⟩, ⟨412, "DU/1999/636"⟩, ⟨413, "DU/1999/636"⟩, ⟨414, "DU/1999/636"⟩, ⟨415, "DU/1999/636"⟩, ⟨415, "DU/2008/1570"⟩, ⟨418, "DU/2011/235"⟩, ⟨421, "DU/1999/636"⟩, ⟨422, "DU/1999/636"⟩, ⟨427, "DU/2001/1070"⟩, ⟨440, "DU/1997/553"⟩, ⟨445, "DU/1964/296"⟩, ⟨470, "DU/1998/1016"⟩, ⟨492, "DU/1998/1016"⟩, ⟨505, "DU/1998/1118"⟩, ⟨511, "DU/2001/1070"⟩, ⟨522, "DU/1971/114"⟩, ⟨522, "DU/2001/1148"⟩, ⟨527, "DU/1997/753"⟩, ⟨626, "DU/1964/296"⟩, ⟨627, "DU/1997/555"⟩, ⟨639, "DU/1964/296"⟩, ⟨657, "DU/2001/1070"⟩, ⟨716, "DU/1982/124"⟩, ⟨717, "DU/1982/145"⟩, ⟨718, "DU/1991/27"⟩, ⟨719, "DU/1991/91"⟩, ⟨720, "DU/1991/179"⟩, ⟨723, "DU/2001/509"⟩, ⟨726, "DU/2009/1708"⟩, ⟨727, "DU/2011/1038"⟩, ⟨729, "DU/2015/1994"⟩, ⟨754, "DU/2018/2507"⟩, ⟨755, "DU/2018/2507"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨725, "DU/2001/1083"⟩, ⟨764, "DU/2002/2052"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_5
