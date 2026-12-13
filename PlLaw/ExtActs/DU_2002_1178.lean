import PlLaw.Ext

/-! DU/2002/1178: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1178
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1991/442" => .uchylony
  | "DU/1994/703" => .uchylony
  | "DU/1995/641" => .uchylony
  | "DU/1996/496" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/449" => .uchylony
  | "DU/1997/932" => .uchylony
  | "DU/1997/933" => .uchylony
  | "DU/1997/938" => .obowiazujacy
  | "DU/1997/939" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1099" => .obowiazujacy
  | "DU/2000/1103" => .obowiazujacy
  | "DU/2000/1216" => .uchylony
  | "DU/2000/1252" => .obowiazujacy
  | "DU/2000/648" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/718" => .obowiazujacy
  | "DU/2000/816" => .obowiazujacy
  | "DU/2000/960" => .uchylony
  | "DU/2001/1085" => .obowiazujacy
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1189" => .obowiazujacy
  | "DU/2001/1195" => .obowiazujacy
  | "DU/2001/1368" => .obowiazujacy
  | "DU/2001/1403" => .uchylony
  | "DU/2001/143" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | "DU/2001/1784" => .obowiazujacy
  | "DU/2001/43" => .obowiazujacy
  | "DU/2001/610" => .obowiazujacy
  | "DU/2001/623" => .uchylony
  | "DU/2001/64" => .obowiazujacy
  | "DU/2001/640" => .obowiazujacy
  | "DU/2001/641" => .uchylony
  | "DU/2001/802" => .uchylony
  | "DU/2001/811" => .obowiazujacy
  | "DU/2001/877" => .obowiazujacy
  | "DU/2001/954" => .uchylony
  | "DU/2001/972" => .obowiazujacy
  | "DU/2002/1070" => .obowiazujacy
  | "DU/2002/1143" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/253" => .obowiazujacy
  | "DU/2002/299" => .uchylony
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/448" => .uchylony
  | "DU/2002/655" => .uchylony
  | "DU/2002/665" => .uchylony
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | "DU/2002/968" => .uchylony
  | "DU/2002/974" => .uchylony
  | "DU/2002/984" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨31, "DU/2002/1070"⟩, ⟨31, "DU/2002/1178"⟩, ⟨31, "DU/1997/939"⟩, ⟨167, "DU/1997/938"⟩, ⟨167, "DU/2000/648"⟩, ⟨167, "DU/2000/718"⟩, ⟨167, "DU/2000/1252"⟩, ⟨167, "DU/2001/64"⟩, ⟨167, "DU/2001/1189"⟩, ⟨167, "DU/2001/1784"⟩, ⟨167, "DU/2002/1070"⟩, ⟨167, "DU/2002/1178"⟩, ⟨210, "DU/2002/1090"⟩, ⟨210, "DU/1966/151"⟩, ⟨213, "DU/1999/931"⟩, ⟨213, "DU/2000/816"⟩, ⟨213, "DU/2000/1103"⟩, ⟨213, "DU/2001/143"⟩, ⟨213, "DU/2001/877"⟩, ⟨213, "DU/2001/1189"⟩, ⟨213, "DU/2002/365"⟩, ⟨213, "DU/2002/676"⟩, ⟨213, "DU/2002/804"⟩, ⟨216, "DU/2001/972"⟩, ⟨216, "DU/2001/1189"⟩, ⟨216, "DU/2001/1368"⟩, ⟨216, "DU/2002/365"⟩, ⟨216, "DU/2002/804"⟩, ⟨217, "DU/2002/253"⟩, ⟨219, "DU/1997/938"⟩, ⟨219, "DU/2000/648"⟩, ⟨219, "DU/2000/718"⟩, ⟨219, "DU/2000/1252"⟩, ⟨219, "DU/2001/64"⟩, ⟨219, "DU/2001/1189"⟩, ⟨219, "DU/2001/1784"⟩, ⟨219, "DU/2002/1070"⟩, ⟨222, "DU/2002/1070"⟩, ⟨222, "DU/1997/939"⟩, ⟨229, "DU/1999/930"⟩, ⟨229, "DU/2000/703"⟩, ⟨229, "DU/2000/717"⟩, ⟨229, "DU/2001/82"⟩, ⟨229, "DU/2001/1149"⟩, ⟨229, "DU/2002/365"⟩, ⟨229, "DU/2002/676"⟩, ⟨229, "DU/2002/804"⟩, ⟨240, "DU/2001/43"⟩, ⟨240, "DU/2001/610"⟩, ⟨240, "DU/2001/811"⟩, ⟨240, "DU/2001/1085"⟩, ⟨241, "DU/2002/253"⟩, ⟨241, "DU/2002/365"⟩, ⟨241, "DU/2002/676"⟩, ⟨241, "DU/2002/804"⟩, ⟨246, "DU/2000/1252"⟩, ⟨246, "DU/2001/1195"⟩, ⟨247, "DU/2001/640"⟩, ⟨256, "DU/2002/1070"⟩, ⟨256, "DU/2002/1178"⟩, ⟨256, "DU/1997/939"⟩, ⟨262, "DU/1996/496"⟩, ⟨262, "DU/1999/931"⟩, ⟨262, "DU/2000/1099"⟩, ⟨262, "DU/2002/676"⟩, ⟨263, "DU/1999/931"⟩, ⟨263, "DU/2000/1099"⟩, ⟨263, "DU/2002/676"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨31, "DU/2002/665"⟩, ⟨167, "DU/1998/1063"⟩, ⟨210, "DU/2002/968"⟩, ⟨210, "DU/2002/984"⟩, ⟨213, "DU/1999/572"⟩, ⟨213, "DU/2000/1216"⟩, ⟨213, "DU/1991/442"⟩, ⟨216, "DU/2001/802"⟩, ⟨216, "DU/2001/1403"⟩, ⟨216, "DU/2002/974"⟩, ⟨216, "DU/1997/117"⟩, ⟨217, "DU/2001/623"⟩, ⟨217, "DU/1997/932"⟩, ⟨218, "DU/2002/448"⟩, ⟨218, "DU/1997/933"⟩, ⟨219, "DU/1998/1063"⟩, ⟨222, "DU/2002/665"⟩, ⟨240, "DU/2000/960"⟩, ⟨240, "DU/2001/954"⟩, ⟨240, "DU/2001/1441"⟩, ⟨240, "DU/2002/655"⟩, ⟨240, "DU/2002/1143"⟩, ⟨241, "DU/2000/1216"⟩, ⟨241, "DU/2001/641"⟩, ⟨241, "DU/2002/299"⟩, ⟨247, "DU/1998/1063"⟩, ⟨256, "DU/2002/665"⟩, ⟨262, "DU/1994/703"⟩, ⟨262, "DU/1995/641"⟩, ⟨262, "DU/1997/449"⟩, ⟨262, "DU/1998/1063"⟩, ⟨263, "DU/1998/1063"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1178
