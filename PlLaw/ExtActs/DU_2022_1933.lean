import PlLaw.Ext

/-! DU/2022/1933: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_1933
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/214" => .obowiazujacy
  | "DU/1994/214" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/491" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/777" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1070" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1800" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2010/1228" => .obowiazujacy
  | "DU/2010/523" => .obowiazujacy
  | "DU/2011/1371" => .obowiazujacy
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2013/628" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2016/862" => .obowiazujacy
  | "DU/2019/2019" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2010/523"⟩, ⟨292, "DU/1982/214"⟩, ⟨293, "DU/1995/702"⟩, ⟨294, "DU/1996/491"⟩, ⟨297, "DU/1997/777"⟩, ⟨300, "DU/1997/926"⟩, ⟨301, "DU/2010/523"⟩, ⟨303, "DU/1997/939"⟩, ⟨304, "DU/1997/943"⟩, ⟨307, "DU/1998/887"⟩, ⟨308, "DU/2000/580"⟩, ⟨309, "DU/2000/1099"⟩, ⟨310, "DU/2001/1189"⟩, ⟨314, "DU/2010/523"⟩, ⟨315, "DU/2001/1070"⟩, ⟨316, "DU/2004/1546"⟩, ⟨316, "DU/2010/523"⟩, ⟨318, "DU/2005/1538"⟩, ⟨319, "DU/2012/855"⟩, ⟨319, "DU/2010/523"⟩, ⟨320, "DU/2010/1228"⟩, ⟨323, "DU/2011/1371"⟩, ⟨324, "DU/2012/1529"⟩, ⟨325, "DU/2013/628"⟩, ⟨333, "DU/2015/1844"⟩, ⟨333, "DU/2010/523"⟩, ⟨334, "DU/2016/862"⟩, ⟨335, "DU/2016/1947"⟩, ⟨338, "DU/2019/2019"⟩, ⟨346, "DU/1994/214"⟩, ⟨392, "DU/1997/741"⟩, ⟨395, "DU/1997/741"⟩, ⟨397, "DU/1997/741"⟩, ⟨398, "DU/1997/741"⟩, ⟨399, "DU/1997/741"⟩, ⟨401, "DU/1997/741"⟩, ⟨414, "DU/1982/214"⟩, ⟨414, "DU/1997/777"⟩, ⟨414, "DU/1998/887"⟩, ⟨414, "DU/2001/1070"⟩, ⟨414, "DU/2012/855"⟩, ⟨414, "DU/2012/1529"⟩, ⟨414, "DU/2016/862"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨317, "DU/2004/1800"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_1933
