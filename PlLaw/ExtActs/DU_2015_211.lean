import PlLaw.Ext

/-! DU/2015/211: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2015_211
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1966/151" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/44" => .obowiazujacy
  | "DU/2004/287" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/94" => .uchylony
  | "DU/2006/1353" => .obowiazujacy
  | "DU/2007/1033" => .obowiazujacy
  | "DU/2008/1505" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2009/1323" => .uchylony
  | "DU/2009/1540" => .obowiazujacy
  | "DU/2012/362" => .obowiazujacy
  | "DU/2013/1289" => .obowiazujacy
  | "DU/2014/1822" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨108, "DU/1960/168"⟩, ⟨109, "DU/1966/151"⟩, ⟨116, "DU/1983/207"⟩, ⟨117, "DU/1991/350"⟩, ⟨147, "DU/1992/86"⟩, ⟨155, "DU/1994/627"⟩, ⟨156, "DU/1997/602"⟩, ⟨157, "DU/1997/926"⟩, ⟨164, "DU/1998/930"⟩, ⟨171, "DU/2001/44"⟩, ⟨172, "DU/2001/1371"⟩, ⟨174, "DU/2004/287"⟩, ⟨175, "DU/2004/535"⟩, ⟨176, "DU/2004/622"⟩, ⟨180, "DU/2006/1353"⟩, ⟨181, "DU/2007/1033"⟩, ⟨182, "DU/2008/1505"⟩, ⟨185, "DU/2009/11"⟩, ⟨195, "DU/2009/1540"⟩, ⟨196, "DU/2012/362"⟩, ⟨197, "DU/2013/1289"⟩, ⟨215, "DU/2014/1822"⟩, ⟨220, "DU/2014/1822"⟩, ⟨236, "DU/1974/141"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2009/1323"⟩, ⟨146, "DU/1991/442"⟩, ⟨173, "DU/2004/94"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2015_211
