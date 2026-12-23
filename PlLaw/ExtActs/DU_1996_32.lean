import PlLaw.Ext

/-! DU/1996/32: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1996_32
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1984/268" => .obowiazujacy
  | "DU/1989/440" => .obowiazujacy
  | "DU/1991/350" => .obowiazujacy
  | "DU/1995/654" => .obowiazujacy
  | "DU/1997/741" => .obowiazujacy
  | "DU/2000/1310" => .obowiazujacy
  | "DU/2001/27" => .obowiazujacy
  | "DU/2001/733" => .obowiazujacy
  | "DU/2018/1716" => .obowiazujacy
  | "DU/2018/2529" => .obowiazujacy
  | "DU/2019/1622" => .obowiazujacy
  | "DU/2024/858" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨19, "DU/2001/733"⟩, ⟨20, "DU/1995/654"⟩, ⟨23, "DU/1991/350"⟩, ⟨25, "DU/2018/1716"⟩, ⟨45, "DU/2001/27"⟩, ⟨109, "DU/2000/1310"⟩, ⟨119, "DU/2000/1310"⟩, ⟨135, "DU/2018/2529"⟩, ⟨135, "DU/2019/1622"⟩, ⟨135, "DU/2024/858"⟩, ⟨137, "DU/1984/268"⟩, ⟨165, "DU/2001/733"⟩, ⟨190, "DU/1997/741"⟩, ⟨191, "DU/2001/27"⟩, ⟨198, "DU/1989/440"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1996_32
