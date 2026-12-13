import PlLaw.Ext

/-! DU/2002/1204: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1204
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1964/93" => .obowiazujacy
  | "DU/1993/211" => .obowiazujacy
  | "DU/1993/34" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/883" => .uchylony
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1061" => .uchylony
  | "DU/1998/650" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/1178" => .uchylony
  | "DU/1999/999" => .obowiazujacy
  | "DU/2000/1027" => .obowiazujacy
  | "DU/2000/117" => .obowiazujacy
  | "DU/2000/1193" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1319" => .uchylony
  | "DU/2000/271" => .uchylony
  | "DU/2000/356" => .obowiazujacy
  | "DU/2000/358" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/852" => .uchylony
  | "DU/2000/958" => .obowiazujacy
  | "DU/2001/1050" => .uchylony
  | "DU/2001/1114" => .uchylony
  | "DU/2001/1115" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1321" => .uchylony
  | "DU/2001/1450" => .uchylony
  | "DU/2001/1643" => .uchylony
  | "DU/2001/1800" => .obowiazujacy
  | "DU/2001/509" => .obowiazujacy
  | "DU/2001/641" => .uchylony
  | "DU/2001/679" => .uchylony
  | "DU/2001/908" => .uchylony
  | "DU/2002/1068" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1102" => .obowiazujacy
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1204" => .obowiazujacy
  | "DU/2002/2" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/299" => .uchylony
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/517" => .obowiazujacy
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/926" => .uchylony
  | "DU/2002/995" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨8, "DU/2001/1800"⟩, ⟨8, "DU/2002/253"⟩, ⟨8, "DU/2002/676"⟩, ⟨14, "DU/2002/253"⟩, ⟨14, "DU/2002/517"⟩, ⟨14, "DU/1993/34"⟩, ⟨18, "DU/2002/1070"⟩, ⟨18, "DU/2002/1178"⟩, ⟨18, "DU/1997/939"⟩, ⟨32, "DU/2000/958"⟩, ⟨32, "DU/2000/1193"⟩, ⟨32, "DU/2001/509"⟩, ⟨32, "DU/2001/1115"⟩, ⟨32, "DU/2002/2"⟩, ⟨32, "DU/2002/1112"⟩, ⟨67, "DU/1993/211"⟩, ⟨67, "DU/1996/496"⟩, ⟨67, "DU/1997/554"⟩, ⟨67, "DU/1998/668"⟩, ⟨67, "DU/2000/356"⟩, ⟨67, "DU/2000/1027"⟩, ⟨67, "DU/2002/1068"⟩, ⟨67, "DU/2002/1102"⟩, ⟨68, "DU/1998/946"⟩, ⟨68, "DU/2000/117"⟩, ⟨68, "DU/2000/816"⟩, ⟨68, "DU/2002/253"⟩, ⟨73, "DU/1964/93"⟩, ⟨91, "DU/2001/1189"⟩, ⟨91, "DU/2001/1800"⟩, ⟨91, "DU/2002/1102"⟩, ⟨144, "DU/1999/999"⟩, ⟨144, "DU/2000/358"⟩, ⟨144, "DU/2002/1204"⟩, ⟨148, "DU/2002/253"⟩, ⟨148, "DU/2002/365"⟩, ⟨148, "DU/2002/676"⟩, ⟨148, "DU/2002/804"⟩, ⟨148, "DU/2002/1178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨8, "DU/2000/852"⟩, ⟨8, "DU/2001/1321"⟩, ⟨14, "DU/2001/1114"⟩, ⟨18, "DU/2002/665"⟩, ⟨32, "DU/1999/1178"⟩, ⟨32, "DU/2001/679"⟩, ⟨32, "DU/2001/1643"⟩, ⟨32, "DU/2002/995"⟩, ⟨45, "DU/2001/1450"⟩, ⟨68, "DU/1998/650"⟩, ⟨68, "DU/1998/1014"⟩, ⟨68, "DU/1998/1061"⟩, ⟨68, "DU/2000/1216"⟩, ⟨68, "DU/2001/908"⟩, ⟨91, "DU/2000/1319"⟩, ⟨95, "DU/2002/926"⟩, ⟨95, "DU/1997/883"⟩, ⟨145, "DU/2000/271"⟩, ⟨148, "DU/2000/1216"⟩, ⟨148, "DU/2001/641"⟩, ⟨148, "DU/2002/299"⟩, ⟨149, "DU/2001/1050"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1204
