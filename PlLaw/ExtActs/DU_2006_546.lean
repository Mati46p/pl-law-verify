import PlLaw.Ext

/-! DU/2006/546: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_546
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1995/483" => .obowiazujacy
  | "DU/1996/143" => .obowiazujacy
  | "DU/1996/54" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1998/195" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2006/546" => .obowiazujacy
  | "DU/2016/1228" => .obowiazujacy
  | "DU/2016/1579" => .obowiazujacy
  | "DU/2016/2138" => .obowiazujacy
  | "DU/2016/23" => .uchylony
  | "DU/2016/296" => .uchylony
  | "DU/2016/868" => .obowiazujacy
  | "DU/2016/996" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2016/1579"⟩, ⟨0, "DU/2006/546"⟩, ⟨0, "DU/2016/1228"⟩, ⟨0, "DU/2000/718"⟩, ⟨2, "DU/2006/546"⟩, ⟨3, "DU/2016/1228"⟩, ⟨17, "DU/1995/483"⟩, ⟨17, "DU/1996/54"⟩, ⟨17, "DU/1996/143"⟩, ⟨17, "DU/1998/195"⟩, ⟨17, "DU/2007/278"⟩, ⟨18, "DU/2016/868"⟩, ⟨18, "DU/2016/996"⟩, ⟨18, "DU/2016/1579"⟩, ⟨18, "DU/2016/2138"⟩, ⟨18, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2016/296"⟩, ⟨9, "DU/1997/117"⟩, ⟨18, "DU/2016/23"⟩, ⟨78, "DU/1997/1026"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_546
