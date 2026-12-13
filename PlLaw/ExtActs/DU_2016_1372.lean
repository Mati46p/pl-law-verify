import PlLaw.Ext

/-! DU/2016/1372: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2016_1372
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1997/152" => .obowiazujacy
  | "DU/2002/1419" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2008/1312" => .uchylony
  | "DU/2009/417" => .obowiazujacy
  | "DU/2009/418" => .uchylony
  | "DU/2009/641" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2013/1386" => .uchylony
  | "DU/2013/1462" => .obowiazujacy
  | "DU/2013/1610" => .uchylony
  | "DU/2015/1658" => .uchylony
  | "DU/2015/1958" => .obowiazujacy
  | "DU/2015/464" => .uchylony
  | "DU/2015/618" => .uchylony
  | "DU/2015/636" => .uchylony
  | "DU/2016/1070" => .obowiazujacy
  | "DU/2016/186" => .uchylony
  | "DU/2016/357" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2016/694" => .uchylony
  | "DU/2016/823" => .obowiazujacy
  | "DU/2016/960" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2004/2135"⟩, ⟨15, "DU/1997/152"⟩, ⟨25, "DU/2011/654"⟩, ⟨32, "DU/2016/357"⟩, ⟨33, "DU/2013/1462"⟩, ⟨33, "DU/2015/1262"⟩, ⟨34, "DU/2016/855"⟩, ⟨34, "DU/2016/918"⟩, ⟨37, "DU/2015/1958"⟩, ⟨40, "DU/2009/641"⟩, ⟨40, "DU/2011/654"⟩, ⟨40, "DU/2016/542"⟩, ⟨41, "DU/2016/823"⟩, ⟨41, "DU/2016/960"⟩, ⟨41, "DU/2016/1070"⟩, ⟨41, "DU/2009/417"⟩, ⟨42, "DU/2011/657"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨15, "DU/2015/464"⟩, ⟨25, "DU/2015/618"⟩, ⟨29, "DU/2002/1419"⟩, ⟨29, "DU/2008/1312"⟩, ⟨34, "DU/2016/694"⟩, ⟨35, "DU/2013/1386"⟩, ⟨35, "DU/2013/1610"⟩, ⟨36, "DU/2015/1658"⟩, ⟨40, "DU/2009/418"⟩, ⟨41, "DU/2016/186"⟩, ⟨42, "DU/2015/636"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2016_1372
