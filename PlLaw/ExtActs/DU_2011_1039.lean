import PlLaw.Ext

/-! DU/2011/1039: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2011_1039
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1974/85" => .uchylony
  | "DU/1996/410" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1998/94" => .uchylony
  | "DU/2001/1148" => .obowiazujacy
  | "DU/2001/1198" => .obowiazujacy
  | "DU/2002/1270" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2003/1175" => .uchylony
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2135" => .obowiazujacy
  | "DU/2004/885" => .obowiazujacy
  | "DU/2005/1365" => .uchylony
  | "DU/2005/565" => .obowiazujacy
  | "DU/2006/1043" => .obowiazujacy
  | "DU/2006/1694" => .uchylony
  | "DU/2006/993" => .uchylony
  | "DU/2007/1237" => .obowiazujacy
  | "DU/2008/1027" => .uchylony
  | "DU/2008/848" => .uchylony
  | "DU/2009/1217" => .uchylony
  | "DU/2009/417" => .obowiazujacy
  | "DU/2010/1447" => .uchylony
  | "DU/2010/618" => .obowiazujacy
  | "DU/2011/1016" => .obowiazujacy
  | "DU/2011/1038" => .obowiazujacy
  | "DU/2011/1039" => .obowiazujacy
  | "DU/2011/235" => .obowiazujacy
  | "DU/2011/654" => .obowiazujacy
  | "DU/2011/657" => .obowiazujacy
  | "DU/2011/764" => .obowiazujacy
  | "DU/2011/887" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨7, "DU/2011/1038"⟩, ⟨12, "DU/2006/1043"⟩, ⟨13, "DU/2011/654"⟩, ⟨13, "DU/2011/887"⟩, ⟨29, "DU/2004/2135"⟩, ⟨34, "DU/2011/235"⟩, ⟨34, "DU/2011/764"⟩, ⟨34, "DU/2011/1016"⟩, ⟨59, "DU/2004/2135"⟩, ⟨62, "DU/2011/235"⟩, ⟨83, "DU/1997/553"⟩, ⟨99, "DU/2009/417"⟩, ⟨109, "DU/2009/417"⟩, ⟨116, "DU/2011/654"⟩, ⟨125, "DU/2011/1038"⟩, ⟨147, "DU/2009/417"⟩, ⟨162, "DU/2010/618"⟩, ⟨162, "DU/2011/654"⟩, ⟨302, "DU/1960/168"⟩, ⟨304, "DU/2002/1270"⟩, ⟨353, "DU/2001/1198"⟩, ⟨358, "DU/2011/657"⟩, ⟨385, "DU/2011/657"⟩, ⟨492, "DU/1974/141"⟩, ⟨500, "DU/1974/141"⟩, ⟨596, "DU/2011/1039"⟩, ⟨623, "DU/1960/168"⟩, ⟨724, "DU/2001/1148"⟩, ⟨730, "DU/2011/654"⟩, ⟨730, "DU/2011/887"⟩, ⟨731, "DU/2011/657"⟩, ⟨741, "DU/2005/565"⟩, ⟨766, "DU/2004/885"⟩, ⟨766, "DU/2007/1237"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨12, "DU/2006/1694"⟩, ⟨12, "DU/2003/1175"⟩, ⟨29, "DU/2008/1027"⟩, ⟨179, "DU/2002/926"⟩, ⟨179, "DU/1997/883"⟩, ⟨300, "DU/1997/883"⟩, ⟨314, "DU/2003/1175"⟩, ⟨388, "DU/2006/993"⟩, ⟨388, "DU/1974/85"⟩, ⟨404, "DU/2005/1365"⟩, ⟨414, "DU/2005/1365"⟩, ⟨418, "DU/2005/1365"⟩, ⟨446, "DU/2005/1365"⟩, ⟨492, "DU/1998/94"⟩, ⟨581, "DU/2010/1447"⟩, ⟨581, "DU/2004/1807"⟩, ⟨724, "DU/2008/848"⟩, ⟨726, "DU/2005/1365"⟩, ⟨767, "DU/2009/1217"⟩, ⟨767, "DU/1996/410"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2011_1039
