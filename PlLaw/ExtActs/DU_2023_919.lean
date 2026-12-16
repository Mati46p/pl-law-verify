import PlLaw.Ext

/-! DU/2023/919: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2023_919
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1960/168" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/602" => .obowiazujacy
  | "DU/1998/1118" => .obowiazujacy
  | "DU/2000/1321" => .obowiazujacy
  | "DU/2001/1371" => .obowiazujacy
  | "DU/2005/202" => .obowiazujacy
  | "DU/2006/1635" => .obowiazujacy
  | "DU/2016/542" => .obowiazujacy
  | "DU/2018/646" => .obowiazujacy
  | "DU/2023/919" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨14, "DU/1997/602"⟩, ⟨28, "DU/1997/602"⟩, ⟨29, "DU/1997/602"⟩, ⟨43, "DU/1997/602"⟩, ⟨44, "DU/1997/602"⟩, ⟨67, "DU/2018/646"⟩, ⟨81, "DU/2016/542"⟩, ⟨176, "DU/1997/553"⟩, ⟨193, "DU/1997/553"⟩, ⟨219, "DU/1997/553"⟩, ⟨245, "DU/1997/602"⟩, ⟨247, "DU/1997/602"⟩, ⟨347, "DU/2005/202"⟩, ⟨352, "DU/2005/202"⟩, ⟨389, "DU/1997/553"⟩, ⟨421, "DU/1997/553"⟩, ⟨521, "DU/1997/602"⟩, ⟨533, "DU/1997/553"⟩, ⟨552, "DU/1997/602"⟩, ⟨581, "DU/1998/1118"⟩, ⟨604, "DU/1974/141"⟩, ⟨629, "DU/1997/602"⟩, ⟨635, "DU/2023/919"⟩, ⟨644, "DU/2023/919"⟩, ⟨646, "DU/2023/919"⟩, ⟨649, "DU/2023/919"⟩, ⟨655, "DU/2023/919"⟩, ⟨656, "DU/2023/919"⟩, ⟨657, "DU/2023/919"⟩, ⟨659, "DU/2023/919"⟩, ⟨661, "DU/2023/919"⟩, ⟨671, "DU/1960/168"⟩, ⟨675, "DU/2000/1321"⟩, ⟨676, "DU/2001/1371"⟩, ⟨681, "DU/2006/1635"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := []

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2023_919
