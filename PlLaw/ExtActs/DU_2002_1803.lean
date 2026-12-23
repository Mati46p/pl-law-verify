import PlLaw.Ext

/-! DU/2002/1803: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2002_1803
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/584" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1997/1104" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/722" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1076" => .uchylony
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/499" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/931" => .obowiazujacy
  | "DU/2000/1107" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1323" => .obowiazujacy
  | "DU/2000/703" => .obowiazujacy
  | "DU/2000/717" => .obowiazujacy
  | "DU/2000/805" => .uchylony
  | "DU/2001/1149" => .obowiazujacy
  | "DU/2001/1150" => .obowiazujacy
  | "DU/2001/1324" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/639" => .obowiazujacy
  | "DU/2001/858" => .uchylony
  | "DU/2001/92" => .uchylony
  | "DU/2001/995" => .uchylony
  | "DU/2002/1178" => .obowiazujacy
  | "DU/2002/1272" => .uchylony
  | "DU/2002/1387" => .obowiazujacy
  | "DU/2002/185" => .obowiazujacy
  | "DU/2002/365" => .obowiazujacy
  | "DU/2002/676" => .obowiazujacy
  | "DU/2002/794" => .obowiazujacy
  | "DU/2002/804" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1993/127"⟩, ⟨0, "DU/1995/702"⟩, ⟨0, "DU/1997/776"⟩, ⟨0, "DU/1997/926"⟩, ⟨0, "DU/1997/943"⟩, ⟨0, "DU/1998/905"⟩, ⟨0, "DU/2001/459"⟩, ⟨0, "DU/2001/639"⟩, ⟨0, "DU/2001/1150"⟩, ⟨0, "DU/2002/185"⟩, ⟨0, "DU/2002/365"⟩, ⟨0, "DU/2002/794"⟩, ⟨0, "DU/2002/1387"⟩, ⟨19, "DU/1997/554"⟩, ⟨19, "DU/1997/770"⟩, ⟨19, "DU/1999/931"⟩, ⟨19, "DU/2000/1268"⟩, ⟨19, "DU/2000/1323"⟩, ⟨22, "DU/1999/930"⟩, ⟨22, "DU/2000/703"⟩, ⟨22, "DU/2000/717"⟩, ⟨22, "DU/2001/82"⟩, ⟨22, "DU/2001/1149"⟩, ⟨22, "DU/2002/365"⟩, ⟨22, "DU/2002/676"⟩, ⟨22, "DU/2002/804"⟩, ⟨22, "DU/2002/1178"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨0, "DU/1993/50"⟩, ⟨0, "DU/1993/599"⟩, ⟨0, "DU/1994/670"⟩, ⟨0, "DU/1995/231"⟩, ⟨0, "DU/1996/640"⟩, ⟨0, "DU/1997/722"⟩, ⟨0, "DU/1997/1104"⟩, ⟨0, "DU/1998/1076"⟩, ⟨0, "DU/1999/499"⟩, ⟨0, "DU/1999/596"⟩, ⟨0, "DU/1999/1100"⟩, ⟨0, "DU/2000/805"⟩, ⟨0, "DU/2000/1107"⟩, ⟨0, "DU/2001/92"⟩, ⟨0, "DU/2001/580"⟩, ⟨0, "DU/2001/858"⟩, ⟨0, "DU/2001/995"⟩, ⟨0, "DU/2001/1324"⟩, ⟨0, "DU/2002/1272"⟩, ⟨19, "DU/1993/584"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2002_1803
