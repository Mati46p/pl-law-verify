import PlLaw.Ext

/-! DU/2017/1086: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_1086
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1991/493" => .obowiazujacy
  | "DU/1997/539" => .obowiazujacy
  | "DU/2003/1568" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2016/2261" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2003/1568"⟩, ⟨11, "DU/2003/1568"⟩, ⟨12, "DU/2003/1568"⟩, ⟨13, "DU/1983/173"⟩, ⟨14, "DU/1991/493"⟩, ⟨15, "DU/1997/539"⟩, ⟨20, "DU/2003/873"⟩, ⟨28, "DU/2016/2261"⟩, ⟨54, "DU/2016/2261"⟩, ⟨67, "DU/1991/493"⟩, ⟨75, "DU/2004/622"⟩, ⟨100, "DU/2009/1240"⟩, ⟨101, "DU/2009/1240"⟩, ⟨133, "DU/1964/296"⟩, ⟨154, "DU/2003/1568"⟩, ⟨163, "DU/1964/296"⟩, ⟨179, "DU/1964/296"⟩, ⟨180, "DU/1964/93"⟩, ⟨180, "DU/1964/296"⟩, ⟨181, "DU/1964/296"⟩, ⟨181, "DU/2018/770"⟩, ⟨185, "DU/2003/1568"⟩, ⟨191, "DU/1991/493"⟩, ⟨198, "DU/2003/1568"⟩, ⟨211, "DU/2003/1568"⟩, ⟨222, "DU/2003/1568"⟩, ⟨239, "DU/2003/1568"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_1086
