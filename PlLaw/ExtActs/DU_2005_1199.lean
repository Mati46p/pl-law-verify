import PlLaw.Ext

/-! DU/2005/1199: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2005_1199
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/296" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1993/431" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/176" => .uchylony
  | "DU/2000/654" => .uchylony
  | "DU/2000/959" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2002/1826" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/84" => .uchylony
  | "DU/2003/2255" => .obowiazujacy
  | "DU/2003/368" => .obowiazujacy
  | "DU/2004/1514" => .uchylony
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/1807" => .uchylony
  | "DU/2004/2532" => .uchylony
  | "DU/2004/2777" => .uchylony
  | "DU/2004/535" => .obowiazujacy
  | "DU/2005/1108" => .uchylony
  | "DU/2005/113" => .obowiazujacy
  | "DU/2005/289" => .uchylony
  | "DU/2005/399" => .uchylony
  | "DU/2005/60" => .uchylony
  | "DU/2005/727" => .obowiazujacy
  | "DU/2005/732" => .uchylony
  | "DU/2005/756" => .obowiazujacy
  | "DU/2005/788" => .obowiazujacy
  | "DU/2005/937" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2005/727"⟩, ⟨0, "DU/1997/926"⟩, ⟨168, "DU/1964/296"⟩, ⟨169, "DU/2004/1546"⟩, ⟨169, "DU/1983/207"⟩, ⟨173, "DU/1984/268"⟩, ⟨174, "DU/1991/31"⟩, ⟨177, "DU/1991/350"⟩, ⟨185, "DU/1992/86"⟩, ⟨205, "DU/1998/887"⟩, ⟨208, "DU/1998/930"⟩, ⟨209, "DU/1999/930"⟩, ⟨210, "DU/2000/959"⟩, ⟨218, "DU/2002/1682"⟩, ⟨219, "DU/2003/2255"⟩, ⟨222, "DU/2004/535"⟩, ⟨222, "DU/2005/113"⟩, ⟨222, "DU/2005/756"⟩, ⟨227, "DU/2005/788"⟩, ⟨233, "DU/1997/939"⟩, ⟨239, "DU/2003/368"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2005/60"⟩, ⟨0, "DU/2005/732"⟩, ⟨169, "DU/2004/1514"⟩, ⟨173, "DU/1993/431"⟩, ⟨174, "DU/2002/84"⟩, ⟨177, "DU/2000/176"⟩, ⟨185, "DU/2000/654"⟩, ⟨204, "DU/2005/937"⟩, ⟨204, "DU/2005/1108"⟩, ⟨204, "DU/1997/754"⟩, ⟨210, "DU/2005/399"⟩, ⟨213, "DU/2004/2532"⟩, ⟨213, "DU/2000/960"⟩, ⟨218, "DU/2002/1826"⟩, ⟨227, "DU/2004/1807"⟩, ⟨227, "DU/2004/2777"⟩, ⟨227, "DU/2005/289"⟩, ⟨233, "DU/2002/665"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2005_1199
