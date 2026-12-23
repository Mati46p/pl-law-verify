import PlLaw.Ext

/-! DU/2005/1462: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1462
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1933/311" => .obowiazujacy
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1983/173" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/97" => .obowiazujacy
  | "DU/1985/91" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/444" => .obowiazujacy
  | "DU/1994/535" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/713" => .obowiazujacy
  | "DU/1995/78" => .obowiazujacy
  | "DU/1997/348" => .obowiazujacy
  | "DU/1997/468" => .uchylony
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/724" => .obowiazujacy
  | "DU/1997/884" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/2000/983" => .obowiazujacy
  | "DU/2001/1229" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/628" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2003/1143" => .obowiazujacy
  | "DU/2003/1299" => .uchylony
  | "DU/2003/2221" => .obowiazujacy
  | "DU/2003/873" => .obowiazujacy
  | "DU/2004/631" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1933/311"⟩, ⟨7, "DU/1983/173"⟩, ⟨10, "DU/1984/97"⟩, ⟨13, "DU/1984/268"⟩, ⟨17, "DU/1985/91"⟩, ⟨28, "DU/1991/31"⟩, ⟨31, "DU/1991/444"⟩, ⟨57, "DU/1994/535"⟩, ⟨60, "DU/1995/78"⟩, ⟨64, "DU/1995/713"⟩, ⟨72, "DU/1997/348"⟩, ⟨82, "DU/1997/602"⟩, ⟨87, "DU/1997/724"⟩, ⟨91, "DU/1997/884"⟩, ⟨98, "DU/2000/983"⟩, ⟨103, "DU/2001/627"⟩, ⟨139, "DU/2001/1371"⟩, ⟨142, "DU/2002/1112"⟩, ⟨144, "DU/2003/873"⟩, ⟨145, "DU/2003/1143"⟩, ⟨152, "DU/2003/2221"⟩, ⟨167, "DU/1974/141"⟩, ⟨169, "DU/1974/141"⟩, ⟨176, "DU/1974/141"⟩, ⟨178, "DU/1974/141"⟩, ⟨200, "DU/1960/168"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨43, "DU/1994/96"⟩, ⟨78, "DU/1997/468"⟩, ⟨95, "DU/1998/577"⟩, ⟨122, "DU/2001/628"⟩, ⟨136, "DU/2001/1229"⟩, ⟨149, "DU/2003/1299"⟩, ⟨159, "DU/2004/631"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1462
