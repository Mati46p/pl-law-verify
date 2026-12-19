import PlLaw.Ext

/-! DU/2022/2640: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2022_2640
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2010/44" => .obowiazujacy
  | "DU/2011/1175" => .obowiazujacy
  | "DU/2012/855" => .obowiazujacy
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/1844" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2017/2203" => .obowiazujacy
  | "DU/2017/2486" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2022/1488" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1348"⟩, ⟨3, "DU/1966/151"⟩, ⟨5, "DU/2015/1348"⟩, ⟨7, "DU/1982/230"⟩, ⟨8, "DU/1992/86"⟩, ⟨9, "DU/1997/934"⟩, ⟨10, "DU/1997/939"⟩, ⟨11, "DU/2003/1152"⟩, ⟨12, "DU/2004/1546"⟩, ⟨13, "DU/2005/1538"⟩, ⟨14, "DU/2006/1119"⟩, ⟨15, "DU/2007/331"⟩, ⟨16, "DU/2012/855"⟩, ⟨17, "DU/2010/44"⟩, ⟨24, "DU/2011/1175"⟩, ⟨25, "DU/2015/1844"⟩, ⟨26, "DU/2017/1089"⟩, ⟨27, "DU/2017/2486"⟩, ⟨28, "DU/2020/374"⟩, ⟨29, "DU/2022/1488"⟩, ⟨69, "DU/2017/2203"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2022_2640
