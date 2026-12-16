import PlLaw.Ext

/-! DU/2018/2244: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2018_2244
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1982/230" => .obowiazujacy
  | "DU/1984/268" => .obowiazujacy
  | "DU/1984/272" => .obowiazujacy
  | "DU/1991/31" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1992/86" => .obowiazujacy
  | "DU/1994/591" => .obowiazujacy
  | "DU/1994/627" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1998/930" => .obowiazujacy
  | "DU/1999/549" => .obowiazujacy
  | "DU/1999/636" => .obowiazujacy
  | "DU/2000/1037" => .obowiazujacy
  | "DU/2000/959" => .obowiazujacy
  | "DU/2002/1682" => .obowiazujacy
  | "DU/2004/1546" => .obowiazujacy
  | "DU/2004/535" => .obowiazujacy
  | "DU/2004/622" => .obowiazujacy
  | "DU/2004/880" => .obowiazujacy
  | "DU/2004/963" => .obowiazujacy
  | "DU/2005/1538" => .obowiazujacy
  | "DU/2006/1225" => .obowiazujacy
  | "DU/2006/379" => .obowiazujacy
  | "DU/2009/11" => .obowiazujacy
  | "DU/2011/1377" => .uchylony
  | "DU/2011/151" => .obowiazujacy
  | "DU/2018/1577" => .obowiazujacy
  | "DU/2018/647" => .obowiazujacy
  | "DU/2018/770" => .obowiazujacy
  | "DU/2018/771" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1964/93"⟩, ⟨1, "DU/1974/141"⟩, ⟨4, "DU/1982/230"⟩, ⟨20, "DU/1984/268"⟩, ⟨24, "DU/1984/272"⟩, ⟨25, "DU/1991/31"⟩, ⟨35, "DU/1991/350"⟩, ⟨66, "DU/1992/86"⟩, ⟨99, "DU/1994/591"⟩, ⟨119, "DU/1994/627"⟩, ⟨120, "DU/1995/702"⟩, ⟨131, "DU/1997/602"⟩, ⟨132, "DU/1997/926"⟩, ⟨133, "DU/1998/930"⟩, ⟨160, "DU/1999/549"⟩, ⟨161, "DU/1999/636"⟩, ⟨164, "DU/2000/959"⟩, ⟨168, "DU/2000/1037"⟩, ⟨190, "DU/2002/1682"⟩, ⟨194, "DU/2004/535"⟩, ⟨201, "DU/2004/622"⟩, ⟨206, "DU/2004/880"⟩, ⟨207, "DU/2004/963"⟩, ⟨210, "DU/2004/1546"⟩, ⟨213, "DU/2005/1538"⟩, ⟨216, "DU/2006/379"⟩, ⟨217, "DU/2006/1225"⟩, ⟨218, "DU/2009/11"⟩, ⟨243, "DU/2011/151"⟩, ⟨248, "DU/2018/770"⟩, ⟨249, "DU/2018/647"⟩, ⟨250, "DU/2018/771"⟩, ⟨251, "DU/2018/1577"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨247, "DU/2011/1377"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2018_2244
