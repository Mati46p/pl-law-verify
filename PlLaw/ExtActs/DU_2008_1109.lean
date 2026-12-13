import PlLaw.Ext

/-! DU/2008/1109: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2008_1109
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1967/220" => .uchylony
  | "DU/1974/141" => .obowiazujacy
  | "DU/1981/122" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1996/561" => .obowiazujacy
  | "DU/1997/675" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/934" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1070" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2002/1397" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/981" => .uchylony
  | "DU/2003/1188" => .uchylony
  | "DU/2003/1505" => .uchylony
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1667" => .uchylony
  | "DU/2004/2416" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2006/1119" => .obowiazujacy
  | "DU/2007/1238" => .obowiazujacy
  | "DU/2007/1381" => .obowiazujacy
  | "DU/2007/328" => .obowiazujacy
  | "DU/2007/874" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2003/535"⟩, ⟨9, "DU/1996/561"⟩, ⟨20, "DU/2000/1037"⟩, ⟨38, "DU/1974/141"⟩, ⟨77, "DU/1997/939"⟩, ⟨79, "DU/1997/939"⟩, ⟨80, "DU/1997/939"⟩, ⟨81, "DU/1997/939"⟩, ⟨90, "DU/1997/939"⟩, ⟨91, "DU/2006/1119"⟩, ⟨91, "DU/2007/272"⟩, ⟨91, "DU/2007/328"⟩, ⟨91, "DU/1997/939"⟩, ⟨96, "DU/1997/939"⟩, ⟨104, "DU/2007/1238"⟩, ⟨104, "DU/2007/1381"⟩, ⟨104, "DU/2001/1371"⟩, ⟨110, "DU/1981/122"⟩, ⟨111, "DU/1995/654"⟩, ⟨112, "DU/1996/561"⟩, ⟨113, "DU/1997/934"⟩, ⟨114, "DU/1997/926"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨1, "DU/1997/675"⟩, ⟨9, "DU/2002/1397"⟩, ⟨38, "DU/1998/94"⟩, ⟨56, "DU/2003/1188"⟩, ⟨77, "DU/2002/665"⟩, ⟨104, "DU/2007/874"⟩, ⟨107, "DU/2004/2416"⟩, ⟨107, "DU/1967/220"⟩, ⟨110, "DU/2002/981"⟩, ⟨111, "DU/2000/1070"⟩, ⟨112, "DU/2002/1397"⟩, ⟨113, "DU/2004/1667"⟩, ⟨114, "DU/2005/60"⟩, ⟨115, "DU/2003/1505"⟩, ⟨116, "DU/2003/1188"⟩, ⟨123, "DU/1997/675"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2008_1109
