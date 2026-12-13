import PlLaw.Ext

/-! DU/2001/639: odesłania zewnętrzne i status celów (wygenerowane przez tools/gen_ext_lean.py, nie edytuj) -/

namespace PlLaw.ExtActs.DU_2001_639
open PlLaw

/-- Status celu odesłania; cel spoza tabeli to `nieznany` (brak w danych). -/
def status : String → Status
  | "DU/1991/335" => .obowiazujacy
  | "DU/1993/127" => .obowiazujacy
  | "DU/1993/50" => .uchylony
  | "DU/1993/599" => .uchylony
  | "DU/1994/670" => .uchylony
  | "DU/1995/231" => .uchylony
  | "DU/1995/702" => .obowiazujacy
  | "DU/1996/496" => .obowiazujacy
  | "DU/1996/640" => .uchylony
  | "DU/1997/1026" => .uchylony
  | "DU/1997/1084" => .uchylony
  | "DU/1997/1104" => .uchylony
  | "DU/1997/117" => .uchylony
  | "DU/1997/407" => .uchylony
  | "DU/1997/722" => .uchylony
  | "DU/1997/770" => .obowiazujacy
  | "DU/1997/776" => .obowiazujacy
  | "DU/1997/885" => .uchylony
  | "DU/1997/926" => .obowiazujacy
  | "DU/1997/943" => .obowiazujacy
  | "DU/1998/1063" => .uchylony
  | "DU/1998/1076" => .uchylony
  | "DU/1998/668" => .obowiazujacy
  | "DU/1998/905" => .obowiazujacy
  | "DU/1999/1100" => .uchylony
  | "DU/1999/402" => .uchylony
  | "DU/1999/499" => .uchylony
  | "DU/1999/596" => .uchylony
  | "DU/1999/802" => .uchylony
  | "DU/2000/1107" => .uchylony
  | "DU/2000/1157" => .uchylony
  | "DU/2000/1250" => .obowiazujacy
  | "DU/2000/1268" => .obowiazujacy
  | "DU/2000/136" => .obowiazujacy
  | "DU/2000/269" => .obowiazujacy
  | "DU/2000/805" => .uchylony
  | "DU/2001/320" => .obowiazujacy
  | "DU/2001/452" => .uchylony
  | "DU/2001/459" => .obowiazujacy
  | "DU/2001/580" => .uchylony
  | "DU/2001/627" => .obowiazujacy
  | "DU/2001/638" => .uchylony
  | "DU/2001/92" => .uchylony
  | _ => .nieznany

/-- Odesłania zewnętrzne bez usterki (`src` = numer jednostki w kolejności tekstu). -/
def okRefs : List ExtRef := [⟨6, "DU/2001/627"⟩, ⟨9, "DU/1997/770"⟩, ⟨9, "DU/1998/668"⟩, ⟨9, "DU/2000/269"⟩, ⟨9, "DU/2000/1250"⟩, ⟨9, "DU/2000/1268"⟩, ⟨9, "DU/2001/320"⟩, ⟨219, "DU/1993/127"⟩, ⟨219, "DU/1995/702"⟩, ⟨219, "DU/1997/776"⟩, ⟨219, "DU/1997/926"⟩, ⟨219, "DU/1997/943"⟩, ⟨219, "DU/1998/905"⟩, ⟨219, "DU/2001/459"⟩, ⟨220, "DU/1991/335"⟩, ⟨220, "DU/1996/496"⟩, ⟨220, "DU/1997/770"⟩, ⟨220, "DU/1997/943"⟩, ⟨220, "DU/1998/668"⟩, ⟨220, "DU/2000/136"⟩]

/-- Odesłania do aktów uchylonych albo nieistniejących. -/
def faults : List ExtRef := [⟨9, "DU/1997/117"⟩, ⟨9, "DU/1997/407"⟩, ⟨9, "DU/1997/1026"⟩, ⟨9, "DU/1997/1084"⟩, ⟨9, "DU/1998/1063"⟩, ⟨9, "DU/1999/402"⟩, ⟨9, "DU/1999/802"⟩, ⟨9, "DU/2001/92"⟩, ⟨10, "DU/1997/117"⟩, ⟨219, "DU/1993/50"⟩, ⟨219, "DU/1993/599"⟩, ⟨219, "DU/1994/670"⟩, ⟨219, "DU/1995/231"⟩, ⟨219, "DU/1996/640"⟩, ⟨219, "DU/1997/722"⟩, ⟨219, "DU/1997/1104"⟩, ⟨219, "DU/1998/1076"⟩, ⟨219, "DU/1999/499"⟩, ⟨219, "DU/1999/596"⟩, ⟨219, "DU/1999/1100"⟩, ⟨219, "DU/2000/805"⟩, ⟨219, "DU/2000/1107"⟩, ⟨219, "DU/2001/92"⟩, ⟨219, "DU/2001/580"⟩, ⟨220, "DU/1997/885"⟩, ⟨220, "DU/2000/1157"⟩, ⟨220, "DU/2001/452"⟩, ⟨220, "DU/2001/638"⟩]

/-- Jedno sprawdzenie jądra (`extCheck`, PlLaw/Ext.lean): odesłania z `okRefs` są w porządku, każde z `faults` jest usterką. -/
theorem ext_valid : extCheck status okRefs faults = true := by decide +kernel

/-- Wszystkie odesłania poza usterkami wskazują akt obowiązujący albo o nieznanym stanie. -/
theorem ext_ok_except_faults : extRefsOk status okRefs := (extCheck_sound _ _ _ ext_valid).1

/-- Każda usterka rzeczywiście wskazuje akt uchylony albo nieistniejący. -/
theorem ext_faults_broken : ∀ r ∈ faults, extBroken status r := (extCheck_sound _ _ _ ext_valid).2

end PlLaw.ExtActs.DU_2001_639
