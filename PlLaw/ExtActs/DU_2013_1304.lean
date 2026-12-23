import PlLaw.Ext

/-! DU/2013/1304: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2013_1304
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/59" => .obowiazujacy
  | "DU/1994/388" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2002/1922" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1468" => .uchylony
  | "DU/2006/1354" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2012/1529" => .obowiazujacy
  | "DU/2017/59" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨5, "DU/1994/388"⟩, ⟨9, "DU/2001/733"⟩, ⟨14, "DU/2001/27"⟩, ⟨17, "DU/2001/733"⟩, ⟨21, "DU/2002/1922"⟩, ⟨22, "DU/2004/535"⟩, ⟨64, "DU/1997/939"⟩, ⟨72, "DU/2017/59"⟩, ⟨109, "DU/2006/1354"⟩, ⟨143, "DU/2001/27"⟩, ⟨158, "DU/1964/59"⟩, ⟨170, "DU/1997/553"⟩, ⟨245, "DU/2012/1529"⟩, ⟨247, "DU/2012/1529"⟩, ⟨253, "DU/1997/926"⟩, ⟨254, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨13, "DU/2011/1377"⟩, ⟨15, "DU/2011/1377"⟩, ⟨16, "DU/2011/1377"⟩, ⟨141, "DU/2011/1377"⟩, ⟨261, "DU/2005/1468"⟩, ⟨295, "DU/2005/1468"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2013_1304
