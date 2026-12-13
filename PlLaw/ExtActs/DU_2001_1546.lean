import PlLaw.Ext

/-! DU/2001/1546: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_1546
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1932/783" => .uchylony
  | "DU/1961/318" => .uchylony
  | "DU/1961/319" => .uchylony
  | "DU/1964/296" => .obowiazujacy
  | "DU/1964/93" => .obowiazujacy
  | "DU/1991/131" => .obowiazujacy
  | "DU/1994/96" => .uchylony
  | "DU/1995/243" => .obowiazujacy
  | "DU/1996/145" => .uchylony
  | "DU/1997/726" => .obowiazujacy
  | "DU/1998/36" => .uchylony
  | "DU/1999/778" => .obowiazujacy
  | "DU/2000/1156" => .uchylony
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1441" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨2, "DU/2000/1268"⟩, ⟨6, "DU/1964/296"⟩, ⟨7, "DU/1991/131"⟩, ⟨7, "DU/1995/31"⟩, ⟨7, "DU/1995/243"⟩, ⟨7, "DU/1997/726"⟩, ⟨7, "DU/1999/778"⟩, ⟨7, "DU/2000/1268"⟩, ⟨7, "DU/2000/1321"⟩, ⟨14, "DU/1964/93"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨2, "DU/1998/36"⟩, ⟨2, "DU/2000/1156"⟩, ⟨2, "DU/1961/318"⟩, ⟨3, "DU/1961/319"⟩, ⟨4, "DU/1932/783"⟩, ⟨7, "DU/1994/96"⟩, ⟨7, "DU/1996/145"⟩, ⟨7, "DU/2001/1441"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_1546
