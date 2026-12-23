import PlLaw.Ext

/-! DU/2016/2261: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_2261
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/124" => .obowiazujacy
  | "DU/1982/214" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1417" => .uchylony
  | "DU/2006/1592" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/2259" => .obowiazujacy
  | "DU/2017/1529" => .obowiazujacy
  | "DU/2018/1668" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/1960/168"⟩, ⟨40, "DU/2016/2259"⟩, ⟨44, "DU/2016/2259"⟩, ⟨49, "DU/2016/2259"⟩, ⟨61, "DU/2001/1070"⟩, ⟨68, "DU/2001/1070"⟩, ⟨96, "DU/1964/296"⟩, ⟨97, "DU/2019/2019"⟩, ⟨109, "DU/2019/2019"⟩, ⟨150, "DU/2017/1529"⟩, ⟨178, "DU/2001/1070"⟩, ⟨195, "DU/2019/2019"⟩, ⟨201, "DU/2019/2019"⟩, ⟨205, "DU/2001/1070"⟩, ⟨265, "DU/1964/93"⟩, ⟨269, "DU/1974/141"⟩, ⟨275, "DU/1964/296"⟩, ⟨292, "DU/1974/141"⟩, ⟨293, "DU/2002/1679"⟩, ⟨307, "DU/2009/1240"⟩, ⟨336, "DU/2018/1668"⟩, ⟨345, "DU/2006/1592"⟩, ⟨348, "DU/1974/141"⟩, ⟨359, "DU/1964/296"⟩, ⟨360, "DU/1982/214"⟩, ⟨388, "DU/1964/296"⟩, ⟨401, "DU/1982/124"⟩, ⟨410, "DU/2006/1592"⟩, ⟨419, "DU/1974/141"⟩, ⟨427, "DU/1974/141"⟩, ⟨444, "DU/1974/141"⟩, ⟨445, "DU/1998/887"⟩, ⟨445, "DU/1998/1118"⟩, ⟨446, "DU/1998/1118"⟩, ⟨447, "DU/1998/887"⟩, ⟨454, "DU/1974/141"⟩, ⟨469, "DU/1982/124"⟩, ⟨474, "DU/1964/296"⟩, ⟨480, "DU/1964/296"⟩, ⟨481, "DU/1982/214"⟩, ⟨503, "DU/1964/296"⟩, ⟨552, "DU/1964/296"⟩, ⟨560, "DU/1997/555"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨640, "DU/2005/1417"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_2261
