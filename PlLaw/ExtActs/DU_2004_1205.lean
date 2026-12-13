import PlLaw.Ext

/-! DU/2004/1205: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2004_1205
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1983/207" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/18" => .uchylony
  | "DU/1997/754" => .uchylony
  | "DU/1997/89" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/933" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/887" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/2000/131" => .uchylony
  | "DU/2000/176" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/447" => .uchylony
  | "DU/2002/448" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2003/1151" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/535" => .obowiazujacy
  | "DU/2004/1207" => .obowiazujacy
  | "DU/2004/870" => .obowiazujacy
  | "DU/2004/959" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2002/1178"⟩, ⟨10, "DU/2004/870"⟩, ⟨10, "DU/2004/959"⟩, ⟨11, "DU/1997/939"⟩, ⟨13, "DU/2004/1207"⟩, ⟨14, "DU/1964/93"⟩, ⟨23, "DU/2003/535"⟩, ⟨35, "DU/1999/930"⟩, ⟨71, "DU/1964/93"⟩, ⟨95, "DU/2003/1152"⟩, ⟨95, "DU/2004/225"⟩, ⟨95, "DU/2004/959"⟩, ⟨168, "DU/1997/939"⟩, ⟨204, "DU/1998/887"⟩, ⟨228, "DU/1983/207"⟩, ⟨229, "DU/1991/350"⟩, ⟨240, "DU/1997/926"⟩, ⟨243, "DU/1997/938"⟩, ⟨252, "DU/2004/1207"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2002/448"⟩, ⟨8, "DU/2003/1151"⟩, ⟨8, "DU/1997/933"⟩, ⟨9, "DU/2002/447"⟩, ⟨9, "DU/1997/754"⟩, ⟨10, "DU/2003/1151"⟩, ⟨11, "DU/2002/665"⟩, ⟨95, "DU/2000/131"⟩, ⟨95, "DU/1995/18"⟩, ⟨150, "DU/1997/754"⟩, ⟨221, "DU/1997/754"⟩, ⟨228, "DU/1997/89"⟩, ⟨229, "DU/2000/176"⟩, ⟨237, "DU/2002/447"⟩, ⟨237, "DU/1997/754"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2004_1205
