import PlLaw.Ext

/-! DU/1999/931: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_1999_931
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1971/114" => .obowiazujacy
  | "DU/1982/145" => .obowiazujacy
  | "DU/1982/228" => .uchylony
  | "DU/1985/137" => .uchylony
  | "DU/1991/442" => .uchylony
  | "DU/1993/584" => .uchylony
  | "DU/1993/598" => .uchylony
  | "DU/1994/591" => .obowiazujacy
  | "DU/1995/702" => .obowiazujacy
  | "DU/1997/449" => .uchylony
  | "DU/1997/553" => .obowiazujacy
  | "DU/1997/555" => .obowiazujacy
  | "DU/1997/557" => .obowiazujacy
  | "DU/1997/738" => .obowiazujacy
  | "DU/1998/1014" => .uchylony
  | "DU/1998/1063" => .uchylony
  | "DU/1999/930" => .obowiazujacy
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨0, "DU/1999/930"⟩, ⟨5, "DU/1994/591"⟩, ⟨6, "DU/1995/702"⟩, ⟨8, "DU/1971/114"⟩, ⟨11, "DU/1982/145"⟩, ⟨13, "DU/1999/930"⟩, ⟨14, "DU/1999/930"⟩, ⟨15, "DU/1999/930"⟩, ⟨16, "DU/1999/930"⟩, ⟨17, "DU/1999/930"⟩, ⟨20, "DU/1997/553"⟩, ⟨30, "DU/1997/555"⟩, ⟨32, "DU/1999/930"⟩, ⟨36, "DU/1999/930"⟩, ⟨38, "DU/1999/930"⟩, ⟨40, "DU/1997/557"⟩, ⟨42, "DU/1997/738"⟩, ⟨50, "DU/1999/930"⟩, ⟨52, "DU/1999/930"⟩, ⟨53, "DU/1999/930"⟩, ⟨54, "DU/1999/930"⟩, ⟨56, "DU/1999/930"⟩, ⟨59, "DU/1999/930"⟩, ⟨60, "DU/1999/930"⟩, ⟨61, "DU/1999/930"⟩, ⟨62, "DU/1999/930"⟩, ⟨63, "DU/1999/930"⟩, ⟨67, "DU/1999/930"⟩, ⟨69, "DU/1999/930"⟩, ⟨70, "DU/1999/930"⟩, ⟨71, "DU/1999/930"⟩, ⟨75, "DU/1999/930"⟩, ⟨76, "DU/1999/930"⟩, ⟨77, "DU/1999/930"⟩, ⟨78, "DU/1999/930"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨3, "DU/1993/584"⟩, ⟨4, "DU/1993/598"⟩, ⟨12, "DU/1982/228"⟩, ⟨18, "DU/1985/137"⟩, ⟨19, "DU/1991/442"⟩, ⟨41, "DU/1997/449"⟩, ⟨45, "DU/1998/1063"⟩, ⟨79, "DU/1998/1014"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_1999_931
