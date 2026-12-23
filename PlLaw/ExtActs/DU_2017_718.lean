import PlLaw.Ext

/-! DU/2017/718: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2017_718
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1981/101" => .obowiazujacy
  | "DU/1982/147" => .obowiazujacy
  | "DU/1996/492" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1679" => .obowiazujacy
  | "DU/2005/1459" => .obowiazujacy
  | "DU/2011/173" => .obowiazujacy
  | "DU/2016/177" => .obowiazujacy
  | "DU/2018/1000" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨11, "DU/1997/741"⟩, ⟨26, "DU/1996/492"⟩, ⟨35, "DU/2002/1679"⟩, ⟨36, "DU/1981/101"⟩, ⟨53, "DU/1998/1118"⟩, ⟨66, "DU/1960/168"⟩, ⟨73, "DU/1997/769"⟩, ⟨74, "DU/2000/580"⟩, ⟨75, "DU/1982/147"⟩, ⟨80, "DU/1997/555"⟩, ⟨86, "DU/2016/177"⟩, ⟨103, "DU/1960/168"⟩, ⟨125, "DU/1997/553"⟩, ⟨129, "DU/1960/168"⟩, ⟨134, "DU/1966/151"⟩, ⟨137, "DU/1982/147"⟩, ⟨165, "DU/1997/741"⟩, ⟨177, "DU/1960/168"⟩, ⟨182, "DU/2005/1459"⟩, ⟨211, "DU/1964/93"⟩, ⟨212, "DU/1966/151"⟩, ⟨216, "DU/1960/168"⟩, ⟨233, "DU/1996/561"⟩, ⟨241, "DU/1960/168"⟩, ⟨242, "DU/1960/168"⟩, ⟨243, "DU/1960/168"⟩, ⟨244, "DU/1960/168"⟩, ⟨261, "DU/1960/168"⟩, ⟨263, "DU/1966/151"⟩, ⟨264, "DU/2018/1000"⟩, ⟨266, "DU/1966/151"⟩, ⟨271, "DU/1964/296"⟩, ⟨276, "DU/1982/147"⟩, ⟨289, "DU/2001/733"⟩, ⟨290, "DU/1997/741"⟩, ⟨291, "DU/1997/741"⟩, ⟨294, "DU/1997/741"⟩, ⟨296, "DU/1966/151"⟩, ⟨304, "DU/2011/173"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨108, "DU/1997/883"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2017_718
