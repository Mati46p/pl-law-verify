import PlLaw.Ext

/-! DU/1998/576: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1998_576
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1985/60" => .obowiazujacy
  | "DU/1989/104" => .obowiazujacy
  | "DU/1990/95" => .obowiazujacy
  | "DU/1997/43" => .obowiazujacy
  | "DU/1997/679" => .obowiazujacy
  | "DU/1999/1255" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2006/1658" => .obowiazujacy
  | "DU/2006/708" => .obowiazujacy
  | "DU/2008/1458" => .obowiazujacy
  | "DU/2009/1240" => .obowiazujacy
  | "DU/2011/112" => .obowiazujacy
  | "DU/2015/478" => .obowiazujacy
  | "DU/2017/1089" => .obowiazujacy
  | "DU/2026/451" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨29, "DU/1990/95"⟩, ⟨36, "DU/1989/104"⟩, ⟨40, "DU/1997/43"⟩, ⟨43, "DU/1997/43"⟩, ⟨73, "DU/2003/873"⟩, ⟨113, "DU/2026/451"⟩, ⟨123, "DU/2006/1658"⟩, ⟨125, "DU/2006/1658"⟩, ⟨131, "DU/2006/1658"⟩, ⟨145, "DU/2001/627"⟩, ⟨151, "DU/2006/1658"⟩, ⟨153, "DU/2006/1658"⟩, ⟨160, "DU/2003/873"⟩, ⟨221, "DU/2015/478"⟩, ⟨241, "DU/2009/1240"⟩, ⟨302, "DU/1999/1255"⟩, ⟨304, "DU/2017/1089"⟩, ⟨327, "DU/2011/112"⟩, ⟨350, "DU/2006/708"⟩, ⟨355, "DU/1997/679"⟩, ⟨359, "DU/2001/1198"⟩, ⟨367, "DU/1974/141"⟩, ⟨412, "DU/2011/112"⟩, ⟨460, "DU/2006/1658"⟩, ⟨486, "DU/1964/93"⟩, ⟨500, "DU/1960/168"⟩, ⟨521, "DU/1964/93"⟩, ⟨524, "DU/1985/60"⟩, ⟨535, "DU/1985/60"⟩, ⟨606, "DU/1960/168"⟩, ⟨618, "DU/1960/168"⟩, ⟨634, "DU/1997/679"⟩, ⟨635, "DU/2008/1458"⟩, ⟨645, "DU/2000/718"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1998_576
