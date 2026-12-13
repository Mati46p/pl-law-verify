import PlLaw.Ext

/-! DU/1999/930: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_930
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1966/151" => .obowiazujacy
  | "DU/1971/114" => .obowiazujacy
  | "DU/1974/141" => .obowiazujacy
  | "DU/1991/161" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1992/341" => .uchylony
  | "DU/1992/78" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/584" => .uchylony
  | "DU/1995/426" => .obowiazujacy
  | "DU/1996/189" => .obowiazujacy
  | "DU/1996/680" => .obowiazujacy
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1083" => .obowiazujacy
  | "DU/1997/117" => .uchylony
  | "DU/1997/554" => .obowiazujacy
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1061" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1126" => .obowiazujacy
  | "DU/1998/650" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1999/360" => .obowiazujacy
  | "DU/1999/485" => .uchylony
  | "DU/1999/572" => .uchylony
  | "DU/1999/587" => .obowiazujacy
  | "DU/1999/778" => .obowiazujacy
  | "DU/1999/930" => .obowiazujacy
  | "DU/1999/95" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨148, "DU/1999/360"⟩, ⟨148, "DU/1999/778"⟩, ⟨257, "DU/1971/114"⟩, ⟨291, "DU/1974/141"⟩, ⟨321, "DU/1997/554"⟩, ⟨321, "DU/1997/770"⟩, ⟨327, "DU/1997/926"⟩, ⟨327, "DU/1997/1083"⟩, ⟨327, "DU/1998/668"⟩, ⟨330, "DU/1999/587"⟩, ⟨332, "DU/1998/946"⟩, ⟨333, "DU/1999/930"⟩, ⟨914, "DU/1971/114"⟩, ⟨917, "DU/1992/78"⟩, ⟨917, "DU/1993/127"⟩, ⟨917, "DU/1995/426"⟩, ⟨917, "DU/1996/189"⟩, ⟨917, "DU/1996/680"⟩, ⟨917, "DU/1997/926"⟩, ⟨917, "DU/1997/943"⟩, ⟨917, "DU/1998/1126"⟩, ⟨917, "DU/1966/151"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨148, "DU/1998/1014"⟩, ⟨148, "DU/1999/485"⟩, ⟨321, "DU/1993/584"⟩, ⟨321, "DU/1999/572"⟩, ⟨321, "DU/1991/442"⟩, ⟨327, "DU/1999/95"⟩, ⟨328, "DU/1991/442"⟩, ⟨329, "DU/1997/117"⟩, ⟨330, "DU/1997/1026"⟩, ⟨331, "DU/1998/1063"⟩, ⟨332, "DU/1998/650"⟩, ⟨332, "DU/1998/1014"⟩, ⟨332, "DU/1998/1061"⟩, ⟨332, "DU/1992/341"⟩, ⟨917, "DU/1991/161"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_930
