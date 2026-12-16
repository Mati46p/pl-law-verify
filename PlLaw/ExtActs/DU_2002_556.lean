import PlLaw.Ext

/-! DU/2002/556: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_556
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1991/234" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2002/556" => .obowiazujacy
  | "DU/2005/551" => .obowiazujacy
  | "DU/2006/1077" => .obowiazujacy
  | "DU/2006/550" => .obowiazujacy
  | "DU/2007/331" => .obowiazujacy
  | "DU/2008/584" => .obowiazujacy
  | "DU/2008/778" => .obowiazujacy
  | "DU/2009/805" => .obowiazujacy
  | "DU/2015/1240" => .obowiazujacy
  | "DU/2018/1247" => .uchylony
  | "DU/2018/1608" => .obowiazujacy
  | "DU/2018/2036" => .uchylony
  | "DU/2018/2043" => .uchylony
  | "DU/2018/2232" => .uchylony
  | "DU/2019/1461" => .obowiazujacy
  | "DU/2019/1571" => .obowiazujacy
  | "DU/2019/1667" => .obowiazujacy
  | "DU/2019/263" => .uchylony
  | "DU/2019/369" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2019/1461"⟩, ⟨0, "DU/2018/1608"⟩, ⟨0, "DU/2000/718"⟩, ⟨0, "DU/2002/556"⟩, ⟨1, "DU/2018/1608"⟩, ⟨11, "DU/2005/551"⟩, ⟨12, "DU/2006/1077"⟩, ⟨41, "DU/2019/1571"⟩, ⟨41, "DU/2019/1667"⟩, ⟨41, "DU/2007/331"⟩, ⟨60, "DU/1991/234"⟩, ⟨63, "DU/2015/1240"⟩, ⟨137, "DU/2006/550"⟩, ⟨137, "DU/2008/584"⟩, ⟨137, "DU/2008/778"⟩, ⟨137, "DU/2009/805"⟩, ⟨199, "DU/2006/550"⟩, ⟨213, "DU/1964/296"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2018/1247"⟩, ⟨11, "DU/2018/2036"⟩, ⟨12, "DU/2018/2043"⟩, ⟨41, "DU/2019/369"⟩, ⟨60, "DU/2019/263"⟩, ⟨63, "DU/2018/2232"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_556
