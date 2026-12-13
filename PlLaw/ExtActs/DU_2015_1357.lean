import PlLaw.Ext

/-! DU/2015/1357: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_1357
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2005/1537" => .obowiazujacy
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2011/715" => .obowiazujacy
  | "DU/2014/121" => .uchylony
  | "DU/2014/1497" => .uchylony
  | "DU/2014/1537" => .uchylony
  | "DU/2014/157" => .uchylony
  | "DU/2014/1585" => .obowiazujacy
  | "DU/2014/1662" => .obowiazujacy
  | "DU/2015/1260" => .obowiazujacy
  | "DU/2015/1269" => .uchylony
  | "DU/2015/128" => .uchylony
  | "DU/2015/1348" => .obowiazujacy
  | "DU/2015/553" => .uchylony
  | "DU/2015/614" => .uchylony
  | "DU/2015/788" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2015/1260"⟩, ⟨0, "DU/2015/1348"⟩, ⟨0, "DU/2006/1119"⟩, ⟨5, "DU/1964/93"⟩, ⟨6, "DU/2015/788"⟩, ⟨7, "DU/1997/939"⟩, ⟨22, "DU/2004/1546"⟩, ⟨25, "DU/2005/1537"⟩, ⟨37, "DU/2014/1585"⟩, ⟨37, "DU/2014/1662"⟩, ⟨37, "DU/2011/715"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2015/614"⟩, ⟨5, "DU/2014/121"⟩, ⟨6, "DU/2015/553"⟩, ⟨6, "DU/2015/1269"⟩, ⟨6, "DU/1991/442"⟩, ⟨7, "DU/2015/128"⟩, ⟨22, "DU/2014/157"⟩, ⟨25, "DU/2014/1537"⟩, ⟨37, "DU/2014/1497"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_1357
