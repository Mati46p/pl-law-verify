import PlLaw.Ext

/-! DU/1998/578: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_578
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/631" => .obowiazujacy
  | "DU/1998/872" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2009/1241" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2024/1907" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨38, "DU/2011/112"⟩, ⟨61, "DU/2003/873"⟩, ⟨126, "DU/2003/873"⟩, ⟨146, "DU/1990/95"⟩, ⟨206, "DU/2009/1240"⟩, ⟨283, "DU/2017/1089"⟩, ⟨284, "DU/1999/1255"⟩, ⟨319, "DU/2011/112"⟩, ⟨342, "DU/2006/708"⟩, ⟨347, "DU/1997/679"⟩, ⟨351, "DU/2001/1198"⟩, ⟨359, "DU/1974/141"⟩, ⟨386, "DU/2011/112"⟩, ⟨451, "DU/2024/1907"⟩, ⟨536, "DU/2000/718"⟩, ⟨562, "DU/1985/60"⟩, ⟨573, "DU/1985/60"⟩, ⟨684, "DU/1990/95"⟩, ⟨715, "DU/1989/104"⟩, ⟨737, "DU/1960/168"⟩, ⟨749, "DU/1960/168"⟩, ⟨766, "DU/1997/679"⟩, ⟨767, "DU/2008/1458"⟩, ⟨790, "DU/2024/1907"⟩, ⟨792, "DU/2009/1240"⟩, ⟨792, "DU/2009/1241"⟩, ⟨794, "DU/1998/631"⟩, ⟨794, "DU/1998/872"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨442, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_578
