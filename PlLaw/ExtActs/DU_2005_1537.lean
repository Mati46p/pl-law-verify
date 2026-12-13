import PlLaw.Ext

/-! DU/2005/1537: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1537
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1985/138" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/754" => .uchylony
  | "DU/2000/1071" => .uchylony
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1319" => .uchylony
  | "DU/2000/580" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2002/206" => .uchylony
  | "DU/2003/804" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/65" => .uchylony
  | "DU/2005/1019" => .uchylony
  | "DU/2005/1108" => .uchylony
  | "DU/2005/1199" => .obowiazujacy
  | "DU/2005/1362" => .uchylony
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2005/1539" => .obowiazujacy
  | "DU/2005/719" => .obowiazujacy
  | "DU/2005/937" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨3, "DU/2005/1538"⟩, ⟨4, "DU/2005/1539"⟩, ⟨5, "DU/2004/1546"⟩, ⟨5, "DU/2005/719"⟩, ⟨6, "DU/2000/1099"⟩, ⟨7, "DU/2005/719"⟩, ⟨88, "DU/1960/168"⟩, ⟨90, "DU/1960/168"⟩, ⟨141, "DU/1964/296"⟩, ⟨219, "DU/1960/168"⟩, ⟨248, "DU/1960/168"⟩, ⟨297, "DU/1960/168"⟩, ⟨299, "DU/1960/168"⟩, ⟨322, "DU/1997/555"⟩, ⟨323, "DU/1964/93"⟩, ⟨337, "DU/2000/580"⟩, ⟨338, "DU/2000/1099"⟩, ⟨348, "DU/2001/1189"⟩, ⟨349, "DU/2004/1546"⟩, ⟨349, "DU/2005/719"⟩, ⟨409, "DU/2005/1199"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨6, "DU/2005/1019"⟩, ⟨88, "DU/2000/1071"⟩, ⟨145, "DU/2002/206"⟩, ⟨145, "DU/1985/138"⟩, ⟨183, "DU/2003/804"⟩, ⟨183, "DU/2000/1319"⟩, ⟨336, "DU/2004/65"⟩, ⟨336, "DU/1991/442"⟩, ⟨338, "DU/2005/1019"⟩, ⟨409, "DU/2005/937"⟩, ⟨409, "DU/2005/1108"⟩, ⟨409, "DU/2005/1362"⟩, ⟨409, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1537
