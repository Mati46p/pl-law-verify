import PlLaw.Ext

/-! DU/2006/1121: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2006_1121
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1994/1" => .uchylony
  | "DU/1995/436" => .uchylony
  | "DU/1996/267" => .uchylony
  | "DU/1997/769" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/94" => .uchylony
  | "DU/1999/1178" => .uchylony
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/1071" => .uchylony
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2001/209" => .uchylony
  | "DU/2002/1088" => .uchylony
  | "DU/2002/1287" => .obowiazujacy
  | "DU/2002/1673" => .obowiazujacy
  | "DU/2002/1800" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/85" => .uchylony
  | "DU/2003/2037" => .uchylony
  | "DU/2003/2271" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2003/844" => .obowiazujacy
  | "DU/2004/1001" => .uchylony
  | "DU/2004/1264" => .obowiazujacy
  | "DU/2004/1291" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2703" => .obowiazujacy
  | "DU/2005/1110" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨4, "DU/2003/535"⟩, ⟨4, "DU/1997/939"⟩, ⟨5, "DU/1997/769"⟩, ⟨35, "DU/2000/1037"⟩, ⟨42, "DU/1964/93"⟩, ⟨51, "DU/1974/141"⟩, ⟨54, "DU/1974/141"⟩, ⟨55, "DU/1974/141"⟩, ⟨56, "DU/1974/141"⟩, ⟨97, "DU/1960/168"⟩, ⟨109, "DU/1974/141"⟩, ⟨157, "DU/1998/887"⟩, ⟨177, "DU/2001/1198"⟩, ⟨182, "DU/1964/93"⟩, ⟨194, "DU/1964/93"⟩, ⟨206, "DU/2002/1800"⟩, ⟨206, "DU/2003/844"⟩, ⟨206, "DU/2003/2271"⟩, ⟨206, "DU/2004/1291"⟩, ⟨214, "DU/2002/1287"⟩, ⟨218, "DU/1974/141"⟩, ⟨238, "DU/2002/1287"⟩, ⟨238, "DU/2002/1673"⟩, ⟨238, "DU/2003/2271"⟩, ⟨238, "DU/2004/1264"⟩, ⟨238, "DU/2004/2703"⟩, ⟨238, "DU/2005/1110"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨4, "DU/2004/1807"⟩, ⟨4, "DU/2002/665"⟩, ⟨5, "DU/2001/209"⟩, ⟨38, "DU/1999/1178"⟩, ⟨51, "DU/1998/94"⟩, ⟨97, "DU/2000/1071"⟩, ⟨207, "DU/2004/1001"⟩, ⟨208, "DU/2004/1807"⟩, ⟨238, "DU/2002/85"⟩, ⟨238, "DU/2002/1088"⟩, ⟨238, "DU/2003/2037"⟩, ⟨238, "DU/1994/1"⟩, ⟨239, "DU/1995/436"⟩, ⟨239, "DU/1996/267"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2006_1121
