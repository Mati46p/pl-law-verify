import PlLaw.Ext

/-! DU/2021/694: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2021_694
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1982/230" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2003/1966" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2006/1200" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2008/1570" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2015/1916" => .obowiazujacy
  | "DU/2015/222" => .obowiazujacy
  | "DU/2016/1947" => .obowiazujacy
  | "DU/2017/708" => .obowiazujacy
  | "DU/2018/2126" => .obowiazujacy
  | "DU/2020/1106" => .obowiazujacy
  | "DU/2020/374" => .obowiazujacy
  | "DU/2021/255" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2009/11"⟩, ⟨130, "DU/1982/230"⟩, ⟨141, "DU/1997/602"⟩, ⟨144, "DU/1997/926"⟩, ⟨147, "DU/1999/930"⟩, ⟨169, "DU/2004/535"⟩, ⟨170, "DU/2004/2135"⟩, ⟨171, "DU/2006/1200"⟩, ⟨179, "DU/2006/1635"⟩, ⟨180, "DU/2015/222"⟩, ⟨181, "DU/2015/1916"⟩, ⟨186, "DU/2016/1947"⟩, ⟨187, "DU/2017/708"⟩, ⟨188, "DU/2018/2126"⟩, ⟨191, "DU/2020/374"⟩, ⟨200, "DU/2020/1106"⟩, ⟨203, "DU/2021/255"⟩, ⟨263, "DU/2008/1570"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨168, "DU/2003/1966"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2021_694
