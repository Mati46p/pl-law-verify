import PlLaw.Ext

/-! DU/2003/1452: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2003_1452
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/272" => .obowiazujacy
  | "DU/1992/254" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/577" => .uchylony
  | "DU/2000/601" => .uchylony
  | "DU/2001/1354" => .uchylony
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2001/1407" => .obowiazujacy
  | "DU/2001/1798" => .obowiazujacy
  | "DU/2001/872" => .uchylony
  | "DU/2002/1112" => .obowiazujacy
  | "DU/2002/1286" => .obowiazujacy
  | "DU/2002/1440" => .uchylony
  | "DU/2002/1671" => .uchylony
  | "DU/2002/1688" => .obowiazujacy
  | "DU/2002/1825" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/329" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/558" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/984" => .uchylony
  | "DU/2003/1152" => .obowiazujacy
  | "DU/2003/1190" => .obowiazujacy
  | "DU/2003/1302" => .uchylony
  | "DU/2003/1304" => .obowiazujacy
  | "DU/2003/450" => .obowiazujacy
  | "DU/2003/515" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/2001/1371"⟩, ⟨0, "DU/2002/253"⟩, ⟨0, "DU/2002/804"⟩, ⟨117, "DU/2001/1371"⟩, ⟨117, "DU/2002/1112"⟩, ⟨117, "DU/1984/272"⟩, ⟨120, "DU/2003/1304"⟩, ⟨120, "DU/1992/254"⟩, ⟨121, "DU/2003/1152"⟩, ⟨121, "DU/2003/1190"⟩, ⟨121, "DU/2003/1451"⟩, ⟨121, "DU/1997/602"⟩, ⟨142, "DU/2001/1407"⟩, ⟨142, "DU/2002/329"⟩, ⟨142, "DU/2002/365"⟩, ⟨142, "DU/2002/558"⟩, ⟨142, "DU/2002/804"⟩, ⟨142, "DU/2002/1688"⟩, ⟨142, "DU/2003/450"⟩, ⟨143, "DU/2002/1286"⟩, ⟨168, "DU/2001/1444"⟩, ⟨168, "DU/2001/1798"⟩, ⟨168, "DU/2002/1825"⟩, ⟨171, "DU/1997/602"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/2002/1671"⟩, ⟨0, "DU/2003/1302"⟩, ⟨117, "DU/2000/601"⟩, ⟨117, "DU/2002/984"⟩, ⟨120, "DU/2002/1440"⟩, ⟨121, "DU/2003/515"⟩, ⟨121, "DU/2003/1302"⟩, ⟨142, "DU/2001/872"⟩, ⟨142, "DU/2003/1302"⟩, ⟨142, "DU/1998/577"⟩, ⟨143, "DU/2001/1354"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2003_1452
